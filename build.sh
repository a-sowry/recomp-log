#!/bin/sh
# Cloudflare Pages build: copies only the web app into dist/, so the iPhone project,
# Supabase functions and notes in this repo aren't served on the website.
set -e
rm -rf dist && mkdir -p dist
cp index.html app.js app.css config.js sw.js legal.css privacy.html terms.html support.html _headers dist/
cp manifest*.webmanifest dist/
cp -R fonts icons vendor dist/
echo "Built dist/ with $(find dist -type f | wc -l) files"
