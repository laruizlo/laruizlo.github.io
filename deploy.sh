#!/bin/bash
# Serve the site locally in Docker (the old jekyll/jekyll image is no longer maintained).
docker run --rm \
  --volume="$PWD:/srv/jekyll:Z" \
  --workdir /srv/jekyll \
  --publish "[::1]:4000:4000" \
  ruby:3.3 \
  sh -c "bundle install && bundle exec jekyll serve --host 0.0.0.0"
