#!/bin/sh
# Read the Docs copy only: drop the noindex meta so Codex can try to open the pages.
find "$READTHEDOCS_OUTPUT/html" -name '*.html' -exec sed -i 's|<meta name="robots" content="noindex">||' {} +
n=$(grep -rl 'content="noindex"' "$READTHEDOCS_OUTPUT/html" | wc -l)
echo "pages still noindex: $n"
test "$n" -eq 0
