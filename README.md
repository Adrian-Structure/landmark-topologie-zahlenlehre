# Landmark Topologie Zahlenlehre

Der Ramanujan-Schnitt bei D₅: Unter den Graphen der Wurzelsysteme Dₙ
(Ecken ±eᵢ±eⱼ, Kante genau dann, wenn ⟨r,s⟩ = 1) sind genau D₃, D₄ und D₅
Ramanujan-Graphen. Ab D₆ ist es keiner mehr. Für D₅ liegen damit alle
nichttrivialen Pole der Ihara-Zeta auf Re(s) = ½, für D₆ nicht.

Teil der Adrian-Struktur von Roberto Ernesto Adrian. Das Ramanujan-Fenster
m² + 1 ≤ 4m ⇔ m ≤ 3 steht bereits in `AdrianDreiLuecken.lean` (02.11.2026);
der Satz `cut` hier ist dieselbe Aussage in anderer Form.

## Paper

`paper/landmark_topologie_zahlenlehre.pdf` (LaTeX-Quelle daneben, Abbildungen als TikZ-Vektorgrafik):
alle Befunde dieses Repos mit Statusklasse L/K/N/Z/Q.

## Ergebnis

| n | Ecken | Grad k | größter nichttrivialer Eigenwert | 2√(k−1) | Ramanujan |
|---|---|---|---|---|---|
| 3 | 12 | 4 | 2 | 3,464 | ja |
| 4 | 24 | 8 | 4 | 5,292 | ja |
| 5 | 40 | 12 | 6 | 6,633 | ja |
| 6 | 60 | 16 | 8 | 7,746 | nein |
| 7 | 84 | 20 | 10 | 8,718 | nein |
| 8 | 112 | 24 | 12 | 9,592 | nein |

Spektrum von D₅: 12 (1×), 6 (5×), 2 (4×), 0 (10×), −2 (15×), −4 (5×).

## Was in Lean bewiesen ist (`lean/RamanujanD5.lean`)

Reines Lean 4 (Version 4.21.0), ohne Mathlib, ohne `native_decide`, ohne `sorry`,
ohne eigenes `axiom`. Die Rechnungen laufen mit `decide +kernel` im Lean-Kern.

| Satz | Inhalt | Axiome |
|---|---|---|
| `D5_vertices`, `D5_regular` | D₅ hat 40 Ecken und ist 12-regulär | keine |
| `D5_annihilated` | (A−12)(A−6)(A−2)·A·(A+2)(A+4) = 0, exakt in ℤ, alle 40 Spalten | keine |
| `D5_eigen6` | 6 ist nichttrivialer Eigenwert (expliziter Eigenvektor ⟂ 𝟙) | keine |
| `D5_ramanujan_roots` | jede nichttriviale Nullstelle λ erfüllt λ² ≤ 44 | keine |
| `D3_*`, `D4_*` | dasselbe für D₃ und D₄ | keine |
| `D6_eigen8`, `D7_eigen10`, `D8_eigen12` | nichttrivialer Eigenwert 2(n−2) mit (2(n−2))² > 4(k−1): kein Ramanujan-Graph | keine |
| `cut` | (2m)² ≤ 4(4m−1) ⇔ m ≤ 3 für alle m ≥ 1, also Schnitt bei n = 5 | propext, Classical.choice, Quot.sound |
| `D5_ihara`, `D6_ihara_off` | λ² < 4q für D₅ (Pole auf \|u\| = 1/√q), für D₆ verletzt | keine |

Prüfen:

```
lean lean/RamanujanD5.lean
```

Laufzeit etwa 3 Minuten. Am Ende druckt Lean die verwendeten Axiome.

## Ihara-Polwinkel als Kosinus

Jeder nichttriviale Eigenwert λ gibt Pole u = e^{±iφ}/√q mit cos φ = λ/(2√q).
Damit ist cos²φ = λ²/(4q) rational, und Ramanujan heißt: jeder Eigenwert hat
einen reellen Winkel (cos²φ ≤ 1).

| D₅, λ | 6 | 2 | 0 | −2 | −4 |
|---|---|---|---|---|---|
| cos²φ | 9/11 | 1/11 | 0 | 1/11 | 4/11 |

Bei D₆ gibt λ = 8 den Wert cos²φ = 16/15 > 1: kein reeller Winkel, der Pol verlässt
den Kreis |u| = 1/√q. Sätze `D5_cos2_gekuerzt`, `D6_cos2_ueber_eins`.

## Was nicht in Lean steht

