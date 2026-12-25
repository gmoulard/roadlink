// Maquettes « Instruments » (proposition du 2026-12-25, non validée).
// Depuis la racine du dépôt : node docs/maquettes/source/instruments.js
const fs = require('fs'), path = require('path'), os = require('os');
const { chromium } = require('playwright');
const racine = path.resolve(__dirname, '../../..');
const police = f => 'file://' + path.join(racine, 'app/assets/fonts', f);
const C = { encre:'#14231C', douce:'#4B5F55', neige:'#F1F5F2', lichen:'#DCE7E0', sapin:'#173B2D',
  foret:'#2E6049', versant:'#9DBFAE', ciel:'#C5DDD6', jaune:'#FFC61A', alerte:'#C22F2F', bleu:'#1D5FA8' };
const MAX = 6.8, ECHELLE = MAX * 1.1, INST = 4.8, MOY = 3.1, MOUV = 4.1;
const fr = v => v.toFixed(1).replace('.', ',');

function cadran() {
  const cx = 180, cy = 172, R = 160, a = v => (-135 + 270 * v / ECHELLE) * Math.PI / 180;
  const p = (v, r) => [cx + r * Math.sin(a(v)), cy - r * Math.cos(a(v))].map(n => n.toFixed(1));
  let s = `<circle cx="${cx}" cy="${cy}" r="${R}" fill="#fff" stroke="${C.sapin}" stroke-width="7"/>`;
  s += `<path d="M ${p(MAX,142)} A 142 142 0 0 1 ${p(ECHELLE,142)}" fill="none" stroke="${C.versant}" stroke-width="9"/>`;
  for (let v = 0; v <= ECHELLE; v += 0.5) {
    const g = Number.isInteger(v);
    const [x1,y1] = p(v,147), [x2,y2] = p(v, g ? 132 : 140);
    s += `<line x1="${x1}" y1="${y1}" x2="${x2}" y2="${y2}" stroke="${C.encre}" stroke-width="${g?3:1.5}"/>`;
    if (g) { const [x,y] = p(v,113); s += `<text x="${x}" y="${+y+7}" class="chiffre">${v}</text>`; }
  }
  const [mx,my] = p(MAX,153), [lx,ly] = p(MAX,96);
  s += `<circle cx="${mx}" cy="${my}" r="5" fill="${C.encre}"/><text x="${lx}" y="${+ly+2}" class="max">max ${fr(MAX)}</text>`;
  s += `<text x="${cx}" y="${cy+96}" class="grand">${fr(INST)}</text><text x="${cx}" y="${cy+118}" class="unite">km/h · instantanée</text>`;
  const aiguille = (v, long, larg, fill, contour) =>
    `<g transform="rotate(${-135+270*v/ECHELLE} ${cx} ${cy})"><path d="M ${cx-larg} ${cy+14} L ${cx-1.5} ${cy-long} L ${cx+1.5} ${cy-long} L ${cx+larg} ${cy+14} Z" fill="${fill}" stroke="${contour}" stroke-width="2" stroke-linejoin="round"/></g>`;
  s += aiguille(MOY, 100, 7, C.versant, C.encre) + aiguille(MOUV, 122, 6, C.foret, '#fff') + aiguille(INST, 140, 8, C.jaune, C.encre);
  s += `<circle cx="${cx}" cy="${cy}" r="13" fill="${C.sapin}"/><circle cx="${cx}" cy="${cy}" r="4" fill="${C.jaune}"/>`;
  return `<svg viewBox="0 0 360 344" width="340">${s}</svg>`;
}

