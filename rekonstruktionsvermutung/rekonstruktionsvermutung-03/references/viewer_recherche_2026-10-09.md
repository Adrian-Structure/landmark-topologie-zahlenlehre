# Recherche: 4D-/nD-Polytop-Viewer — gemessen an Robertos vier Fragen

Stand 09.10.2026 (Fable 5.1, Websuche + README-Lektüre; nichts installiert, nichts getestet).
Die vier Fragen: **(1)** eigene Koordinaten laden (D₅-Wurzeln, 2₂₁, 4₂₁)? **(2)** Lampen-/Augenabstand
einstellbar (= ω₃)? **(3)** über 4D hinaus? **(4)** Doppelrotation / alle 6 Ebenen?

| Viewer | Art · Lizenz | Standardobjekte | (1) eigene Koord. | (2) Lampe | (3) >4D | (4) Rotation | Mac? |
|---|---|---|---|---|---|---|---|
| **Pardesco 4D Polytope Viewer** — github.com/Pardesco/4d-polytope-viewer, live 4d.pardesco.com | Web (Three.js), MIT | 1 700+ (alle 6 regulären, alle uniformen Polychora, Prismen) | **ja, `.off` mit 4D-Koordinaten + Kanten** | stereografisch von S³; „adjustable projection parameters", kein dokumentierter Augen-w-Parameter | **experimentell 5D**: 4D-Ecken nach [x,y,z,w,0], Drehung in einer V-Ebene, 5D→4D→3D | alle 6 Ebenen, Presets Clifford/Hopf/**isoklinisch** | ja (Browser) |
| **joyhughes/polychora** — joyhughes.github.io/polychora | Web (WebGL2), Lizenz n/a | 16 reguläre (6 konvexe + 10 Schläfli–Hess), Clifford-Torus, Hopf-Faserung, Permutoeder | nein | **perspektivisch / orthografisch / stereografisch mit einstellbarem 4D-Augenpunkt** — die Lampe! — und **Hyperebenen-Schnitte bei beliebigem w** — die Karten! | nein | alle 6, Presets einfach/doppelt/isoklinisch, Shift+Drag | ja |
| **satshi/polytope** — satshi.github.io/app | Web (TypeScript/Three.js), 0BSD | „die meisten konvexen uniformen 4D-Polytope", nach Coxeter-Diagramm | JSON-Format (format.md), Import nicht dokumentiert | n/a | nein | „3D move" / „4D move", Auto-Rotation | ja |
| **Jenn3d** — fritzo/jenn3d, Web-Port shawnzhong.com/jenn3d | Desktop C++/OpenGL + Web-Port, GPL | alle Quotienten endlicher Coxeter-Gruppen auf 4 Erzeugern (Todd-Coxeter): 120-Zell, 600-Zell, 24-Zell … | nein (Gruppe statt Koordinaten) | stereografisch S³→ℝ³, Fly-through | nein | 6-Achsen-Steuerung, Animation | Desktop alt; Web-Port ja |
| **Polytopia** — syntopia.github.io/Polytopia | Web (WebGL) | uniforme 4D-Polytope aus Coxeter-Gruppen | nein | stereografisch | nein | ja | ja |
| **mwalczyk/polychora** | C++17/OpenGL DSA, CC BY 4.0 | 8/16/24/120/600-Zell + 5 uniforme | nein (hardcodiert, JSON geplant) | **perspektivisch + orthografisch**; **Schnitte per Compute-Shader** | nein | 6 Slider | **nein** (Windows/NVIDIA) |
| **Stella4D** (Robert Webb) | kommerziell, 67 $ / Pro 120 $, Windows | **alle 1 849 bekannten uniformen Polychora**, 16 reguläre, Duoprismen | nein | perspektivisch; **3D-Querschnitte animiert** | nein | 4D-Rotation | nein (Windows; evtl. Wine) |
| **pywonderland** (neozhaoliang) | Python + POV-Ray/Shader, Skripte | Coxeter-Diagramm → Todd-Coxeter → Polytop; **E₈ in die Coxeter-Ebene** (4₂₁) | ja — über das Diagramm, beliebige Dimension | Projektion auf 3-/4-Sphäre bzw. 3D; Parameter im Skript | **ja, nD** | im Skript | ja, aber POV-Ray fehlt (`brew install povray`) |
| **SageMath** `polytopes.*` + `Polyhedron(vertices=…)` | Mathematiksystem, GPL | `twenty_four_cell()`, `six_hundred_cell()`, `Gosset_3_21()`, Kreuzpolytope … | **ja, beliebige Dimension**, f-Vektor exakt | `.projection()`, Schlegel, stereografisch | **ja, nD** | per Matrix | nicht installiert (gross) |

## Einordnung für Robertos Zweck

- **Schnell anschauen (24-Zell, 600-Zell, alle uniformen, 6 Ebenen, isoklinisch):** Pardesco — und er nimmt
  `.off` mit eigenen 4D-Koordinaten, also die 24 D₄-Wurzeln oder jeden 4D-Schnitt von D₅ direkt.
- **Die Lampe wirklich bewegen und Karten ziehen:** joyhughes/polychora ist der einzige Web-Viewer mit
  einstellbarem 4D-Augenpunkt **und** Hyperebenen-Schnitten bei beliebigem w — genau Lampe (ω₃) und
  Kartenstapel. Nachteil: nur die 16 regulären, keine eigenen Koordinaten.
- **Über 4D hinaus mit eigenen Objekten (D₅ 40, 2₂₁ 27, 4₂₁ 240):** keiner der Web-Viewer. Dafür
  pywonderland (Coxeter-Diagramm, E₈-Projektion) oder SageMath (`Polyhedron(vertices=D5_wurzeln)`,
  f-Vektor (40, 240, 400, 240, 42) exakt) — oder ein eigenes kleines Skript: numpy ist da (`/usr/bin/python3`
  hat auch scipy), Projektion nD→3D→2D mit einer Lampe **pro Stufe** ist zwanzig Zeilen.

## Was keiner bietet

Einen Regler „Lampenabstand = ω₃" über mehrere Dimensionsstufen hintereinander (5D→4D→3D→2D, je eine
Lampe). Das ist Robertos Bild (Skill rekonstruktionsvermutung-02, Teil A von `lampe_und_schlupf.py`) und
wäre ein eigener kleiner Viewer: eingebaute Objekte Tesserakt, 24-Zell, D₅-Wurzelpolytop, 2₂₁, 3₂₁; pro
Stufe ein ℓ_w; Doppelrotation in 4D; rein lokal, Canvas, kein CDN.

## Quellen
github.com/Pardesco/4d-polytope-viewer · 4d.pardesco.com/learn/projections · github.com/joyhughes/polychora ·
github.com/satshi/polytope · github.com/mwalczyk/polychora · github.com/fritzo/jenn3d · shawnzhong.com/jenn3d ·
syntopia.github.io/Polytopia/polytopes.html · software3d.com (Stella4D) · github.com/neozhaoliang/pywonderland ·
doc.sagemath.org (polyhedron/library)
