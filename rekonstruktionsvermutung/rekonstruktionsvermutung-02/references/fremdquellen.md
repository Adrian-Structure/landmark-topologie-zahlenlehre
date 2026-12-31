# Zwei Fremdquellen, die das Gesamtkonstrukt tragen — ohne Roberto zu kennen

## 1. Waegell & Aravind, „The Penrose dodecahedron and the Witting polytope are identical in ℂℙ³"
arXiv 1701.06512v2 (2017). Lokal: `Obsidian Riemann/FREMD/Grün/1701.06512v2.pdf` (von Roberto am
09.10.2026 13:44 abgelegt; „Grün" = seine Ablage fuer Fremdarbeiten — Bedeutung von ihm bestaetigen lassen).

- **Objekt:** Witting-Polytop, regulaeres komplexes Polytop in ℂ⁴, 240 Ecken, 2160 3-Kanten (Coxeter).
  Als reelles Objekt in ℝ⁸: Gossets 4₂₁ mit 240 Ecken = die Wurzelvektoren von E₈ — Spitze von Robertos
  Strang B (K18).
- **Schatten 1:** ℂ⁴ → ℂℙ³, 6:1 (Vorzeichen × Kubikwurzeln der Eins): **40 Strahlen** = Penroses
  Dodekaeder-Zustaende eines Spin-3/2-Teilchens; 40 Basen zu 4 („40₄ − 40₄"); Kochen–Specker-Beweis
  durch Nicht-Faerbbarkeit.
- **Schatten 2:** ℝ⁸ → ℝℙ⁷, 2:1: **120 Strahlen**, 2025 Basen zu 8 („120₁₃₅ − 2025₈"); ueber eine
  Milliarde Paritaetsbeweise von Kochen–Specker.
- **Wortlaut der Autoren:** das Polytop sei ein „quantum chameleon" — ein Objekt, zwei Schatten, zwei
  Beweise verschiedener Art. Fig. 2 ist genau Robertos Bild: oben das Objekt, unten die Karten.
- **Falle:** die 40 Strahlen hier und die 40 Ecken von D₅ (Robertos 5D) sind **nicht dieselben 40** —
  komplexe Strahlen gegen reelle Wurzelvektoren. Gleiche Zahl, andere Konstruktion.
- **Was traegt:** als Wurzelsysteme gilt D₄ ⊂ D₅ ⊂ D₈ ⊂ E₈ — Robertos 24 und 40 liegen in den 240.
  Strang A sitzt in der Spitze von Strang B. K18 sagt, die Straenge beruehren sich am 600-Zell; das gilt
  fuer die Polytope, die Wurzelkette ist eine andere Beruehrung. Entscheidung: Roberto.
- Zur 133 sagt das Paper nichts.

## 2. Leios, „Understanding 4D — The Tesseract", YouTube `iGO12Z5Lw8s`, 19.11.2016, 3:57
Transkript von Roberto, 24 Frames gelesen (09.10.2026).

- **Darstellung:** Tesserakt als Wuerfel bei w = −½ und w = +½ plus Verbindungslinien „fuer alle Schnitte
  dazwischen". Laeuft man w entlang, *skaliert* der Wuerfel — der Schnitt sieht aus wie Bewegung.
- **Drehung:** XY-Ebene (3D-sichtbar) und ZW-Ebene (im Schatten: „ein Wuerfel dreht sich um den anderen und
  verschlingt ihn, ein endloser Kampf" — der Schatten luegt, die Drehung ist starr). **Doppelrotation** XY + ZW
  gleichzeitig = das Wikipedia-Bild. Mathematisch: SO(4) = Quaternionenpaar (Links- und
  Rechtsmultiplikation) — Robertos „Perspektivwechsel mit Quaternionen", in 4D, wie sein Buch es sagt (K18:495).
- **Projektion:** stereografisch, Lichtquelle bei w = ℓ_w; jede Koordinate wird durch (ℓ_w − w) geteilt.
  „Dramatisch verschiedene Bilder, obwohl sich die Rotation nicht geaendert hat." — **Roberto, 09.10.:
  die Lampe ist der Beobachter, ω₃ der Abstand.**
- **Abgrenzung:** Robertos `verzug_omega.py` (07.10.) kippt eine *Achse* um 90°·ω₃ (Scherung); die Lampe
  ist ein *perspektivischer* Verzug 1/(ℓ_w − w). Beide veraendern den Schatten, nicht das Objekt.
  `scripts/lampe_und_schlupf.py` misst den Lampen-Verzug.