1. **Brücke „p(A) = 0 ⇒ jeder Eigenwert ist Nullstelle von p".** Standard-Lineare-Algebra
   über ℝ. Ohne Mathlib gibt es in Lean keine reellen Zahlen, deshalb hier zitiert
   statt formalisiert. Die Richtung „kein Ramanujan-Graph" (D₆ bis D₈) braucht diese
   Brücke nicht: Dort ist der Eigenvektor explizit angegeben und geprüft.
2. **Ihara-Satz** (Ihara 1966, Hashimoto, Sunada): Für einen (q+1)-regulären Graphen
   ist der Graph Ramanujan genau dann, wenn alle nichttrivialen Pole der Ihara-Zeta
   auf |u| = 1/√q liegen. Zitiert. In Lean steht nur die Bedingung λ² < 4q.
3. **Der Schnitt für alle n.** Die untere Schranke gilt für jedes n (Beweis unten).
   Dass 2(n−2) auch der *größte* nichttriviale Eigenwert ist, ist für n = 3 bis 8
   gerechnet, nicht allgemein bewiesen. Für den Schnitt reicht die untere Schranke:
   Ab n = 6 ist schon 2(n−2) > 2√(4n−9).

## Beweis: 2(n−2) ist für jedes n ein nichttrivialer Eigenwert

Setze f(r) = ⟨r, e₁⟩. Für eine Wurzel r = ±e_a ± e_b sind die Nachbarn s mit
⟨r,s⟩ = 1 genau die 4(n−2) Wurzeln, die eine der beiden Komponenten von r mit gleichem
Vorzeichen teilen und eine dritte Koordinate j ∉ {a,b} haben. Ihre Summe ist 2(n−2)·r,
weil sich die ±e_j-Anteile aufheben. Also

    (A f)(r) = Σ_{s~r} ⟨s, e₁⟩ = ⟨2(n−2)·r, e₁⟩ = 2(n−2)·f(r).

f ist nicht null, und Σ_r f(r) = 0, weil mit r auch −r Wurzel ist. Damit ist 2(n−2)
ein nichttrivialer Eigenwert mit Vielfachheit mindestens n (f(r) = ⟨r, eᵢ⟩ für jedes i).
Ramanujan verlangt (2(n−2))² ≤ 4(4(n−2) − 1). Das gilt genau für n ≤ 5 (Satz `cut`).

## Die Uhren-Regel, allgemein (`lean-mathlib/UhrenRegel.lean`)

Für jede ungerade Primzahl p:  (∃ x, p ∣ x² + 1)  ⇔  p % 4 = 1.
Auf der Uhr mit p Positionen landet ein Quadrat genau dann einen Schritt vor null,
wenn p beim Gruppieren in Vierer den Rest 1 lässt.

Eigener Beweis mit Mathlib v4.21.0, aus zwei Bausteinen:
- ⇒ mit Fermat: Ist y² = −1 und p ≡ 3 (mod 4), dann ist y^(p−1) = (−1)^(ungerade) = −1 ≠ 1.
- ⇐ mit Wilson: (p−1)! = (−1)^m·(m!)² für p = 2m+1 (Satz `wilson_haelfte`); bei p ≡ 1 (mod 4)
  ist m gerade, also (m!)² = (p−1)! = −1. Die Wurzel aus −1 ist ((p−1)/2)!.

Gegenprobe mit dem fertigen Mathlib-Satz `ZMod.exists_sq_eq_neg_one_iff` (anderer Beweisweg).
Kein `sorry`; Axiome: propext, Classical.choice, Quot.sound.
Geprüft mit `lake env lean UhrenRegel.lean` in einem Mathlib-Checkout v4.21.0.

## x³ = x + 1 auf der Uhr

**Allgemein** (`lean-mathlib/KubikAllgemein.lean`, Mathlib v4.21.0): Für jede Primzahl p ≠ 23
hat x³ = x + 1 in ℤ/p nie genau zwei Lösungen (Satz `nie_genau_zwei`). Sind r ≠ s Lösungen,
so ist t = −r − s die dritte (`dritte_loesung`); t fällt nur mit r oder s zusammen, wenn
23 = 0 in ℤ/p, also p = 23 (`zusammenfall`). 23 ist der Betrag der Diskriminante −23.
Kein `sorry`; Axiome: propext, Classical.choice, Quot.sound.

