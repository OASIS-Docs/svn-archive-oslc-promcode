#!/bin/bash
echo "- Using pandoc to convert Markdown to HTML"

echo "-- Converting from spec.md"
pandoc spec-ch1.md spec-ch2.md spec-ch3.md spec-ch4.md spec-ch5.md spec-ch6.md spec-ch7.md -s -V "pagetitle:OSLC PROMCODE Interface Specification Version 1.0" -o spec.html -t html5+multiline_tables+table_captions --section-divs --include-in-header SpecHeader.html 

