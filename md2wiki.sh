#!/bin/bash

# retrieves changelog and readme from other repo
 wget --no-check-certificate https://tnurepository.ethz.ch/physio/physio-public/blob/master/CHANGELOG.md
 wget --no-check-certificate https://tnurepository.ethz.ch/physio/physio-public/blob/master/README.md

# converts all markdown files in this folder into mediawiki via pandoc; saved in subfolder mediawiki 
mkdir mediawiki; for file in $(ls *.md); do filewiki=$(echo $file|sed s/\.md/\.wiki/g); echo $filewiki; pandoc $file --from=markdown_github --to=mediawiki -o mediawiki/$filewiki; done

# replace [] by [[]] to allow links, '' necessary for working on Mac
sed -i '' "s/\[\([^]]*\)\](\1)/\[\[\1\]\]/g" mediawiki/*.wiki

# additionally, replace all local wiki links
sed -i '' "s|\[\([^]]*\)\](https://tnurepository.ethz.ch/physio/physio-public/blob/master/\1\.md)|\[\[\1\]\]|g" mediawiki/*.wiki
