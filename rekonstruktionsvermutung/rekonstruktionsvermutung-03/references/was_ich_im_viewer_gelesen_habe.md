# Im Pardesco-Viewer gelesen — 09.10.2026, eigener Browser

Frage Robertos: „Wenn du den Viewer siehst, kannst du das lesen?" — Ja. Gelesen mit dem eingebauten Browser:

**Startseite** (4d.pardesco.com): „418 Unique Geometries — deduplicated from 2,700+ uniform and scaliform forms";
„Stereographic & perspective projection"; „True 4D rotation … XY, XZ, XW, YZ, YW, ZW"; Export (OBJ, Screenshots,
Video) kostet 9 $ einmalig, der Viewer selbst ist frei (MIT).

**Viewer** (`/viewer.html?id=2-tes`): links SYSTEM mit FPS · EDGES 32 · VERTICES 16 · „2-Tes · Cat1 — V 16 · E 32 ·
F 24 · C 8 · About this shape"; rechts SELECT POLYTOPE mit Suche, Kategorien Cat1…Cat30, CatP3, CatS1…, Compounds,
Kantenfilter, Liste aller 418 (Bowers-Nummern: 1-Pen (10), 2-Tes (32), 3-Hex (24), 4-Ico (96), 5-Hi (1200),
6-Ex (720), 7-Fix (720) … 133-Srip (90) … 36gap (18000)); unten ROTATION MATRIX (4×4, live), MATRIX-4 / MATRIX-5
(5D experimentell), 3D ROTATE, 4D ROTATE, VERTICES, RESET VIEW.

**Reiter ROTATE:** Auto Planes XY XZ XW YZ YW ZW, AUTO/MANUAL.
**Reiter VIEW:** PROJECTION **STEREO | PERSP** · RENDER Mesh View · MATERIAL Iridescent/Basic · EFFECTS Bloom,
Film Grain. **Kein Abstandsregler** — „distance" kommt auf der Seite nicht vor. Die Lampe steht fest.
**Reiter EXPORT:** kostenpflichtig.

**24-Zell** (`?id=4-ico`): „4-Ico · Cat1 — V 24 · E 96 · F 96 · C 24" — deckt sich mit Robertos 4D-Zeile (24, 96, 96).

**Fazit fuer Robertos Zweck:** zum Anschauen und Drehen der Standardobjekte sehr gut; eigene 4D-Objekte per `.off`
(siehe `assets/` und `scripts/off_export.py`); den Lampenabstand (ω₃) kann man dort nicht einstellen — dafuer
joyhughes/polychora (Augenpunkt + Schnitte) oder ein eigenes Skript (`karte_ist_schatten.py`).