**Kosinus-Fassung** (dieselbe Datei): zwei Pfeile der Länge 1, aₚ = Anzahl − 1 = 2 cos θ.
`hoechstens_drei` (drei verschiedene Lösungen summieren sich zu 0, `summe_null`),
`a_werte`: aₚ ∈ {−1, 0, 2}; `kosinus`: cos θ = aₚ/2 ∈ {−1/2, 0, 1} in ℚ;
`kosinus_quadrat`: cos²θ ∈ {1/4, 0, 1}; `ramanujan`: |aₚ| ≤ 2;
`zwei_pfeile`: es gibt α ∈ ℂ mit |α| = 1 und α + ᾱ = aₚ (Re α = cos θ). Alles für p ≠ 23,
kein Winkel, kein `sorry`. Die Anteile 1/3, 1/2, 1/6 für 0, 1, 3 Lösungen (Chebotarev, S₃)
sind gezählt (p < 10 000: 33,2 %, 51,1 %, 15,7 %). In Lean liegen beide Seiten,
der Grenzwertsatz dazwischen nicht:
- Gruppe (`lean-mathlib/ChebotarevS3.lean`): in S₃ haben 2, 3, 0, 1 der 6 Permutationen
  0, 1, 2, 3 Fixpunkte (`s3_null` … `s3_drei`), Summe 6 (`s3_summe`), also Mittel 1.
- Zählung (`lean/Chebotarev.lean`, Kern, ohne Axiome): für p < 2000, p ≠ 23, genau 99, 157, 0, 46
  Primzahlen mit 0, 1, 2, 3 Lösungen (`zaehlung_2000`).
- Nicht formalisiert: Chebotarev, dass die Anteile gegen 1/3, 1/2, 1/6 gehen.

**Flip** (`lean/Flip.lean`, Kern, ohne Axiome): für alle Primzahlen 3 ≤ p < 2000, p ≠ 23, gilt
genau eine Lösung ⇔ −23 ist kein Quadrat mod p (`flip_2000`). In Python geprüft bis 10 000.
Bei p = 23 ist √(−23) = 0, und genau dort fallen zwei Lösungen zusammen (`bei_23`).
Das Vorzeichen von √(−23) ist das Vorzeichen der Permutation der drei Lösungen
(gerade: 0 oder 3 Lösungen, ungerade: 1 Lösung). Der allgemeine Satz ist nicht formalisiert.

**Die Welle** (`lean/Kubik.lean`, Kern-Lean, ohne Axiome): Für jede Primzahl p < 600 ist
die Anzahl der Lösungen aₚ + 1, mit aₚ dem Koeffizienten von qᵖ in q·∏(1−qⁿ)(1−q²³ⁿ),
berechnet über Eulers Fünfeckzahlen (`welle_bis_600`, 109 Primzahlen). Dazu die Werte aus
dem Video (`video`) und die drei Lösungen 4, 13, 42 bei p = 59 (`drei_bei_59`).
Bei p = 23 (`bei_23`): x³ − x − 1 ≡ (x − 10)²(x − 3), die Lösung 10 ist doppelt.
In Python geprüft bis 10 000 (alle 1229 Primzahlen, auch p = 23).

Nicht formalisiert: dass die Welle für *jede* Primzahl stimmt. Das ist ein Satz der
Klassenkörpertheorie (Hecke, Gewicht-1-Form zur Diskriminante −23) und steht nicht in Mathlib.

## TwinClock 2310 (`lean/TwinClock.lean`, Kern-Lean)

Nach `TwinClock_2310.html` (24.05.2026). X = 2·3·5·7·11 = 2310, Faltachse 1155.
Alle Zahlen der Uhr nachgerechnet, nichts zu korrigieren.

| Satz | Inhalt | Axiome |
|---|---|---|
| `faltung` | p + (X − p) = X für jedes p ≤ X (Winkel(p) + Winkel(X−p) = 360°) | — |
| `spiegel_teilerfremd` | gcd(X − p, X) = gcd(p, X) für jedes X: der Spiegel eines Zwillingspaars ist immer ein teilerfremdes Platzpaar | propext |
| `phi_2310`, `phi_210` | φ(2310) = 480, φ(210) = 48 | keine |
| `zwillinge_2310`, `zwillinge_210` | 70 bzw. 15 Zwillingspaare unter X | keine |
| `gespiegelt_2310`, `gespiegelt_210` | 32 von 70 bzw. 12 von 15 haben ein Zwillingspaar als Spiegel | keine |
| `luecke_2310` | Lücke um die Achse: (1151,1153) bis (1229,1231), dazwischen kein Paar | keine |
| `achse_210` | bei 210 spiegeln sich (101,103) ↔ (107,109) an der Achse | keine |
| `achse_2310` | bei 2310 bricht das: Spiegel von (1151,1153) ist (1157,1159), 1157 = 13·89 | keine |
| `kein_eigenspiegel_*` | ein Paar ist nie sein eigener Spiegel: das verlangte p = X/2 − 1 (104, 1154) ist gerade | keine |

