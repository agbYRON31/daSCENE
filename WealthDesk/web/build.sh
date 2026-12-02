#!/bin/bash
# Assembles the web version into dist/web: the landing page, the app page, the engine, and the same
# catalog.json / taxdata.json the macOS app ships. Runs the engine self-test first.
#   web/build.sh             build only
#   web/build.sh --full      also: parity test against the Swift engine, live RoRo model,
#                            RoRo report, and the Markets snapshot (needs Swift; macOS)
#   web/build.sh --serve     build, then serve at http://localhost:8765 (PORT=9000 to change)
# Flags combine: web/build.sh --full --serve
set -euo pipefail
cd "$(dirname "$0")/.."

full=0; serve=0
for a in "$@"; do
  case "$a" in
    --full) full=1 ;;
    --serve) serve=1 ;;
    *) echo "unknown option $a" >&2; exit 2 ;;
  esac
done

# Syntax-check the page scripts (the self-tests import the engine, not the page).
for f in app stock client_market scenario; do node --input-type=module --check < "web/$f.js"; done
node web/check.mjs
node web/client-market-check.mjs Tests/roro_expected.json Tests/roro_expected_2022-06-16.json
if command -v python3 >/dev/null; then node web/stock-check.mjs --no-mac; fi

out=dist/web
rm -rf "$out"
mkdir -p "$out/data"
cp web/styles.css web/app.js web/engine.js web/scenario.js web/client_market.js web/stock.js "$out/"
# The landing page is the site's front door (index.html, also at welcome.html); the app is app.html.
cp web/welcome.html "$out/index.html"
cp web/welcome.html "$out/welcome.html"
cp web/privacy.html web/terms.html web/legal.css "$out/"
cp web/index.html "$out/app.html"
cp Resources/catalog.json Resources/taxdata.json Resources/statetax.json "$out/data/"
cp -R web/media "$out/media"
cp -R web/fonts "$out/fonts"
touch "$out/.nojekyll"

if [[ $full == 1 ]]; then
  swift build -c release --product wdparity
  swift build -c release --product roro
  node web/parity.mjs 80
  node web/scenario-check.mjs
  node web/stock-check.mjs   # with the Mac engine (wdparity built above)

  # RoRo: the app's own engine, on today's published data. A failed download leaves the
  # site without RoRo data rather than failing the whole build.
  cache=dist/roro_cache
  mkdir -p "$cache"
  # A model that couldn't be scored (for example the download got nothing) counts as unavailable.
  # Copies a file from the currently published site (before this build replaces it) into $out.
  PUBLISHED="${PUBLISHED_URL:-https://agbyron31.github.io/daSCENE}"
  last_published() { curl -fsSL --retry 3 --max-time 60 "$PUBLISHED/$1" -o "$out/$1" && [ -s "$out/$1" ] || { rm -f "${out:?}/${1:?}"; return 1; }; }
  scored() { node -e 'process.exit(require(require("path").resolve(process.argv[1])).horizons ? 0 : 1)' "$1" 2>/dev/null; }
  if .build/release/roro fetch "$cache" && .build/release/roro build "$cache" "$out/data/roro.json" && scored "$out/data/roro.json"; then
    .build/release/roro meta "$out/data/roro_meta.json"
    node -e '
      const fs = require("fs");
      const t = fs.readFileSync("Resources/roro_template.html", "utf8");
      const m = fs.readFileSync(process.argv[1], "utf8").trim();
      if (!t.includes("/*__DATA__*/null")) throw new Error("template placeholder missing");
      fs.writeFileSync(process.argv[2], t.replace("/*__DATA__*/null", () => JSON.stringify(JSON.parse(m))));
    ' "$out/data/roro.json" "$out/roro_report.html"
    # Client Mode's market summary must read today's model correctly.
    node web/client-market-check.mjs Tests/roro_expected.json Tests/roro_expected_2022-06-16.json "$out/data/roro.json"
  else
    # Today's update failed: keep serving the last published reading (the app labels it with its
    # date) rather than publishing the site without one.
    rm -f "$out/data/roro.json" "$out/data/roro_meta.json" "$out/roro_report.html"
    if last_published data/roro.json && scored "$out/data/roro.json"; then
      last_published data/roro_meta.json || true
      last_published roro_report.html || true
      echo "RoRo update failed this run; kept the last published reading." >&2
    else
      rm -f "$out/data/roro.json"
      echo "RoRo update failed and no earlier reading could be fetched; publishing without it." >&2
    fi
  fi
  if ! .build/release/roro markets "$out/data/markets.json" SPY VTI BND AGG QQQ IWM EFA TLT GLD ^GSPC ^VIX; then
    rm -f "$out/data/markets.json"
    if last_published data/markets.json; then echo "Markets update failed this run; kept the last published snapshot." >&2
    else echo "Markets snapshot unavailable this run." >&2; fi
  fi
fi
echo "Built $out"

if [[ $serve == 1 ]]; then
  port="${PORT:-8765}"
  if lsof -iTCP:"$port" -sTCP:LISTEN >/dev/null 2>&1; then
    echo "Port $port is already in use (an earlier server?). Try: PORT=9000 web/build.sh --serve" >&2
    exit 1
  fi
  echo "Serving at http://localhost:$port (Ctrl-C to stop)"
  cd "$out" && exec python3 -m http.server "$port"
fi
