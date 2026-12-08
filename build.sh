#!/bin/sh
# index.html, verbs.html, words.html, a2*.html, my.html, games.html va stats.html — artifact uchun yoziladi: ularda <!doctype>, <html>, <head> yoʻq,
# chunki Claude artifact sahifani nashr paytida oʻzi shu qobiqqa oʻraydi.
# GitHub Pages uchun esa toʻliq hujjat kerak, shuning uchun shu skript
# ulardan docs/ ichidagi sahifalarni yasaydi. Saytni yangilash:
#   sh build.sh && git commit -am "yangilandi" && git push

set -e
cd "$(dirname "$0")"
mkdir -p docs
cp assets/* docs/
SHARED="ui.css ui.js lessons.css lessons.js a2-units.js a2-listening-data.js a2-listening-tasks.js a2-reading-data.js a2-speaking-data.js verbs-data.js a1-data.js a2-data.js cards-data.js pics-data.js cards-ui.js"
cp $SHARED docs/
# GitHub Pages fayllarni 10 daqiqa keshda saqlaydi: yangi sahifa eski css/js bilan ochilib qolmasligi uchun
# manzilga fayl mazmunidan olingan versiya qoʻshiladi (ui.css -> ui.css?v=123456). Fayl oʻzgarsa, versiya ham oʻzgaradi.
VERS=""
for f in $SHARED; do
  v=$(tr -d '
' < "$f" | cksum | cut -d' ' -f1)
  VERS="$VERS;s#\"$f\"#\"$f?v=$v\"#g"
done
VERS="${VERS#;}"
# audio/ ichida ichki papkalar ham bor (audio/a2/student, audio/a2/workbook), shuning uchun -r
# soʻz kartalari rasmlari (cards/<soʻz>.jpg)
for d in cards pics; do if [ -d $d ]; then rm -rf docs/$d && mkdir -p docs/$d && cp -r $d/. docs/$d/; fi; done
if [ -d audio ]; then rm -rf docs/audio && mkdir -p docs/audio && cp -r audio/. docs/audio/; fi

SITE="https://ruzmatjs.github.io/irregular-verbs/"

# page <manba> <natija> <sarlavha> <tavsif> <manzil>
page() {
  {
    cat <<HEAD
<!doctype html>
<html lang="uz">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<meta name="theme-color" content="#1f4f4a">
<meta name="description" content="$4">
<link rel="icon" href="logo.svg" type="image/svg+xml">
<link rel="alternate icon" href="favicon.ico" sizes="48x48">
<link rel="apple-touch-icon" href="icon-192.png">
<link rel="manifest" href="site.webmanifest">
<meta property="og:type" content="website">
<meta property="og:title" content="$3">
<meta property="og:description" content="$4">
<meta property="og:url" content="$5">
<meta property="og:image" content="${SITE}og.png">
<meta property="og:image:width" content="1200">
<meta property="og:image:height" content="630">
<meta name="twitter:card" content="summary_large_image">
<style>
  :root{color-scheme:light;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}
  body{margin:0;font:14px system-ui,sans-serif}
  img{max-width:100%}
  [hidden]{display:none!important}
</style>
HEAD
    sed -n '1,/^<\/style>$/p' "$1"
    printf '</head>\n<body>\n'
    sed -n '/^<header class="top"/,$p' "$1"
    printf '</body>\n</html>\n'
  } | sed "$VERS" > "$2"
  echo "$2 tayyor ($(wc -l < "$2") qator)"
}

page index.html docs/index.html "Ingliz tili mashqlari — bosh sahifa" \
  "Irregular verbs, A1 va A2 soʻzlari, listening, reading, speaking, oʻz lugʻatingiz va kundalik takrorlash. Oʻzbek tilida." "$SITE"
page verbs.html docs/verbs.html "Irregular Verbs Trainer" \
  "100 ta ingliz tilidagi notoʻgʻri feʻlni yodlash uchun mashq sayti. Oʻzbek tilida." "${SITE}verbs.html"
page words.html docs/words.html "A1 Vocabulary Trainer" \
  "A1 kursining 24 ta unitidagi 1372 ta inglizcha soʻzni yodlash uchun mashq sayti. Oʻzbek tilida." "${SITE}words.html"
page a2.html docs/a2.html "A2 Vocabulary Trainer" \
  "A2 kursining 24 ta unitidagi 1028 ta inglizcha soʻzni yodlash uchun mashq sayti. Oʻzbek tilida." "${SITE}a2.html"
page a2-listening.html docs/a2-listening.html "A2 Listening" \
  "A2 darajasidagi listening mashqlari: dialoglar, savollar va matni. Oʻzbek tilida." "${SITE}a2-listening.html"
page a2-reading.html docs/a2-reading.html "A2 Reading" \
  "A2 darajasidagi reading mashqlari: kitoblardagi matnlar, True / False / Not Given savollari va tarjimasi. Oʻzbek tilida." "${SITE}a2-reading.html"
page a2-speaking.html docs/a2-speaking.html "A2 Speaking" \
  "A2 darajasidagi speaking mashqlari: savollar, ovoz yozish va namuna javoblar. Oʻzbek tilida." "${SITE}a2-speaking.html"
page my.html docs/my.html "Lugʻatim — qidiruv va kundalik takrorlash" \
  "Feʻllar, A1 va A2 soʻzlari orasidan qidirish, oʻz lugʻatingizni yuritish va xato qilingan soʻzlarni har kuni takrorlash. Oʻzbek tilida." "${SITE}my.html"
page games.html docs/games.html "Oʻyinlar — ingliz soʻzlarini oʻynab oʻrganish" \
  "60 soniya, juftlar, harflar va soʻzni top: feʻllar, A1, A2 va oʻz soʻzlaringiz bilan qiziqarli oʻyinlar. Oʻzbek tilida." "${SITE}games.html"
page stats.html docs/stats.html "Statistika — Irregular Verbs, A1 va A2 soʻzlar" \
  "Ingliz tili mashqlari natijalari: kunlik faollik, ketma-ket kunlar, yodlangan soʻzlar va eng qiyin soʻzlar." "${SITE}stats.html"
