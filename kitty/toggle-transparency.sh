#!/bin/bash

THEME=~/.config/kitty/themes/current-theme.conf

# In-place sed that works with both GNU (Linux) and BSD (macOS) sed
sed_inplace() {
  if sed --version >/dev/null 2>&1; then
    sed -i "$@"
  else
    sed -i '' "$@"
  fi
}

if grep -q 'background_opacity 0.9' "$THEME"; then
  sed_inplace 's/background_opacity 0.9/background_opacity 1/g' "$THEME"
  echo "Done! Reload kitty config!"
elif grep -q 'background_opacity 1' "$THEME"; then
  sed_inplace 's/background_opacity 1/background_opacity 0.9/g' "$THEME"
  echo "Done! Reload kitty config!"
else
  echo "There's no background_opacity present in the current kitty theme..."
fi
