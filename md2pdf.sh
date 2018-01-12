#!/bin/bash

# retrieves changelog and readme from other repo
 wget --no-check-certificate https://tnurepository.ethz.ch/physio/physio-public/blob/master/CHANGELOG.md
 wget --no-check-certificate https://tnurepository.ethz.ch/physio/physio-public/blob/master/README.md

# converts all markdown files in this folder into pdf via pandoc; saved in subfolder pdf
mkdir pdf; for file in $(ls *.md); do filepdf=$(echo $file|sed s/\.md/\.pdf/g); echo $filepdf; pandoc $file --latex-engine=xelatex -o pdf/$filepdf; done

