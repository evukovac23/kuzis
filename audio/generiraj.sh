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
12-uc-uvod|Bok! Danas ću ti objasniti entropiju. To je mjera neizvjesnosti. Pogledaj poštenog novčića: ne znaš hoće li pasti glava ili pismo. Što misliš, kada je ta neizvjesnost najveća?
13-uc-graf|Točno! Pogledaj ovaj graf. Vrh krivulje je kod jedne polovine, a tamo je entropija najveća, jedan bit. A što se događa na rubovima, kad je p nula ili jedan?
14-uc-formula|Odlično! Što je ishod sigurniji, entropija je manja. Sad formula: H je minus zbroj p puta log dva od p. Znaš li zašto je tu logaritam?
15-uc-log|Naravno. Logaritam kaže na koju potenciju moram dignuti bazu. Na primjer, log dva od osam je tri, jer je dva na treću osam. Koliko je onda log dva od jedne polovine?
16-uc-kraj|Točno! Dva na minus prvu je jedna polovina. Zato je ispred formule minus: logaritam vjerojatnosti je negativan, a minus ga okrene u pozitivan. Bravo, sad znaš entropiju!
17-razumijem|Razumijem, nema problema.
18-slika-kratko|Možete li mi to pokazati na slici?
19-aha-log|Aha, jasno. A zašto je u formuli logaritam?
20-pot-kratko|Logaritam kaže na koju potenciju dignem bazu. Na primjer, log dva od osam je tri. Koliko je onda log dva od jedne polovine?
21-kraj-kratko|Točno! Dva na minus prvu je jedna polovina, zato je ispred formule minus. Bravo, sad znaš entropiju!
LINES

