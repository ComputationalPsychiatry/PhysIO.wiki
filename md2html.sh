#!/bin/bash

# converts all markdown files in this folder into html via pandoc; saved in subfolder html
mkdir html; for file in $(ls *.md); do filehtml=$(echo $file|sed s/\.md/\.html/g); echo $filehtml; pandoc $file --from=markdown_github --to=html-o html/$filehtml; done

