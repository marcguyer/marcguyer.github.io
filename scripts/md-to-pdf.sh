#!/usr/bin/env bash
# Render a resume or letter written in Markdown to a print-ready Letter PDF.
#
#   scripts/md-to-pdf.sh content/resume.md static/marc-guyer-resume.pdf
#   BODY_CLASS=letter scripts/md-to-pdf.sh cover-letter.md cover-letter.pdf
#
# The YAML front matter, a "[Download PDF]" link, and any "## Links" section are
# dropped (the contact line in the header replaces them). Requires pandoc and
# Google Chrome on the host.
set -euo pipefail

in="$1"
out="$2"
here="$(cd "$(dirname "$0")" && pwd)"
chrome="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

# Strip front matter, the download link, and the trailing Links section.
awk '
  NR == 1 && /^---$/ { fm = 1; next }
  fm && /^---$/      { fm = 0; next }
  fm                 { next }
  /^\[Download PDF\]/ { next }
  /^## Links/        { exit }
  { print }
' "$in" > "$tmp/body.md"

pandoc "$tmp/body.md" -f markdown -t html5 -o "$tmp/body.html"

{
  cat <<'HTML'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Marc Guyer</title>
<style>
HTML
  cat "$here/print.css"
  cat <<'HTML'
</style>
</head>
HTML
  echo "<body class=\"${BODY_CLASS:-}\">"
  cat <<'HTML'
<header>
  <h1>Marc Guyer</h1>
  <p class="contact">Philadelphia, PA &nbsp;|&nbsp; marc@guyer.me &nbsp;|&nbsp; marc.guyer.me &nbsp;|&nbsp; linkedin.com/in/marcguyer &nbsp;|&nbsp; github.com/marcguyer</p>
</header>
<main>
HTML
  cat "$tmp/body.html"
  echo '</main></body></html>'
} > "$tmp/page.html"

"$chrome" --headless=new --disable-gpu --no-pdf-header-footer \
  --user-data-dir="$tmp/profile" \
  --print-to-pdf="$out" "file://$tmp/page.html" 2>/dev/null

echo "wrote $out"
