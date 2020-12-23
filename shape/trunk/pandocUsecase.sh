#!/bin/bash
echo "- Using pandoc to convert Markdown to HTML"

echo "-- Converting from usecase.md"
pandoc usecase-ch1.md usecase-ch2.md usecase-ch3.md -s -V "pagetitle:Use Case, Scenarios and Detailed Flow of OASIS PROMCODE" -o usecase.html -t html5+multiline_tables+table_captions --section-divs --include-in-header UsecaseHeader.html 

