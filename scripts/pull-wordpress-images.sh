#!/usr/bin/env bash
# Downloads images from the old WordPress site into public/work/... with the
# filenames the new case studies expect. Run ONCE, from the repo root, BEFORE
# you cancel WordPress:   bash scripts/pull-wordpress-images.sh
# ALREADY RUN on 2026-12-08. Some files were later compressed/renamed (.png → .jpg/.webp),
# so re-running would add duplicate PNGs. Only re-run if public/work/ was lost.
set -euo pipefail
WP="https://yutakaozeki.com/wp-content/uploads"

get() { # get <wp-path> <dest>
  mkdir -p "$(dirname "public/work/$2")"
  if curl -fsSL "$WP/$1" -o "public/work/$2"; then echo "✓ $2"; else echo "✗ FAILED $1"; fi
}

# PREVENT
get 2024/09/asd.png                     prevent/hero.png
get 2024/09/group34.png                 prevent/affinity-map.png
get 2024/09/persona.png                 prevent/persona.png
get 2024/09/iphonesign.png              prevent/task-signup.png
get 2024/09/profile.png                 prevent/task-profile.png
get 2024/09/iphoneweight.png            prevent/task-examples.png
get 2024/09/iphonetree.png              prevent/task-tree.png
get 2024/09/iphone-12-isometric-stand-up-all-colors-mockup.jpg prevent/final.jpg
cp public/work/prevent/final.jpg public/work/prevent/cover.jpg 2>/dev/null || true

# Li-Re
get 2024/09/iphone12mockup.png          li-re/cover.png
get 2024/09/screenshot2022-05-03at12.15.42pm-1.png li-re/sketch-1.png
get 2024/09/screenshot2022-05-03at12.16.15pm.png   li-re/sketch-2.png
get 2024/09/signin.png                  li-re/signin.png
get 2024/09/reserveaspot.png            li-re/reserve.png
get 2024/09/floorchoose.png             li-re/floor-choose.png
get 2024/09/floorfloorplan.png          li-re/floor-plan.png
get 2024/09/confirmation.png            li-re/confirmation.png
# extras (not yet used in the page — Claude Code can place them)
get 2024/09/profile2-2.png              li-re/extra-profile.png
get 2024/09/img_6389-2.jpg              li-re/extra-photo.jpg
get 2024/09/renderedimage-2.jpeg        li-re/extra-render.jpeg
get 2024/09/104cd46c-7c86-4354-b76b-84f0b088d32d-2.jpeg li-re/extra-1.jpeg
get 2024/09/unknown1.jpg                li-re/extra-2.jpg
get 2024/09/unknown.png                 li-re/extra-3.png
get 2024/09/forgetpassword.png          li-re/forgot-password.png
get 2024/09/register.png                li-re/register.png
get 2024/09/mapoflibrary.png            li-re/map.png
get 2024/09/floorfloorplanroom.png      li-re/floor-plan-room.png
get 2024/09/mapoflibraryroom.png        li-re/map-room.png
get 2024/09/confirmationfinal.png       li-re/confirmation-final.png

# Buzzly
get 2024/09/buzzlygloss.png             buzzly/cover.png
get 2024/09/unsplash-image-zui2a-pse9o.jpg buzzly/research-ladybug.png
get 2024/09/scannabledocumentondec62021at4_08_32am-2.png buzzly/sketches.png
get 2024/09/1-2.png                     buzzly/logo-sketches.png
get 2024/09/yutakao-logodesignold.png   buzzly/logo-old.png
get 2024/09/yutakao-logodesignnew.png   buzzly/logo-new.png
get 2024/09/img_6870-1-2.jpg            buzzly/prototype.jpg
get 2024/09/img_6871-1-2.jpg            buzzly/prototype-2.jpg
get 2024/09/img_7085.png                buzzly/final-1.png
get 2024/09/img_7094-1.png              buzzly/final-2.png
get 2024/09/yutakao-dielines.png        buzzly/dielines.png
get 2024/09/sketch-01-2.png             buzzly/brand-inspiration.png
get 2024/09/1.1.jpg                     buzzly/layout-1.jpg
get 2024/09/1.4.png                     buzzly/layout-2.png
get 2024/09/1.2.png                     buzzly/application-sketches.png
get 2024/09/3-1.png                     buzzly/logo-sketches-2.png
# NOTE: logo-before-after.png doesn't exist yet. Ask Claude Code to place logo-old/logo-new side by side.

# Grand Ridge
get 2024/09/5726866-01.png              grand-ridge/cover.png
get 2024/09/we.png                      grand-ridge/page-1.png
get 2024/09/athlete.png                 grand-ridge/page-2.png

# Designs grid
get 2024/08/shonen-nuggets-01-1.png     designs/shonen-nuggets.png
get 2024/08/trivia-01.png               designs/trivia.png
get 2024/08/daruma-01.png               designs/daruma.png
get 2024/08/randomdarumas-1.png         designs/daruma-tote.png
get 2024/08/guestspeaker-01.png         designs/mext.png
get 2024/08/tomodachi-01.png            designs/tomodachi.png
get 2024/08/pumpkin2021.png             designs/pumpkin.png
get 2024/08/jasstshirt.png              designs/fujin-raijin.png

echo
echo "Done. Stock photos (Unsplash/Pexels persona & cactus images) were skipped on purpose."
echo "Also download your Gallery photos manually from the WordPress media library if you want them."
