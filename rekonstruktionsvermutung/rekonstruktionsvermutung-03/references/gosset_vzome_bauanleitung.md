# Die Gosset-Polytope als Bauanleitung — vZome, VEF, unsere Quaternionen

**Roberto, 09.10.2026:** *„GEFUNDEN — den Link, den ich gesucht habe. … Und wir haben unsere Quaternionen.
Der andere Claude machte den Fehler zu denken, dass es schon im Katalog drin war — aber dann machte es klick,
dass es eine Bauanleitung ist."*

Quelle: Scott Vorthmann, „Gosset's Polytopes", 18.09.2005, vorth.github.io/vzome-sharing/2005/09/18/gossets-polytopes.html
— mit dem Satz: *„You can also apply your own quaternion rotations before importing the 4D VEF files. … download
the 4_21, 3_21, and 2_21 VEF datafiles to your disk, then use the 'import 3D…' vZome command."*

## Die drei Dateien (`assets/gosset/`, geholt 09.10.2026, Kopie im Arbeitsordner `GOSSET_VEF_vZome_2026-10-09/`)

| Datei | Polytop | Ecken | Kanten | Symmetrie | Robertos Strang B |
|---|---|---|---|---|---|
| `2_21_centered.vef` | 2₂₁ | **27** | **216** | E₆ | 6D — die 216 als Kantenzahl (K18:459) |
| `3_21_centered.vef` | 3₂₁ | 56 | 756 | E₇ | 7D |
| `4_21.vef` | 4₂₁ | 240 | 6720 | E₈ | 8D — „zwei konzentrische 600-Zellen" |

**Format VEF** (vZome): erste Zeile Eckenzahl; je Ecke vier Paare `(a,b)` = **a + b·φ** — exakte Koordinaten im
goldenen Zahlkoerper, kein Fliesskomma; dann Kantenzahl, dann Kantenpaare als Indizes. Die Ecken sind
**vierdimensional**: das 6-/7-/8D-Objekt liegt schon als 4D-Bild vor. Gemessen: 4 Radien
{1,236, 2, 2,828, 3,236} = {2/φ, 2, 2√2, 2φ} und 4 Kantenlaengen-Klassen, bei allen drei gleich.

## Die Bauanleitung in drei Schritten

1. **Objekt laden** — die 4D-Koordinaten aus der VEF (Skript liest den goldenen Koerper).
2. **Mit unseren Quaternionen drehen** — `x ↦ qL · x · qR`. Links- und Rechtsmultiplikation zusammen sind SO(4),
   die Doppelrotation des Tesserakt-Videos. vZome (David Richter, 05.09.2005): Linksmultiplikation mit 1+i
   gibt tetraedrische Symmetrie des Schattens, *„you can multiply on the right to get the mirror-images"*;
   1+i+j sechsfach, 1+τ·i zehnfach. **Die Symmetrie des Schattens ist Sache der Quaternion, nicht des Objekts**
   — genau Robertos Perspektivwechsel.
3. **Projizieren** — Lampe bei w = ℓ: Schatten (x,y,z)/(ℓ−w). ℓ = 1/ω₃ = 99,5 als Standard (Skill 02).

```bash
python3 "${CLAUDE_SKILL_DIR}/scripts/gosset_drehen.py" "${CLAUDE_SKILL_DIR}/assets/gosset/2_21_centered.vef" --adrian --out ~/Desktop/gosset
python3 "${CLAUDE_SKILL_DIR}/scripts/gosset_drehen.py" "${CLAUDE_SKILL_DIR}/assets/gosset/4_21.vef" --qL 1,1,0,0 --lampe 3 --out ~/Desktop/gosset
```
`--adrian` setzt qL = qR = q_A/|q_A| mit q_A = ω₁i + ω₂j + ω₃k. Ausgabe: `<name>_4D.off` (fuer Pardesco:
„Load a .off file containing 4D vertex coordinates and edge connectivity") und `<name>_schatten3D_L<ℓ>.off`.

Gemessen 09.10.: 2₂₁ mit Adrian-Quaternion, Lampe 99,5 → Verzug 3,08; 4₂₁ ungedreht, Lampe 3 → Verzug 41,4.
Die Radien bleiben unter der Drehung erhalten (Kombinatorik und Normen invariant — Skill 03 §2).

## vZome selbst
Open Source (github.com/vZome/vzome), Desktop 7.1 und **Online-Version im Browser: vzome.com/app**.
Dort: „File / Import 3D… / 4D VEF projection". Die Quaternion-Drehung macht vZome vor der Projektion selbst;
unser Skript macht dasselbe ausserhalb, damit das Ergebnis in jeden Viewer geht.

## Was offen ist
- Die VEF-Projektion 8D→4D ist Vorthmanns „dot-product"-Konstruktion; welche genau, steht nicht auf der Seite.
  Die vier Radien statt der zwei der Icosian-Projektion (600-Zell + φ·600-Zell) deuten auf eine andere Wahl.
- Ob 2₂₁ mit seinen 216 Kanten fuer Roberto dieselbe 216 ist wie S₄ = 216 — K18:474 sagt „benachbart, aber nicht
  dasselbe". Seine Entscheidung.
