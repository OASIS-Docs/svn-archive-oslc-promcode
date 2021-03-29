FILENAME=promcode-spec.zip

rm -i promcode-spec.zip

imgs=$(grep -i "<img" spec.html | sed -r 's/^.*src=["'\'']([^\"\'\'']*).*/\1/' | grep -v http | uniq)
zip $FILENAME ./spec.html ./spec.pdf ./promcode-vocab.ttl ./promcode-shapes.ttl $imgs
