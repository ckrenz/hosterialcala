#!/bin/sh
set -eu
mkdir -p public
find . -mindepth 1 -maxdepth 1 ! -name '.*' ! -name public ! -name node_modules ! -name vercel.json ! -name build-images.sh -exec cp -R {} public/ \;
npx --yes --package=sharp-cli@5.2.0 sharp -i imagenes/hero-alcala.png -o public/imagenes/hero-alcala.webp -f webp -q 82
npx --yes --package=sharp-cli@5.2.0 sharp -i imagenes/hero-alcala.png -o public/imagenes/hero-alcala-mobile.webp -f webp -q 80 resize 900
test -s public/index.html
test -s public/imagenes/hero-alcala.webp
test -s public/imagenes/hero-alcala-mobile.webp
wc -c public/imagenes/hero-alcala*.webp
