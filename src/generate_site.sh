#!/usr/bin/env bash

cat header.tmpl server.tmpl footer.tmpl > ../site/server.html

cat header.tmpl powerwall.tmpl footer.tmpl > ../site/powerwall.html

cat header.tmpl index.tmpl footer.tmpl > ../site/index.html

cat header.tmpl email.tmpl footer.tmpl > ../site/email.html

cat header.tmpl gallery-liskl-networks-datacenter.tmpl footer.tmpl > ../site/gallery/liskl-networks-datacenter.html

cat header.tmpl flashpaper.tmpl footer.tmpl > ../site/flashpaper.html

cat header.tmpl plex-db-analyzer.tmpl footer.tmpl > ../site/plex-db-analyzer.html

cat header.tmpl video-ingestion.tmpl footer.tmpl > ../site/video-ingestion.html

cat header.tmpl coolledux.tmpl footer.tmpl > ../site/coolledux.html

cat header.tmpl storage-inventory.tmpl footer.tmpl > ../site/storage-inventory.html

cat header.tmpl claude-marketplace.tmpl footer.tmpl > ../site/claude-marketplace.html

cat header.tmpl shard.tmpl footer.tmpl > ../site/shard.html

cat header.tmpl ai-consensus.tmpl footer.tmpl > ../site/ai-consensus.html

cat header.tmpl mousemind.tmpl footer.tmpl > ../site/mousemind.html

# Papers: the "<!-- title: ... -->" first line of each template becomes the page <title>.
mkdir -p ../site/papers
for paper in papers/*.tmpl; do
  title="$(sed -n '1s/^<!-- title: \(.*\) -->$/\1/p' "$paper")"
  [ -n "$title" ] || { echo "$paper: first line must be <!-- title: ... -->" >&2; exit 1; }
  cat header.tmpl "$paper" footer.tmpl | awk -v title="$title" '/<title>/ { print "  <title>" title " | Loren Lisk</title>"; next } { print }' > "../site/papers/$(basename "$paper" .tmpl).html"
done
