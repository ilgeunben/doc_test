#!/bin/sh
# Read the Docs copy only: drop the noindex meta so Codex can try to open the pages.
# Two forms: our inserted <meta ... content="noindex"> and Sphinx search.html's <meta ... content="noindex" />.
find "$READTHEDOCS_OUTPUT/html" -name '*.html' -exec sed -i -e 's|<meta name="robots" content="noindex" />||' -e 's|<meta name="robots" content="noindex">||' {} +
n=$(grep -rl 'content="noindex"' "$READTHEDOCS_OUTPUT/html" | wc -l)
echo "pages still noindex: $n"
test "$n" -eq 0