function graphe() {
  const L = 358, H = 170, x0 = 30, y0 = 146, w = L - x0 - 6, h = 134;
  const Y = v => (y0 - h * v / ECHELLE).toFixed(1), X = m => (x0 + w * m / 122).toFixed(1);
  const pauses = [[38,49],[83,101]];
  let pts = [], alea = 7;
  for (let m = 0; m <= 122; m += 1) {
    alea = (alea * 73 + 29) % 101;
    let v = 4.1 + 0.8*Math.sin(m/7) + (alea-50)/90;
    if (m > 58 && m < 66) v += 1.6 * Math.sin((m-58)/8*Math.PI);
    if (m === 62) v = MAX;
    if (m < 3) v = m * 1.4;
    if (pauses.some(([a,b]) => m >= a && m <= b)) v = 0;
    if (m === 122) v = INST;
    pts.push(`${X(m)},${Y(Math.min(v, MAX))}`);
  }
  let s = pauses.map(([a,b]) => `<rect x="${X(a)}" y="${y0-h}" width="${X(b)-X(a)}" height="${h}" fill="${C.lichen}"/><text x="${(+X(a)+ +X(b))/2}" y="${y0-h+13}" class="axe" text-anchor="middle">pause</text>`).join('');
  for (const v of [0,2,4,6]) s += `<line x1="${x0}" x2="${x0+w}" y1="${Y(v)}" y2="${Y(v)}" stroke="${C.versant}" stroke-width="1"/><text x="${x0-8}" y="${+Y(v)+4}" class="axe" text-anchor="end">${v}</text>`;
  s += `<polyline points="${pts.join(' ')}" fill="none" stroke="${C.encre}" stroke-width="4.5" stroke-linejoin="round"/><polyline points="${pts.join(' ')}" fill="none" stroke="${C.jaune}" stroke-width="2.2" stroke-linejoin="round"/>`;
  s += `<line x1="${x0}" x2="${x0+w}" y1="${Y(MOY)}" y2="${Y(MOY)}" stroke="${C.versant}" stroke-width="3" stroke-dasharray="3 4"/><line x1="${x0}" x2="${x0+w}" y1="${Y(MOUV)}" y2="${Y(MOUV)}" stroke="${C.foret}" stroke-width="2.5" stroke-dasharray="9 5"/>`;
  [['0 h',0],['0 h 30',30],['1 h',60],['1 h 30',90],['2 h 02',122]].forEach(([t,m],i) => s += `<text x="${X(m)}" y="${y0+18}" class="axe" text-anchor="${i==0?'start':i==4?'end':'middle'}">${t}</text>`);
  return `<svg viewBox="0 0 ${L} ${H}" width="${L}">${s}</svg>`;
}

const icone = d => `<svg viewBox="0 0 24 24" width="24" height="24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">${d}</svg>`;
const I = {
  note:'<path d="M5 4h14v10l-6 6H5z M13 20v-6h6 M8 9h8"/>', photo:'<path d="M4 8h3l2-3h6l2 3h3v11H4z"/><circle cx="12" cy="13" r="3.5"/>',
  micro:'<rect x="9" y="3" width="6" height="11" rx="3"/><path d="M5 11a7 7 0 0 0 14 0 M12 18v3"/>',
  envoi:'<path d="M12 21s7-6 7-12a7 7 0 1 0-14 0c0 6 7 12 7 12z"/><circle cx="12" cy="9" r="2.5"/>',
  instr:'<path d="M4 18a9 9 0 1 1 16 0 M12 14l4-5"/><circle cx="12" cy="14" r="1.5"/>',
  livre:'<path d="M12 6c-3-2-6-2-8-1v13c2-1 5-1 8 1 3-2 6-2 8-1V5c-2-1-5-1-8 1z M12 6v13"/>',
  lien:'<path d="M12 15V4 M8 7l4-4 4 4 M5 13v7h14v-7"/>', regl:'<path d="M4 8h10 M18 8h2 M4 16h2 M10 16h10"/><circle cx="16" cy="8" r="2"/><circle cx="8" cy="16" r="2"/>',
  retour:'<path d="M19 12H5 M11 6l-6 6 6 6"/>', g:'<path d="M15 6l-6 6 6 6"/>', d:'<path d="M9 6l6 6-6 6"/>', lune:'<path d="M20 14A8 8 0 0 1 10 4a8 8 0 1 0 10 10z"/>',
};
const bande = titre => `<div class="bande"><b>${icone(I.retour)}</b><b>${icone(I.g)}</b><h2>${titre}</h2><b>${icone(I.d)}</b><b>${icone(I.lune)}</b></div>`;

