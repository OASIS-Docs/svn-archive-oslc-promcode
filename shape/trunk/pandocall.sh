#!/bin/bash
echo "- Using pandoc to convert Markdown to HTML"
for f in *.md; do
    echo "-- Converting from $f"
    pandoc "$f" -o "${f%.md}.html" --include-in-header header.html -T "OSLC PROMCODE Specification Appendix A";
done
