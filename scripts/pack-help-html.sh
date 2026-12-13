#!/bin/sh
# Lay out a help book's one-page HTML as an application carries it:
# META-INF/help-html/<book id>.html, packed as the jar with the html
# classifier. An application copies the page out of its class path and opens
# it in the browser, so the page must name nothing on the network: no web
# fonts, no font icons, no style sheet or script from a CDN, every figure
# embedded. This script refuses a page that loads anything from the web.
# Links a reader follows (<a href="https://...">) are allowed.
#
#   scripts/pack-help-html.sh <book.html> <pack root> <book id>
#
# Run by exec-maven-plugin in each book's prepare-package phase.
set -eu

page=$1
root=$2
book=$3

[ -f "$page" ] || { echo "No book page at $page" >&2; exit 1; }

# CSS and HTML comments load nothing (Asciidoctor's stylesheet keeps a
# commented-out @import of its web fonts), so they are left out of the check.
loads=$(perl -0777 -pe 's{/\*.*?\*/}{}gs; s{<!--.*?-->}{}gs' "$page" | grep -o -E \
    '<(link|script|img|iframe|source|video|audio)[^>]*(href|src)="(https?:)?//[^"]*"|@import[^;]*(https?:)?//[^;]*|url\((["'\'']?)(https?:)?//[^)]*\)' \
    || true)
if [ -n "$loads" ]; then
    echo "$page loads from the network, so it would not open offline:" >&2
    echo "$loads" >&2
    exit 1
fi

out="$root/META-INF/help-html"
rm -rf "$root"
mkdir -p "$out"
cp "$page" "$out/$book.html"
