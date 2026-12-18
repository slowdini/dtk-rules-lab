#!/bin/sh
# The spike's stand-in for a test suite. Each file in spike/ is a change one pull request makes.
sleep 90
if [ -f spike/a ] && [ -f spike/b ]; then
  echo "spike/a and spike/b break the build together"
  exit 1
fi
if [ -f spike/c ] && [ ! -f spike/c-ok ]; then
  echo "spike/c needs spike/c-ok on dev"
  exit 1
fi
echo "ok"