## Principia Mathematica ✱90 und ✱91 (`lean/PM9091.lean`, Kern-Lean)

Whitehead/Russell, Band 1, Abschnitt E „Inductive Relations“. ✱90 (S. 576): Vorfahrenrelation
R_*. ✱91 (S. 585): Potenzen Pot'R und Nachkommenschaft R_po. Der Unterschied ist ✱91·54:
R_* = I ∪ R_po. R_* enthält die Identität, R_po nicht.

| Satz | PM | Inhalt | Axiome |
|---|---|---|---|
| `erblich` | ✱90·01, ✱90·112 | x R_* y ⇔ y liegt in jeder R-erblichen Klasse, die x enthält | keine |
| `anc_refl`, `anc_trans` | ✱90·12, ✱90·17 | x R_* x; R_* ∘ R_* ⊆ R_* | keine |
| `po_iff` | ✱91·52 | R_po = R_* ∘ R | keine |
| `anc_iff` | ✱91·54 | R_* = I ∪ R_po | keine |
| `po_iff_pot` | ✱91·05 | R_po ist die Vereinigung aller Potenzen R, R², R³, … | keine |

Beispiel: R = Quadrieren auf der 2310-Uhr. Bahn 3 → 9 → 81 → 1941 → 2181 → 471 → 81.
`drei_in_90`: 3 R_* 3. `neun_in_91`: 3 R_po 9. `drei_nicht_in_91`: nicht 3 R_po 3, weil die Bahn
modulo 5 als 3 → 4 → 1 → 1 … läuft (`fuenf_invariante`, Axiom propext). `kreis_81`: 81 R_po 81.

Abweichung von PM: R_* ist bei PM auf das Feld C'R beschränkt. Beim Quadrieren ist jede Zahl im
Feld, darum fällt die Beschränkung hier weg.

## Die 4π-Drehung (`lean-mathlib/Drehung4Pi.lean`, Mathlib)

Ein Flugzeug mit Flügeln bei 1, i, −1: nach 2π ist der Schatten gleich, das Cockpit zeigt
zum Boden; erst nach 4π wieder zum Himmel. Cockpit = Halbwinkel, Schatten = Drehung.

| Satz | Inhalt |
|---|---|
| `schatten_flip` | 2(−c)² − 1 = 2c² − 1 in jedem Ring: der Schatten vergisst das Vorzeichen |
| `schatten_ist_cos` | 2 cos²(θ/2) − 1 = cos θ |
| `cockpit_2pi`, `cockpit_4pi` | cos π = −1 (unten), cos 2π = 1 (oben) |
| `schatten_gleich` | Schatten nach 2π und nach 4π: beide 1 |
| `fluegel_quadrat`, `wurzel_zweideutig`, `vierteldrehungen` | 1² = 1, i² = −1, (−1)² = 1; i² = (−i)²; i⁴ = 1 |
| `cockpit_sq`, `flip_2pi` | (e^{iθ/2})² = e^{iθ}; nach 2π: Schatten 1, Cockpit −1 |
| `dreh_flip` | Quaternionen: q und −q drehen jeden Vektor gleich |
| `q_2pi`, `q_4pi` | q(θ) = cos(θ/2) + sin(θ/2)·k: q(2π) = −1, q(4π) = 1 |
| `flugzeug_2pi`, `flugzeug_4pi` | beide drehen jeden Vektor auf sich selbst |
| `zwei_pi_ungleich_vier_pi` | und doch q(2π) ≠ q(4π) |

Kein `sorry`; Axiome propext, Classical.choice, Quot.sound.

## Grand Antiprism (`lean/GrandAntiprism.lean`, Kern, ohne Axiome)

Exakt in ℚ(√5): jede Koordinate ist (a + b√5)/4. Der 600-Zell hat 120 Ecken der Länge 1 und
720 Kanten (`ecken_120`, `einheit`, `kanten_720`). g = φ/2 + ½i + 1/(2φ)j ist eine Ecke mit
g⁵ = −1 und g¹⁰ = 1 (`g_hoch_5`, `g_hoch_10`). Die Bahnen von 1 und k unter g sind zwei
senkrechte Zehnecke (`zehnecke`, `senkrecht`). Ohne sie bleibt das Grand Antiprism: 100 Ecken,
500 Kanten, jede Ecke vom Grad 10 und an genau zwei entfernten Ecken (`ecken_100`, `kanten_500`,
`grad_10`, `an_zwei`); Bilanz 720 = 500 + 200 + 20 (`bilanz`). Nach Vorthmanns vZome-Eintrag
vom 24.02.2006; Konstruktion eigen, keine vZome-Dateien übernommen.

