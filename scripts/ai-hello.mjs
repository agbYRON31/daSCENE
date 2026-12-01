// Quick check that the Vercel AI Gateway key works.
// Run from the repo root: node --env-file=.env.local scripts/ai-hello.mjs
import { generateText } from 'ai';

const { text } = await generateText({
  model: 'google/gemini-2.5-flash-lite',
  prompt: 'Invent a new holiday and describe its traditions.',
});

console.log(text);
