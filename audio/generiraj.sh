#!/bin/bash
# Generira govor AI učenika (macOS glas Lana, hr_HR) u audio/*.m4a
# Prvi stupac = ime datoteke, drugi = što se izgovara. Tekst mora odgovarati stavci AUDIO u kuzis.html.
cd "$(dirname "$0")"
while IFS='|' read -r name text; do
  say -v Lana -r 170 -o "$name.aiff" "$text" && afconvert -f m4af -d aac -b 64000 "$name.aiff" "$name.m4a" && rm "$name.aiff"
done <<'LINES'
01-bok|Danas me učiš entropiju. Što je to?
02-formula|Aha! A kako tu neizvjesnost izračunam? Možete mi napisati formulu?
03-logaritam|Aha, što je ishod sigurniji, entropija je manja. Sad mi je jasnije. A zašto je u formuli logaritam? Što on zapravo govori?
04-polovina|Super. A koliko je onda log dva od jedne polovine?
05-minus|Ovo s polovinom mi još nije jasno, zapisao sam si. I zašto je ispred formule minus?
06-hvala|Hvala, profesore! Pod naučeno je ono što sam zapamtio.
07-slika|Hvala na slici, profesore! Vidim je. Što na njoj trebam primijetiti? Označi mi to olovkom ili flomasterom.
08-oznaka|Aha, označio si taj dio slike. Dobro, pazit ću na njega. Kako se to povezuje s entropijom? Objasni mi.
09-pokazi|Hmm, možete li mi to nekako pokazati? Imate li možda sliku ili graf?
10-krivulja|Aha, vidim krivulju! Što točno trebam primijetiti na njoj?
11-vrh|Zašto je vrh baš kod jedne polovine? Što se događa na rubovima?
LINES

