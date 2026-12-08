#!/bin/sh
# Rebuilds index.html from its three parts (src/). Vercel serves the committed index.html as-is.
cat src/head.html src/body.html src/foot.html > index.html
