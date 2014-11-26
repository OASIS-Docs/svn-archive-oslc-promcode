#!/bin/bash
echo "- Using pandoc to convert Markdown to HTML"
for f in *.ttl.lit.md; do
    echo "-- Converting from $f"
    pandoc "$f" -o "${f%.ttl.lit.md}.html";
done
