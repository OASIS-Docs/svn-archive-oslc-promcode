FILENAME=promcode-spec.zip

rm -i promcode-spec.zip

imgs=$(grep -i "<img" spec.html vocab.html shape.html | sed -r 's/^.*src=["'\'']([^\"\'\'']*).*/\1/' | grep -v http | uniq)
zip $FILENAME ./spec.html ./vocab.html ./shape.html ./spec.pdf ./vocab.pdf ./shape.pdf ./promcode-vocab.ttl ./promcode-shapes.ttl $imgs