function carte(h, trait) {
  let n = `<rect width="390" height="${h}" fill="#B4D5A4"/>`;
  for (let i = 1; i <= 9; i++) n += `<ellipse cx="${140+i*3}" cy="${h*0.22+i*4}" rx="${i*27}" ry="${i*19}" fill="none" stroke="#8DB583" stroke-width="1.3" transform="rotate(-12 140 ${h*0.22})"/>`;
  n += `<path d="M300 ${h*0.62} q40 -30 90 -20 v70 q-50 20 -90 -10z" fill="#A9D2DD"/><path d="M-5 ${h*0.86} C110 ${h*0.76} 200 ${h*0.9} 395 ${h*0.74}" fill="none" stroke="#fff" stroke-width="9"/>`;
  n += `<path d="M-5 ${h*0.4} C90 ${h*0.42} 120 ${h*0.6} 250 ${h*0.45} S330 ${h*0.2} 395 ${h*0.16}" fill="none" stroke="#B5533C" stroke-width="2" stroke-dasharray="6 5"/>`;
  const t = `M60 ${h*0.82} C130 ${h*0.74} 60 ${h*0.66} 120 ${h*0.6} S220 ${h*0.66} 214 ${h*0.54} S250 ${h*0.47} 232 ${h*0.44}`;
  n += `<path d="${t}" fill="none" stroke="#0E3A6B" stroke-width="5" stroke-linecap="round"/>`;
  n += `<line x1="232" y1="${h*0.44}" x2="312" y2="${h*0.2}" stroke="${C.bleu}" stroke-width="3"/><path d="M312 ${h*0.2} v-28 l22 8 -22 9" fill="${C.bleu}" stroke="${C.bleu}" stroke-width="2"/><rect x="226" y="${h*0.32-15}" width="108" height="28" rx="14" fill="${C.bleu}"/><text x="280" y="${h*0.32+4}" fill="#fff" font-size="13" font-weight="700" text-anchor="middle">027° · 1,2 km</text>`;
  n += `<circle cx="232" cy="${h*0.44}" r="11" fill="#2477D9" stroke="#fff" stroke-width="4"/>`;
  return `<svg viewBox="0 0 390 ${h}" width="390" height="${h}">${n}</svg>`;
}

const tuile = (i,t) => `<div class="tuile">${icone(I[i])}<span>${t}</span></div>`;
const btn = (i,t,c='') => `<div class="btn ${c}">${icone(I[i])}${t}</div>`;
const valeur = (coul, nom, v, det) => `<div class="val"><i style="background:${coul}"></i><span>${nom}</span><b>${v}</b><small>${det}</small></div>`;

const ecrans = [
['1. Sortie en cours : « Instruments » remplace « Carte »', `
  <div class="corps sortie"><div class="entete"><div><h1>Balade en forêt</h1><p>Dernier point envoyé à 15:30</p></div><div class="chif">2 h 02<br>6,4 km</div></div>
  <div class="bien">✓<div><b>Tout va bien</b><small>Dernier envoi il y a 20 min</small></div></div>
  <div class="ligne">${btn('envoi','Envoyer position')}${btn('instr','Instruments','nouveau')}</div>
  <h3>Partager un moment</h3><div class="ligne">${tuile('note','Note')}${tuile('photo','Photo')}${tuile('micro','Voix')}</div>
  <div class="ligne">${btn('livre','Logbook')}${btn('lien','Envoyer le lien')}</div><div class="ligne">${btn('regl','Réglages')}</div>
  <div class="ligne"><div class="btn sos">SOS</div><div class="btn rentre">Je suis rentré</div></div></div>`],
['2. Instrument « Carte » (reprise de NautiLink)', `
  ${bande('Carte')}<div class="plein">${carte(774)}
  <div class="col"><div class="rond couv">📶</div><div class="rond">⚑</div><div class="rond large">Recentrer</div><div class="rond">+</div><div class="rond">−</div></div>
  <div class="mention">© les contributeurs d’OpenStreetMap</div></div>`],
['3. Instrument « Vitesse de marche »', `
  ${bande('Vitesse de marche')}<div class="corps vit">${cadran()}
  <div class="ligne vals">${valeur(C.jaune,'Instantanée',fr(INST),'maintenant')}${valeur(C.versant,'Moyenne',fr(MOY),'avec les pauses')}${valeur(C.foret,'Sans les pauses',fr(MOUV),'en mouvement')}</div>
  <div class="boite"><div class="titre"><b>Historique</b><span>depuis le départ</span></div>${graphe()}</div>
  <p class="pied">6,4 km en 2 h 02, dont 29 min de pause</p></div>`],
];

