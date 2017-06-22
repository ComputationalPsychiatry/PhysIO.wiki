#!/bin/bash

# retrieves changelog and readme from other repo
 wget --no-check-certificate https://tnurepository.ethz.ch/physio/physio-public/blob/master/CHANGELOG.md 
 wget --no-check-certificate https://tnurepository.ethz.ch/physio/physio-public/blob/master/README.md 

# create new subfolder, copy all md files and images folder in there
mkdir html
cp *.md html/
cp -r images html/


# Replace .md by .html to allow links, '' necessary for working on Mac
sed -i '' "s/\.md/\.html/g" html/*.md

# Add missing .html, e.g.  [EXAMPLES](EXAMPLES) by [EXAMPLES](EXAMPLES.html) 
LC_ALL=C sed -i '' "s/\[\([^]]*\)\](\1)/\[\1\](\1\.html)/g" html/*.md

# additionally, replace all local wiki links
LC_ALL=C sed -i '' "s|\[\([^]]*\)\](https://tnurepository.ethz.ch/physio/physio-public/blob/master/\1\.md)|\[\[\1\]\](\1\.html)|g" html/*.md

# converts all markdown files in this folder into html via pandoc; saved in subfolder html
for file in $(ls html/*.md); do filehtml=$(echo $file|sed s/\.md/\.html/g); echo $filehtml; pandoc $file --from=markdown_github --to=html -o html/$filehtml; 
done

# delete temporary md files
rm html/*.md
