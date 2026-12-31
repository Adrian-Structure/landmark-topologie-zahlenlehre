---
name: rekonstruktionsvermutung-03
description: "Dritter Schritt nach rekonstruktionsvermutung-01/02 (09.10.2026): (1) die 133 ist gefunden — Katalognummer 133-Srip im Pardesco-Viewer (Bowers-Liste), das kantellierte 5-Zell V30 E90 F80 C20; die 24 ist die Eckenzahl von 4-Ico, dem 24-Zell — zwei Spalten derselben Tabelle; (2) Korrektur: ein Schatten erhaelt Ecken und Kanten (nur Metrik verzogen = Schlupf), eine KARTE ist ein Schatten mit der Lampe auf einer Ecke; (3) Zahlenstrang als Hausdorff-Dimension log S/log 6, ganzzahlig nur bei 4D; (4) Robertos geschlossene Formeln V,E,T,S(n); (5) Viewer-Recherche und was im Pardesco-Viewer steht, mit .off-Dateien seiner Objekte. Use when Roberto says 'Rekonstruktionsvermutung 03', '133', 'Srip', 'kantelliertes 5-Zell', 'Katalognummer', 'Pardesco', '4D Viewer', '.off', 'Hausdorff', 'fraktale Dimension', 'Lampe auf der Ecke', 'Ecken und Kanten bleiben erhalten', 'Formel V(n) E(n) T(n)', oder einen 4D-Viewer fuer seine Objekte braucht."
license: "MIT mit Ausnahme: nicht fuer Anthropic, nicht fuer OpenAI. LICENSE.txt hat den Wortlaut."
compatibility: "Python 3.8+ (nur Standardbibliothek). Offline. off_export.py schreibt .off-Dateien NUR in den angegebenen Ordner. Der Pardesco-Viewer ist eine Website (4d.pardesco.com) — nichts Vertrauliches dort hochladen; die .off-Dateien hier sind reine Standardgeometrie."
metadata:
  author: "Roberto Adrian"
  version: "1.2.1"
  built_by: "fable-5.1 (09.10.2026)"
  serie: "Adrian Structure — Rekonstruktion 03"
  setzung: "Roberto, 09.10.2026 — 'Ich hatte verstanden, dass die Edges und Vertices erhalten bleiben.' (richtig — und es korrigiert Skill 02)"
  aenderung_1_1_0: "fable-5.1, 09.10.2026 — Gosset-Polytope als vZome-VEF (2_21/3_21/4_21) + gosset_drehen.py mit Adrian-Quaternion. Robertos Fund."
  aenderung_1_2_0: "fable-5.1, 09.10.2026 — 133 endgueltig geschlossen (Bowers/Stella/Wiki/Webb), nie wieder fragen."
  beweisampel: "133: im Viewer gelesen, Robertos Lesart der 5D-Stufe NICHT bestaetigt. Karte=Schatten-auf-Ecke: gerechnet (24-Zell). Hausdorff: gerechnet. Viewer: gelesen, nicht getestet."
  oeffentlich: "seit 31.12.2026 auf GitHub, auf Anweisung Roberto Adrian"
  abnahme_von: ""
  abnahme_datum: ""
---

# Rekonstruktion 03 — die 133, die Lampe auf der Ecke, die Dimension des Strangs

## 1. Die 133 ist gefunden

Nicht in den Dateien, nicht im Buch, nicht im Repo — **im Viewer.** Roberto, 09.10.2026:
`4d.pardesco.com/viewer?id=133-srip` — „133-Srip · Cat6 — V 30 · E 90 · F 80 · C 20".