const html = `<!doctype html><meta charset="utf-8"><style>
@font-face{font-family:F;src:url(${police('Figtree-Regular.ttf')})}
@font-face{font-family:F;font-weight:700;src:url(${police('Figtree-Bold.ttf')})}
@font-face{font-family:B;src:url(${police('BricolageGrotesque-ExtraBold.ttf')})}
*{box-sizing:border-box;margin:0;padding:0}body{font-family:F;color:${C.encre};background:#fff;display:flex;gap:28px;padding:24px;width:1274px}
.legende{font-weight:700;font-size:15px;margin-bottom:10px;height:20px}
.tel{width:390px;height:844px;border-radius:28px;overflow:hidden;background:${C.neige};border:2px solid ${C.versant};position:relative}
svg{display:block}.corps{padding:14px 16px;display:flex;flex-direction:column;gap:9px}
.entete{display:flex;justify-content:space-between}h1{font:25px B}h2{font:19px B;flex:1;text-align:center}h3{font-size:15px}p{color:${C.douce};font-size:14px}
.chif{font:21px B;text-align:right;line-height:1.2}
.bien{background:${C.jaune};border-radius:22px;padding:12px 22px;display:flex;gap:20px;align-items:center;font-size:28px}.bien b{font:21px B;display:block}.bien small{font-size:13px;display:block}
.ligne{display:flex;gap:10px}.ligne>*{flex:1}
.btn{height:46px;border:1.5px solid ${C.versant};border-radius:14px;display:flex;align-items:center;justify-content:center;gap:8px;font-weight:700;font-size:15px}
.nouveau{border:3px solid ${C.sapin};background:${C.lichen}}
.tuile{background:${C.lichen};border-radius:16px;height:66px;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:4px;font-weight:700;font-size:14px}
.sos{background:${C.alerte};color:#fff;border:0;border-radius:30px;height:52px}.rentre{border:2.5px solid ${C.sapin};color:${C.sapin};border-radius:30px;height:52px}
.bande{height:66px;background:${C.sapin};color:#fff;display:flex;align-items:center;padding:0 6px}.bande b{width:44px;height:44px;display:flex;align-items:center;justify-content:center}
.plein{position:relative}.col{position:absolute;right:12px;bottom:40px;display:flex;flex-direction:column;gap:10px;align-items:flex-end}
.rond{width:86px;height:46px;border-radius:14px;background:#fff;box-shadow:0 2px 8px #0004;display:flex;align-items:center;justify-content:center;font-size:21px;font-weight:700}.large{font-size:14px}
.mention{position:absolute;right:10px;bottom:10px;font-size:11px;background:#ffffffcc;padding:2px 6px;border-radius:6px}
.sortie{padding-top:48px;gap:14px;height:100%}.sortie>.ligne:last-child{margin-top:auto;margin-bottom:14px}
.vit{align-items:center;gap:10px;padding:12px 16px}.vit .ligne{align-self:stretch;gap:8px}
.val{background:${C.lichen};border-radius:16px;padding:8px 4px;text-align:center}.val i{display:block;width:34px;height:7px;border-radius:4px;margin:0 auto 4px;border:1px solid ${C.encre}}
.val span{font-size:13px;font-weight:700;display:block;white-space:nowrap}.val b{font:28px B}.val small{display:block;font-size:11px;color:${C.douce}}
.boite{background:#fff;border-radius:18px;padding:10px 0 6px;align-self:stretch}.titre{display:flex;justify-content:space-between;padding:0 14px 6px;font-size:14px}.titre span{color:${C.douce}}
.chiffre{font:20px B;text-anchor:middle;fill:${C.encre}}.grand{font:42px B;text-anchor:middle;fill:${C.encre}}.unite{font:13px F;text-anchor:middle;fill:${C.douce}}.max{font:700 11px F;text-anchor:middle;fill:${C.douce}}
.axe{font:11px F;fill:${C.douce}}</style>
${ecrans.map(([t,c]) => `<div><div class="legende">${t}</div><div class="tel">${c}</div></div>`).join('')}`;

(async () => {
  const f = path.join(os.tmpdir(), 'roadlink-instruments.html'); fs.writeFileSync(f, html);
  const b = await chromium.launch(); const page = await b.newPage({ viewport:{ width:1274, height:930 }, deviceScaleFactor:2 });
  await page.goto('file://' + f); await page.evaluate(() => document.fonts.ready);
  await page.screenshot({ path: path.join(racine, 'docs/maquettes/instruments.png'), fullPage:true }); await b.close();
})();
