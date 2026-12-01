// AI text (Vercel function). Sends a short prompt to a model through the Vercel AI Gateway
// and returns the reply. On Vercel the gateway signs in with the deployment's own OIDC token;
// locally (or to override that) set AI_GATEWAY_API_KEY, e.g. in .env.local.
//   POST /api/ai   body: { "prompt": "..." }   ->   { "text": "..." }
// Guardrails, since every call costs money: only the site's own pages may call it, prompts and
// replies are capped in length, and each visitor gets a small number of calls per minute.
// Nothing is stored or logged.
import { generateText } from "ai";

const ORIGINS = new Set(["https://agbyron31.github.io", "https://www.simplywealth.website", "https://simplywealth.website"]);
const MODEL = "google/gemini-2.5-flash-lite";
const MAX_PROMPT = 2000;      // characters
const MAX_REPLY = 800;        // tokens
const PER_MINUTE = 10;        // calls per visitor per minute, per server instance
const recent = new Map();     // ip -> [timestamps], in this instance's memory only

function allowedOrigin(origin) {
  return origin && (ORIGINS.has(origin) || /^http:\/\/localhost(:\d+)?$/.test(origin)
    || /^https:\/\/simplywealth-[a-z0-9-]+-agb14\.vercel\.app$/.test(origin)); // this project's preview deploys
}
function tooMany(ip) {
  const now = Date.now(), list = (recent.get(ip) || []).filter((t) => now - t < 60e3);
  list.push(now);
  recent.set(ip, list);
  if (recent.size > 5000) recent.clear();
  return list.length > PER_MINUTE;
}
async function readBody(req) {
  if (req.body !== undefined) return typeof req.body === "string" ? JSON.parse(req.body || "{}") : req.body;
  let raw = "";
  for await (const chunk of req) { raw += chunk; if (raw.length > MAX_PROMPT * 4) break; }
  return JSON.parse(raw || "{}");
}

export default async function handler(req, res) {
  const origin = req.headers.origin;
  if (allowedOrigin(origin)) res.setHeader("Access-Control-Allow-Origin", origin);
  res.setHeader("Vary", "Origin");
  res.setHeader("Content-Type", "application/json; charset=utf-8");
  res.setHeader("Cache-Control", "no-store");
  const send = (code, body) => { res.statusCode = code; res.end(JSON.stringify(body)); };

  if (req.method === "OPTIONS") {
    res.setHeader("Access-Control-Allow-Methods", "POST");
    res.setHeader("Access-Control-Allow-Headers", "Content-Type");
    res.statusCode = 204;
    return res.end();
  }
  if (req.method !== "POST") return send(405, { error: "POST only." });
  if (!allowedOrigin(origin)) return send(403, { error: "Only the site's own pages can use this." });
  // On Vercel the gateway can sign in with the deployment's own OIDC token, so the key is optional there.
  if (!process.env.AI_GATEWAY_API_KEY && !process.env.VERCEL) return send(503, { error: "AI isn't set up on the server (AI_GATEWAY_API_KEY)." });

  const ip = String(req.headers["x-forwarded-for"] || req.socket?.remoteAddress || "?").split(",")[0].trim();
  if (tooMany(ip)) return send(429, { error: "Too many requests. Wait a minute and try again." });

  let prompt;
  try { prompt = (await readBody(req)).prompt; } catch { return send(400, { error: "Send JSON like { \"prompt\": \"...\" }." }); }
  if (typeof prompt !== "string" || !prompt.trim()) return send(400, { error: "Give a prompt." });
  if (prompt.length > MAX_PROMPT) return send(400, { error: `Keep the prompt under ${MAX_PROMPT} characters.` });

  try {
    const { text } = await generateText({ model: MODEL, prompt, maxOutputTokens: MAX_REPLY });
    return send(200, { text });
  } catch (e) {
    return send(502, { error: `The AI service didn't answer (${e.message}). Try again shortly.` });
  }
}
