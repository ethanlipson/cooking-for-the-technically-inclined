#!/bin/sh
# Fails if any image file lacks an entry in images/credits.yaml,
# and lists entries that still need permission.
cd "$(dirname "$0")/.." || exit 1
status=0
for f in $(cd images && find . -type f \( -name '*.jpg' -o -name '*.jpeg' -o -name '*.png' -o -name '*.webp' \) | sed 's|^\./||'); do
  if ! grep -q "file: $f\$" images/credits.yaml; then
    echo "MISSING CREDIT: images/$f"
    status=1
  fi
done
awk '/file:/{f=$NF} /status: needs-permission/{print "NEEDS PERMISSION: images/" f}' images/credits.yaml
[ $status -eq 0 ] && echo "All images have credit entries."
exit $status
