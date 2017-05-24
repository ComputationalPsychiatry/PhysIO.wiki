#!/bin/bash

# converts all markdown files in this folder into pdf via pandoc; saved in subfolder pdf
mkdir pdf; for file in $(ls *.md); do filepdf=$(echo $file|sed s/\.md/\.pdf/g); echo $filepdf; pandoc $file --latex-engine=xelatex -o pdf/$filepdf; done