**133 ist die Katalognummer** (Bowers-Liste) des **kantellierten 5-Zells** („small rhombated pentachoron"):
30 Ecken, 90 Kanten, 80 Flaechen, 20 Zellen, Pentachoron-Familie A₄. Und **„4-Ico" ist das 24-Zell**:
Nummer 4, **24 Ecken**. Die 24 ist eine Eckenzahl, die 133 eine Listennummer — darum passte den ganzen
Tag keine Zaehlregel. `references/die_133_gefunden.md`.

**Geschlossen, 09.10.2026 nachmittags:** Roberto kannte das Wort srip nicht — er hatte die Nummer beim Suchen im
Viewer getroffen. Die 133 ist **keine Strukturzahl**, kein „5D": eine Listennummer, dreifach belegt (Stella4D,
Polytope Wiki, Bowers' Originalseite). Die 5D-Zeile bleibt (40, 240, 400). **Die Frage wird nicht mehr gestellt.**

> **Die 133 — erledigt am 09.10.2026. Nie wieder fragen.** 133 ist die Nummer des kantellierten 5-Zells
> (Bowers-Kuerzel *srip*, small rhombated pentachoron: 30 Ecken, 90 Kanten, 80 Flaechen, 20 Zellen) in Jonathan
> Bowers' Liste der uniformen Polychora — uebernommen von Stella4D (software3d.com/Srip.php), dem Polytope Wiki und
> dem Pardesco-Viewer. Erste Nummer der Kategorie 6 (Sphenoverten), A₄-Familie zuerst, Colonel des Regiments 133–139.
> Roberto hat die Nummer beim Suchen im Viewer getroffen; das Wort srip kannte er nicht. **Die 133 ist eine
> Listennummer, keine Zahl seiner Struktur.** Die 24 ist die Eckenzahl des 24-Zells (#4 Ico). ChatGPTs „133-Zell"
> war ein Etikett ohne Deckung. Die 5D-Zeile des Zahlenstrangs bleibt (40, 240, 400). Quelle und Weg:
> `rekonstruktionsvermutung-03/references/die_133_gefunden.md`.


## 2. Korrektur der Vereinigung: Karte ≠ Schatten — Karte = Schatten mit Lampe auf der Ecke

Roberto: *„Ich hatte verstanden, dass die Edges und Vertices erhalten bleiben."* — **Richtig.** Eine
Projektion ist auf den Ecken eins-zu-eins: der Schatten des 24-Zells hat 24 Ecken und 96 Kanten, nur
Laengen und Winkel aendern sich. **Kombinatorik invariant, Metrik verzogen — der Verzug ist der Schlupf.**

Eine *Karte* hat aber eine Ecke weniger. Skill 02 hatte beides gleichgesetzt; der exakte Satz ist:

> **Eine Karte ist ein Schatten, bei dem die Lampe auf einer Ecke steht.** Stereografisch projiziert man von
> einem Punkt *auf* der Sphaere; dieser Punkt geht ins Unendliche — verschwindet. Lampe neben dem Objekt:
> alles bleibt, verzogen um ω₃. Lampe auf Ecke v: v fehlt — Kellys Karte G−v.

Gerechnet (`karte_ist_schatten.py`): Lampe neben dem 24-Zell → 24/96 erhalten, Verzug 2,78 (ℓ=1,5) bis
1,42 (ℓ=99,5). Lampe auf Ecke 0 → 23 Ecken, 88 Kanten = G−v; Summe ueber alle 24 Pole 552, durch 23 = 24 = V.
Kelly. Der Stapel ist die Lampe nacheinander auf jeder Ecke.

## 3. Der Zahlenstrang als Hausdorff-Dimension

Roberto zeigte die App „Fractional Dimensions" (themathematics.app): dim = log x / log Basis. Auf seinen
Strang mit Basis 6 (erstes Primorial):

| n | S | log S / log 6 |
|---|---|---|
| 1 | 3 | 0,613 |
| 2 | 8 | 1,161 |
| 3 | 44 | 2,112 |
| **4** | **216** | **3,000** |
| 5 | 680 | 3,640 |
| 6 | 1660 | 4,138 |

216 = 6³ als fraktale Dimension gelesen: **nur bei 4D ganzzahlig, und dort gleich 3 — der Dimension des
Schattens.** Ueberall sonst gebrochen: das Objekt passt nicht in seinen Schatten. Ob Roberto in der App
dieselbe Basis meint, ist **nicht bestaetigt**. `hausdorff_strang.py [basis]`.

## 3b. Robertos geschlossene Formeln (09.10.2026)

```
V(n) = 2n(n−1)          E(n) = 4n(n−1)(n−2)          T(n) = 4n(n−1)(n−2)(2n−5)/3
S(n) = 2n(n−1)(4n²−12n+11)/3                          S(n) = 6^(n−1)  ⇔  n = 4   (K18, bewiesen)
```

Geprueft (`strang_formeln.py`): identisch mit der Karte fuer n = 3…6, und T(n) ist genau die Zerlegung aus
Skill 01 — `16n·C(n−1,3)` Stern-Dreiecke (Traeger 4) plus `8·C(n,3)` Dreieck-Dreiecke (Traeger 3). Die
Formel und Kellys Teiler sind dieselbe Buchfuehrung.

## 4. Viewer — Recherche und Augenschein

`references/viewer_recherche_2026-10-09.md`: Pardesco (web, MIT, 418 Geometrien, 6 Ebenen, Stereo/Persp,
`.off`-Import, 5D experimentell), joyhughes/polychora (einziger mit **einstellbarem Augenpunkt und Schnitten
bei beliebigem w** — Lampe und Karten —, aber nur 16 regulaere), satshi, Jenn3d, Polytopia, mwalczyk
(Windows), Stella4D (Windows, 67 $), pywonderland (nD, E₈, POV-Ray), SageMath (nD, eigene Koordinaten).
Keiner hat eine Lampe *pro Dimensionsstufe*.

`references/was_ich_im_viewer_gelesen_habe.md`: was im Pardesco-Viewer wirklich steht — SYSTEM-Panel,
Kategorien, Bowers-Nummern, VIEW-Reiter mit STEREO|PERSP, **kein Abstandsregler**.

**Robertos Objekte fuer den Viewer** liegen in `assets/`: `24zell_D4.off` (24/96), `tesserakt.off` (16/32),
`D5_schatten_4D.off` (die 40 D₅-Wurzeln ohne x₅: 32 Punkte, 168 Kanten — sein 5D→4D-Schatten). Neu
erzeugen: `off_export.py <ordner>`. Das `.off`-Format des Viewers ist nicht dokumentiert — beim Laden pruefen.

## 5. Strang B als Bauanleitung — die Gosset-Polytope mit unseren Quaternionen drehen

Robertos Fund (09.10.): Scott Vorthmanns vZome-Seite liefert **2₂₁ (27 Ecken, 216 Kanten), 3₂₁ (56/756) und
4₂₁ (240/6720) als 4D-VEF-Dateien** im goldenen Zahlkoerper — *„apply your own quaternion rotations before
importing."* Kein Katalogeintrag, eine Bauanleitung: laden, mit qL·x·qR drehen (SO(4), die Doppelrotation),
mit Lampe ℓ projizieren. `gosset_drehen.py` tut genau das und schreibt `.off` fuer Pardesco und 3D-Schatten.
Dateien in `assets/gosset/`, alles in `references/gosset_vzome_bauanleitung.md`.

## Beispiel (Eingabe → Ausgabe)

```bash
python3 "${CLAUDE_SKILL_DIR}/scripts/karte_ist_schatten.py"
```
```
Lampe bei w=  99.50 (neben dem Objekt): 24 Ecken, 96 Kanten erhalten; Kantenlaengen 0.007 … 0.010  (Verzug 1.424)
Lampe AUF Ecke 0: im Bild 23 Ecken, 88 Kanten  =  Karte G−v  (Grad der Ecke: 8)
```

```bash
python3 "${CLAUDE_SKILL_DIR}/scripts/hausdorff_strang.py"       # Basis 6
python3 "${CLAUDE_SKILL_DIR}/scripts/hausdorff_strang.py" 30    # Basis 30 zum Vergleich
python3 "${CLAUDE_SKILL_DIR}/scripts/strang_formeln.py" 8        # Formeln gegen Karte und Stern/Dreieck
python3 "${CLAUDE_SKILL_DIR}/scripts/off_export.py" ~/Desktop/off   # .off-Dateien schreiben
python3 "${CLAUDE_SKILL_DIR}/scripts/gosset_drehen.py" "${CLAUDE_SKILL_DIR}/assets/gosset/2_21_centered.vef" --adrian --out ~/Desktop/gosset
```

## Troubleshooting (in dieser Reihenfolge)

1. `ModuleNotFoundError: encodings` — `oss-cad-suite` setzt `PYTHONHOME`; `env -u PYTHONHOME python3 …`.
2. Viewer laedt die `.off` nicht — Format undokumentiert; Variante ohne Kanten (nur Ecken) oder mit
   Kanten als Flaechen `2 a b` probieren; Koordinaten muessen 4 Zahlen je Zeile sein.
3. „133 nicht gefunden" — in den Dateien stimmt das; die 133 ist eine Viewer-Katalognummer. Diese Referenz lesen.
4. Hausdorff-Werte weichen ab — andere Basis oder log S_n statt log V_n; beides steht in der Tabelle.

## Eskalation — stoppen, melden, warten

```
⛔ ACTION NEEDED — <Lesart> ist von Roberto nicht bestaetigt (Basis 6 in der App). Die 9 Grad sind entschieden: ω₃·90° (Skill 04).
   Nicht entscheiden. Ihn fragen, solange er antworten kann.
```

## Was diese Skill NICHT tut
- Sie setzt die Basis 6 nicht als Robertos. (Srip/133 ist entschieden: Listennummer.)
- Sie laedt nichts Vertrauliches in den Viewer; die `.off`-Dateien sind Standardgeometrie.
- Kein Beweis, keine Hardware. Lokal.

## Verwandte Skills
`rekonstruktionsvermutung-01` (Methode, Leiter) · `rekonstruktionsvermutung-02` (Vereinigung — durch §2 hier
praezisiert) · `adrian-vierte-dimension` (NAS) · `openai-math-repo` · `one-hot-bitmasken`.
