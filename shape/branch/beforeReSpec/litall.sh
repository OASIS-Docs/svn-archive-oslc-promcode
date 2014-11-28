#!/bin/bash

echo "- Using nvm"
source ~/.nvm/nvm.sh

echo "- Using node 0.10"
nvm use 0.10

echo "- Using dotlit to extract"
for f in *.ttl.lit.md; do 
    echo "-- Extracting for ${f}";
    dotlit "$f" --extract-all;
done

exit
