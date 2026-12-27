#!/usr/bin/env bash

# Stylesheet links carry a hash of the file, so browsers fetch a changed stylesheet
# instead of reusing a cached one.
header="$(mktemp)"
trap 'rm -f "$header"' EXIT
cp header.tmpl "$header"
for css in main recommend print; do
  hash="$(sha256sum "../site/assets/css/$css.css" | cut -c1-10)"
  sed -i "s|/assets/css/$css\.css'|/assets/css/$css.css?v=$hash'|" "$header"
done

cat "$header" server.tmpl footer.tmpl > ../site/server.html

cat "$header" powerwall.tmpl footer.tmpl > ../site/powerwall.html

cat "$header" index.tmpl footer.tmpl > ../site/index.html

cat "$header" email.tmpl footer.tmpl > ../site/email.html

cat "$header" gallery-liskl-networks-datacenter.tmpl footer.tmpl > ../site/gallery/liskl-networks-datacenter.html

cat "$header" flashpaper.tmpl footer.tmpl > ../site/flashpaper.html

cat "$header" plex-db-analyzer.tmpl footer.tmpl > ../site/plex-db-analyzer.html

cat "$header" video-ingestion.tmpl footer.tmpl > ../site/video-ingestion.html

cat "$header" coolledux.tmpl footer.tmpl > ../site/coolledux.html

cat "$header" storage-inventory.tmpl footer.tmpl > ../site/storage-inventory.html

cat "$header" claude-marketplace.tmpl footer.tmpl > ../site/claude-marketplace.html

cat "$header" shard.tmpl footer.tmpl > ../site/shard.html

cat "$header" ai-consensus.tmpl footer.tmpl > ../site/ai-consensus.html

cat "$header" mousemind.tmpl footer.tmpl > ../site/mousemind.html

# Papers: the "<!-- title: ... -->" first line of each template becomes the page <title>.
mkdir -p ../site/papers
for paper in papers/*.tmpl; do
  title="$(sed -n '1s/^<!-- title: \(.*\) -->$/\1/p' "$paper")"
  [ -n "$title" ] || { echo "$paper: first line must be <!-- title: ... -->" >&2; exit 1; }
  cat "$header" "$paper" footer.tmpl | awk -v title="$title" '/<title>/ { print "  <title>" title " | Loren Lisk</title>"; next } { print }' > "../site/papers/$(basename "$paper" .tmpl).html"
done
