/* Soʻz kartasi — my.html va a2.html uchun umumiy.
   Toʻliq karta: CARDS (cards-data.js) — rasm, soʻz boʻlaklari, kelib chiqishi, hikoya; rasmi cards/ da.
   Faqat rasm: PICS (pics-data.js) — kartasi yoʻq soʻzlar uchun, rasmi pics/ da; qiymati [muallif, litsenziya, Commons sahifasi].
   Kalit: kichik harf, qavssiz, apostrofsiz, defis oʻrniga boʻshliq, «to»siz (my.html dagi fold() bilan bir xil). */
function wcKey(en) {
  return String(en || "").replace(/\([^)]*\)/g, " ").toLowerCase()
    .replace(/[ʻʼ‘’`´']/g, "").replace(/\s*[—–-]\s*/g, " ").replace(/[….!?]/g, "")
    .replace(/\s+/g, " ").trim().replace(/^to /, "");
}
function wcFind(en) {
  var k = wcKey(en);
  if (typeof CARDS !== "undefined" && CARDS.hasOwnProperty(k)) return { k: CARDS[k].same || k, full: true };   /* apologise → apologize */
  if (typeof PICS !== "undefined" && PICS.hasOwnProperty(k)) return { k: k, full: false };
  return null;
}
function wcEsc(s) { return String(s).replace(/[&<>"]/g, function (c) { return { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" }[c]; }); }
/* Natijalar roʻyxati uchun: qator oʻngidagi rasm va (toʻliq kartada) eslab qolish hikoyasi. Rasm yoʻq boʻlsa — null */
function wcMini(en) {
  var f = wcFind(en);
  if (!f) return null;
  var c = f.full ? CARDS[f.k] : {};
  return {
    img: '<img class="res-pic" src="' + (f.full ? "cards/" : "pics/") + wcEsc(encodeURIComponent(f.k.replace(/ /g, "-"))) + '.jpg" alt="" loading="lazy">',
    s: c.s ? '<span class="res-s">' + wcEsc(c.s) + "</span>" : ""
  };
}
function wcHtml(f) {
  var c = f.full ? CARDS[f.k] : { i: PICS[f.k] }, i = c.i || [];
  var h = '<div class="wcard' + (f.full ? "" : " pic") + '"><img src="' + (f.full ? "cards/" : "pics/") +
    wcEsc(encodeURIComponent(f.k.replace(/ /g, "-"))) + '.jpg" alt="" loading="lazy"><div>';
  if (c.p) h += '<div class="wc-parts">' + c.p.map(function (p) { return "<span><b>" + wcEsc(p[0]) + "</b> — " + wcEsc(p[1]) + "</span>"; }).join("") + "</div>";
  if (c.o) h += "<p><small>Kelib chiqishi</small>" + wcEsc(c.o) + "</p>";
  if (c.k) h += "<p><small>Bogʻlanish</small>" + wcEsc(c.k) + "</p>";
  if (c.s) h += '<p class="wc-s">' + wcEsc(c.s) + "</p>";
  if (i[2]) h += '<p class="wc-cr">Rasm: <a href="' + wcEsc(i[2]) + '" target="_blank" rel="noopener">' + wcEsc(i[0] || "Wikimedia Commons") + "</a>, " + wcEsc(i[1]) + "</p>";
  return h + "</div></div>";
}