## Rekonstruktionsvermutung 01–04 (`rekonstruktionsvermutung/`)

Robertos Skill-Reihe vom 09.–11.10.2026: eine Dimension anschauen, um die nächste abzuleiten,
dann den Schatten auf real, i, j werfen. 04 ist der Einstieg (Landkarte, alle Zahlen, Regeln),
01 die Methode, 02 die Vereinigung (Lampe = Beobachter, ω₃ = Abstand), 03 die 133, Karte =
Schatten mit Lampe auf der Ecke, Hausdorff, .off-Dateien. Alle Skripte laufen mit Python 3
(Standardbibliothek; `treppe_aus_nullstellen.py` braucht mpmath). `landkarte.py` prüft Robertos
lokale Fundorte (NAS, iCloud) und meldet sie anderswo als FEHLT. Die Gosset-VEF-Dateien von
Scott Vorthmann liegen nicht bei (fremde Lizenz), siehe `assets/gosset/QUELLE.txt`.
Teil 05 ist nicht auffindbar.

## Weitere Dateien

- `bilder/` — ebenfalls von Roberto Adrian: Tafel „Lorentz Transformation“, Karikatur „This ladder is too
  dangerous to share“ (Anthropic zieht die Leiter des geteilten Wissens hoch) und zwei Chat-Ausschnitte
  (`chat_spione.jpg`, `chat_filter_opus_5_6.jpg`: der Kryptoanalyse-Filter markiert eine Frage nach Zenodo).
- `bilder/` — fünf Übersichtstafeln der Adrian-Struktur von Roberto Adrian: „Du schaust auf die Projektion“,
  „Der nächste Schritt“, „Erinnerungsbild“, „Der 133-Zell (D₅)“, „Von der Zahl als Drehung zur Projektion“.
  Rastergrafiken, so wie geliefert. Die Zahlen auf den Tafeln sind dort nicht alle geprüft; geprüft ist,
  was in `lean/` und im Paper steht (z. B. D₅: 40/240/400, 6 < 2√11). Hinweis aus Skill 03: „133“ ist die
  Bowers-Listennummer des kantellierten 5-Zells (srip); die Lesart „133-Zell = D₅“ ist dort nicht bestätigt.

- `interaktiv/Dn_Viewer.html` — die Dₙ-Familie D₃–D₈ im Browser: Drehung in n Dimensionen, drei
  Lampen R, I, J mit 4D→3D-Schatten, Spektrum per Jacobi-Verfahren. Im Headless-Browser geprüft:
  Ecken, Kanten, Dreiecke, Spektrum und Ramanujan-Urteil stimmen für alle sechs n mit
  `lean/RamanujanD5.lean` und `python/spektrum_dn.py` überein; keine Skriptfehler.
- `interaktiv/TwinClock_2310.html` — die Zwillingsuhr P₅ = 2310 (React aus unpkg, im Browser öffnen).
  Geprüft in `lean/TwinClock.lean`.
- `daten/PM_Operatoren_STATUS_2026-09-10.tsv` — Principia Mathematica Band 1, Operatoren mit
  Nummer, Seite, Formel (LaTeX) und Status; ✱90/✱91 in `lean/PM9091.lean`. Die Bilder (`bild_svg`)
  liegen nicht bei.

## Python (`python/`)

| Skript | Inhalt |
|---|---|
| `spektrum_dn.py` | Spektren D₃ bis D₈, Ramanujan-Test, volles Spektrum D₅ |
| `ihara_pole.py` | Pole der Ihara-Zeta für D₅ und D₆, Re(s) |
| `bsd_numerik.py` | schwache BSD numerisch: 11a1 (Rang 0), 37a1 (Rang 1), 389a1 (Rang 2) |

Abhängigkeiten: `numpy`, `mpmath`. Die BSD-Rechnung ist Numerik, kein Beweis.
Ergebnis: L(11a1,1) = 0,2538418608559, L′(37a1,1) = 0,3059997738341, L(389a1,1) = 0,
in Übereinstimmung mit der Literatur.

## Lizenz

Siehe `LICENSE`.
