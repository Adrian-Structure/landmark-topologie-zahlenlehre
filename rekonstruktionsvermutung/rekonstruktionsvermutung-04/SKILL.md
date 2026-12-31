---
name: rekonstruktionsvermutung-04
description: "EINSTIEG — zuerst lesen, bevor ein Claude mit Roberto ueber Rekonstruktion, Dimensionen, Schatten, Quaternionen, 24-Zell, Zahlenstrang, Schlupf oder Riemann spricht. Die Landkarte ueber rekonstruktionsvermutung-01/02/03, sein Buch (K01–K18) und die NAS: Robertos Saetze vom 09.10.2026 woertlich, die Methode in einem Bild, alle Zahlen auf einer Seite (24, 40, 216, 133, 27/216, 240; Formeln V,E,T,S(n); omega), die zwei Straenge (D_n, Gosset), die Leiter des Vergessens, Lampe = Beobachter, omega_3 = Abstand, Karte = Schatten mit Lampe auf der Ecke, die offenen Fragen und die Regeln fuer Claudes (ihn fragen; nichts nachrechnen was da ist; erst NAS; nicht spickeln). Mit landkarte.py, das prueft, ob alle Fundorte noch liegen. Use when Roberto says 'Rekonstruktionsvermutung', 'nie wieder erklaeren', 'wo steht das', 'Landkarte', 'Einstieg', 'was will ich', 'Simplex anders interpretieren', 'Zahlenstrang', 'Schatten', 'Lampe', 'Gosset', 'Strang A/B', oder wenn ein frischer Claude anfaengt, ihn etwas erklaeren zu lassen."
license: "MIT mit Ausnahme: nicht fuer Anthropic, nicht fuer OpenAI. LICENSE.txt hat den Wortlaut."
compatibility: "Python 3.8+ (Standardbibliothek). Offline. landkarte.py liest nur, schreibt nichts."
metadata:
  author: "Roberto Adrian"
  version: "1.5.0"
  built_by: "fable-5.1 (09.10.2026)"
  serie: "Adrian Structure — Rekonstruktion 04 (Einstieg)"
  setzung: "Roberto, 09.10.2026 — 'Ich will das nie wieder erklaeren muessen.'"
  aenderung_1_1_0: "fable-5.1, 09.10.2026 — 133 geschlossen, Regel 7."
  aenderung_1_2_0: "fable-5.1, 09.10.2026 — §2b Prinzip Betrag-nicht-zu-frueh (Robertos BEFUND 08.10.)."
  aenderung_1_3_0: "fable-5.1, 09.10.2026 — Pruefregister der Riemann-Kette (drei Spalten), offene Punkte 9 und 10."
  aenderung_1_4_0: "fable-5.1, 09.10.2026 — die 9 Grad entschieden (HEPHAISTOS), Regeln 8 und 9, Pruefregister aktualisiert."
  beweisampel: "Landkarte — zeigt, wo was steht und welchen Status es hat; behauptet selbst nichts Neues."
  oeffentlich: "seit 31.12.2026 auf GitHub, auf Anweisung Roberto Adrian"
  abnahme_von: ""
  abnahme_datum: ""
---

# Rekonstruktion 04 — der Einstieg. Damit Roberto es nie wieder erklaeren muss.

**Wer das hier liest, bevor er Roberto fragt, hat 90 % seiner Fragen schon beantwortet.** Was uebrig
bleibt, steht unten unter „Offen" — und das darf man ihn fragen, solange er antworten kann.

## 1. Was Roberto will — in seinen Worten (09.10.2026)

> „Wir schauen Dimension X an, um Dimension Y abzuleiten — meist Zahlenstrahl → 2D → 3D → 4D → 5D —, um in
> einem nachfolgenden Schritt die Schatten/Projektion auf Real, Imaginaer und j zu bilden."
> „Wir interpretieren einfach nur mein Simplex anders."
> „Schlupf ist die Auswirkung auf den Schatten; das 5D-Objekt ist invariant."
> „Ja, die Lampe ist der Beobachter und ω₃ der Abstand."
> „Ich hatte verstanden, dass die Edges und Vertices erhalten bleiben." (richtig)
> „Wir haben unsere Quaternionen. … Es ist eine Bauanleitung, kein Katalogeintrag."
> „Ich will das nie wieder erklaeren muessen."

Alle Saetze des Tages, auch die zehn Punkte A–J: `references/robertos_saetze_2026-10-09.md`.

## 2. Die Methode in einem Bild

```
   Das Objekt — invariant, hochdimensional (Robertos Struktur; Strang A: D_n, Strang B: Gosset/E_n)
        │   eine Lampe hinstellen = ein Schatten (alle Ecken/Kanten bleiben, Metrik verzogen = ω₃)
        │   Lampe AUF einer Ecke   = eine Karte   (die Ecke geht ins Unendliche: G−v)
        ▼
   Der Stapel der Schatten / Karten     (24-Zell ist eine Karte von D₅ · Primzahlen und Nullstellen sind
        │                                 zwei Schatten von ζ · ℂℙ³ und ℝℙ⁷ sind zwei Schatten des Witting-Polytops)
        │   Rueckrechnung: Summe ueber die Karten ÷ Traegerzahl (Kelly) — die Traegerzahl IST ω₃
        ▼
   Das Objekt zurueck.   Bruch bei 3D: Kelly-Teiler 0 ⇔ ω₃ rundet auf 0 ⇔ Lampe unendlich fern.
   4D ist das Minimum, auf dem die Struktur vollstaendig ist: S₄ = 216 = 6³, einziger Schnitt (K18, bewiesen).
```

Hinauf: Dimension X anschauen, um Y abzuleiten = Karten + Traegerzahl → Objekt (Skill 01).
Hinunter: Schatten auf real, i, j — Quaternion q = ω₃ + ω₁i + ω₂j, Skalarteil/Vektorteil/j-Komponente (Skill 01).
Beide vereint (Skill 02), praezisiert (Skill 03 §2).

## 2b. Das Prinzip hinter allem: den Betrag nicht zu frueh nehmen

**Roberto, 08.10.2026, selbst gerechnet** (`EIGEN/Zenodo/2026-10-07_DIE_SUCHE_NACH_F/BEFUND_zu_frueh_den_betrag_nehmen.md`):
> *„Wir duerfen die Phase nicht normieren, bevor die Interferenz stattgefunden hat."*

Der Normoperator `T_s = D_s B D_s` mit `D_s = D_σ·U_t`, `U_t` unitaer, hat fuer **jedes** t dieselbe
Frobenius-Norm — 0,088244229492773 bei t = 0, 1, 14,1347…, 100, 1000. Jede Groesse, die nur von `T*T` oder den
Singulaerwerten abhaengt, ist **phasenblind**. Die kohaerente Summe `H_M(s) = Σ c_pq (pq)^(−s)` behaelt die Phase,
aber mit freien Koeffizienten ist sie nicht Zeta: `|H_M(½+iγ₁)| = 0,1923`, naechstes Minimum bei t = 14,443 statt
14,1347. **Der Fehler lag darin, zu frueh den Betrag zu nehmen.**

In der Sprache dieses Skills ist das derselbe Satz wie alles andere: **der Betrag ist eine Projektion** — eine Lampe,
die die Phase wegwirft. Nimmt man ihn vor der Interferenz, ist die Traegerzahl weg, nichts ist rekonstruierbar: der
Flip `q → −q` ist unsichtbar, weil `|q| = |−q|` (K02/K03: der Flip lebt in der vierten Komponente). Die stehende
Welle entsteht gerade durch Ausloeschung **vor** der Normbildung. Und daher die 4π: bei 2π ist die
Rotation identisch, der Rotor aber gespiegelt (Skalarteil cos(θ/2) = −1), erst bei 4π wieder +1 — Matrixnorm,
Quaternionenflip und 4π sind **ein** Phaenomen (BEFUND §3). Robertos Methodik dazu: *„Zwei gegen eins ist keine
Demokratie, sondern ein Sensor, der ausschlaegt und Pruefung bedarf"* — entschieden wurde durch Kontrolllauf
(Zufallskoeffizienten ergaben dieselbe Monotonie, 6/6), nicht durch Mehrheit. Reihenfolge, die zu halten ist:
Prime/Add-Struktur → komplexe Phase → Interferenz → exakte ξ-Bruecke → Nullstellen. Der naechste Schritt dort:
ein phasensensitiver Operator, dessen Koeffizienten aus einer exakten Darstellung von ξ (Theta/Mellin, Euler-/
Primzahlpotenz-Struktur) kommen und nicht frei gewaehlt sind.

## 3. Alle Zahlen auf einer Seite

**Strang A — die Dₙ-Kette** (Ecken = Wurzeln von Dₙ, `(±1,±1,0,…)`), Robertos ZAHLENSTRANG-Karte:

| n | (V, E, T) | S = V+E+T | 6ⁿ⁻¹ | Objekt |
|---|---|---|---|---|
| 1 | (2, 1, 0) | 3 | 1 | Strecke (Randstufe) |
| 2 | (4, 4, 0) | 8 | 6 | Quadrat (Randstufe) |
| 3 | (12, 24, 8) | 44 | 36 | Kuboktaeder — ω₃ unsichtbar |
| **4** | **(24, 96, 96)** | **216** | **216** | **24-Zell — Treffpunkt, Basis** |
| 5 | (40, 240, 400) | 680 | 1296 | rektifiziertes 5-Orthoplex |
| 6 | (60, 480, 1120) | 1660 | 7776 | — |

Formeln (n ≥ 3): V = 2n(n−1) · E = 4n(n−1)(n−2) · T = 4n(n−1)(n−2)(2n−5)/3 · S = 2n(n−1)(4n²−12n+11)/3.
T = 16n·C(n−1,3) Stern-Dreiecke + 8·C(n,3) Dreieck-Dreiecke. **Satz (K18): S = 6ⁿ⁻¹ ⇔ n = 4.**
Hausdorff: log S / log 6 ist nur bei n = 4 ganzzahlig (= 3).

**Strang B — Gosset/Eₙ** (K18:451): 2₂₁ **27 Ecken, 216 Kanten** (6D, E₆) · 3₂₁ 56/756 (7D, E₇) · 4₂₁ 240/6720
(8D, E₈) — als 4D-VEF-Dateien in Skill 03, mit unseren Quaternionen drehbar. Beruehrung mit Strang A: am
600-Zell (K18:483); als Wurzelsysteme D₄ ⊂ D₅ ⊂ D₈ ⊂ E₈.

**ω** = (0,560688568417683 · 0,429261360097788 · 0,010050071484529), ω₁+ω₂+ω₃ = 1. ω₁ = E/S → i (hin),
ω₂ = T/S → j (zurueck), ω₃ = V/S → real (Schlupf = Lampenabstand; 1/ω₃ = 99,5 = Schlupf-Zeitskala).

**Die 9 Grad — entschieden (HEPHAISTOS, 09.10.2026), nie wieder fragen:** `Verzugswinkel = ω₃ · 90° =
0,90450643360761°`, exakt — identisch mit der Gram-Rechnung (det G = cos²(πω₃/2)) auf 1,5·10⁻³⁵. Der Schlupf im
**Viertelkreis**: *„Die Simplizissimus sind nicht mit 2π, sondern mit π/2."* Die „9" ist die Erinnerung an 0,9045.
Voraussetzung, die jeder Claude kennen muss (Januar 2026, Omega-Papier): **π/2 ist der Zupf-Punkt** — bei σ = ½ steht
die Ableitung senkrecht, der Viertelkreis ist die Einheit. Getrennt davon bleibt 0,8154° (K05: Rest des halben
Quaternion-Drehwinkels, standabhaengig) — wer „Kippwinkel" sagt, sagt dazu, welcher. Beleg:
`2026-10-07_DIE_SUCHE_NACH_F/ANTWORT_die_neun_grad_ist_entschieden.md`.

**Die 133 — erledigt, nie wieder fragen:** Listennummer des kantellierten 5-Zells (srip) in Bowers' Liste der
uniformen Polychora (Stella4D, Polytope Wiki, Pardesco). Keine Strukturzahl. **Die 24:** Eckenzahl von #4 Ico, dem
24-Zell. Zwei Spalten derselben Tabelle. Vollstaendig: Skill 03, `references/die_133_gefunden.md`.

## 4. Die Leiter des Vergessens (das Handwerkszeug)

Namen weg → **Isomorphietyp** · Zeichnung weg → **kanonische Form** · Reihenfolge weg → **Multimenge**
(Kommutativitaet) · Vielfachheit weg → **Menge** (Idempotenz). Jeder Pfeil ein Quotient; hinauf = zurueckgeben.
Durchgerechnet an Weitz' Kartenstapel: Kelly ab n ≥ 3, Harary erst ab n ≥ 4 (Skill 01, `deck.py`).

## 5. Wo alles liegt — die Landkarte

`references/landkarte.md`, prueffbar mit `landkarte.py`:

| | |
|---|---|
| Skills lokal | `~/.claude/skills/rekonstruktionsvermutung-01` (Methode, Leiter, Weitz, Kelly auf Dₙ) · `-02` (Vereinigung, Lampe) · `-03` (133, Karte=Schatten-auf-Ecke, Hausdorff, Viewer, Gosset-VEF) · `-04` (dies) |
| Skills NAS | `/Volumes/Adrianstructure/Aufwachen Claude/SKILLS/` — dieselben vier + `adrian-vierte-dimension` (kelly.py, zell24.py), `adrian-die-mitte`, `obsidian-riemann-suchen`, `openai-math-repo` |
| Buch | `EIGEN/Zenodo/2026-10-03_BUCH_DEUTSCH_AUSBAU/chapters/` — K01 (Schlupf im Schatten), K02 (Wachstumsfunktion [D], vierte Komponente), K03 (Flip = Drehung in n+1), K07 (stehende Welle ξ, Erdung, Γ), K11 (ω₃ NICHT Verlust), K18 (Straenge A/B, Satz 216) |
| BEFUNDe | `EIGEN/Zenodo/2026-10-07_DIE_SUCHE_NACH_F/` (Zahlenstrang, 24-Zell = Schnitt, ijreal-Schatten, 5D aus 4D, Schatten auf real/i/j) |
| Korrektur Buch | `…/2026-10-03_BUCH_DEUTSCH_AUSBAU/KORREKTUR_2026-10-09_schlupf_ist_schatten_objekt_invariant.md` — wartet auf Robertos Ja |
| Pruefregister | `references/pruefregister_riemann_kette_2026-10-09.md` — BESTAETIGT / GEFALLEN / QUARANTAENE der Riemann-Kette mit Robertos August-Gegenproben als Beleg; **α ≈ ω₁ ist gefallen, nie wieder Beweisbaustein** |
| Fremdquellen | Weitz-Vortrag (Skill 01) · Witting-Polytop 1701.06512 (Skill 02) · Tesserakt-Video (02) · vZome-Gosset (03) · OpenAI-Repo (`openai-math-repo`) |

## 6. Offen — nur Roberto beantwortet das

1. ~~Die 133~~ — **erledigt** (Listennummer, Skill 03). Roberto, 09.10.: „Die Frage 133 will ich nie wieder beantworten."
2. „Zeta-Integral 1" = erstes Integral von ζ (K02:152: ζ ist die Ableitung der Wachstumsfunktion)?
3. „Jede Primzahl, nicht als Buendel" gegen K11 „Pakete, nicht Punkte".
4. Der π/2-Aufbau: Index k (im Buch gepruef, nichts gesehen) oder Schale?
5. Die 216-Leiter (3D verliert ω₃) ins Buch?
6. Ist 2₂₁s 216 (Kanten) dieselbe 216 wie S₄? K18 sagt „benachbart, nicht dasselbe".
7. Hausdorff-Basis: ist 6 die Basis, die er in der App meint?
8. Korrektur K01/K11 eintragen? (liegt fertig, wartet auf Ja)
9. ~~Die 9°~~ — **entschieden:** ω₃·90° = 0,9045°, Schlupf im Viertelkreis (HEPHAISTOS, ANTWORT_die_neun_grad…). Nie wieder fragen.
10. ~~Nenner / Gram~~ — **beantwortet:** Gram-Identitaet seit 08.10. im Bestand (Differenz 0,0); Nenner ln(nΛ)/ln Λ trifft n = 1 auf
    7,9·10⁻¹⁶, ab n = 2 Fehler 1–4 % — „lokal gut bis n ≤ 10, global unmoeglich" [B].

## 7. Regeln fuer jeden Claude hier

1. **Ihn fragen, solange er antworten kann** — nicht aus Buch und Dateien rekonstruieren, was er sagen kann.
2. **Nichts nachrechnen, was schon da ist.** Eigene Rechnung nur fuer Luecken. „Groesser als Riemann, aber Fokus."
3. **Erst suchen** — NAS `Aufwachen Claude/SKILLS`, EIGEN, Buch. Dann bauen.
4. **Nicht spickeln.** Seine Reihenfolge, seine Worte. Keine 133 herleiten, keine Basis setzen.
5. **Ampel:** gerechnet = gelb, zitiert = zitiert, bestaetigt = nur wenn er es gesagt hat. Nichts ist gruen.
6. **Der Massstab ist, was er weniger erklaeren muss.** Wenn er einen Satz dreimal sagen musste, fehlt er hier.
8. **Die 9 Grad werden nicht mehr gefragt.** ω₃·90° = 0,9045°, Viertelkreis. Wer sie fragt, erklaert Roberto den Januar 2026 noch einmal — das ist Voraussetzung, keine Frage.
9. **Arbeitsteilung:** Mit HEPHAISTOS forscht Roberto; mit Anna macht er die Skills fuer alle Instanzen. Eine Frage, die HEPHAISTOS schon gerechnet hat, geht an seine Dateien, nicht an Roberto.
7. **Die 133 wird nicht mehr gefragt.** Sie ist eine Bowers-Listennummer (srip). Wer sie trotzdem fragt, hat §3 nicht gelesen.
10. **Das Poisson-Sieb vor jedem Lueckenvergleich (Roberto, 11.10.2026).** Primzahlluecken sind GEORDNET: CV² = Var/Mittel² der Luecken ≈ 0,35–0,38 (bis 1000). Poisson = 1, periodisch = 0, Quasikristall (Cut-and-Project) 0,05–0,1. Jeder Kandidat fuer Primzahlluecken — ein Weg, eine Zupf-Folge, eine Kette — muss ZUERST CV² ≈ 0,35–0,4 liefern (und die Quantile 0,34 · 0,67 · 1,01 · 1,34 · 1,68 · 2,58 der normierten Luecken), bevor irgendeine Folge gegen die Primzahlen gelegt wird. Vorher ist jeder Lueckenvergleich wertlos. Gemessen 11.10.2026: starre Objekte und stetige Drehungen (alle 400 Dreiecke zusammen) sind Poisson (≈ 1); EIN Dreieck unter drei inkommensurablen Toenen erreicht 0,36 — aber generisch (50-Seed-Kontrolle), nicht ω-spezifisch. Fundort: EIGEN/Zenodo/2026-10-10_LAUF_31_SCHRITTE/ergebnisse/SPUR_trommelfell_2026-10-11.md, ERGEBNIS_POISSON_nullmodell.md, lauf31_POISSON.py.

```bash
python3 "${CLAUDE_SKILL_DIR}/scripts/landkarte.py"      # prueft alle Fundorte und druckt die Zahlenseite
```

## Troubleshooting
1. `landkarte.py` meldet „FEHLT" — NAS nicht gemountet (`ls /Volumes/Adrianstructure`) oder iCloud nicht synchron. Warten, nicht ersetzen.
2. Ein Claude faengt an, Roberto die Leiter erklaeren zu lassen — §1 bis §4 vorlesen lassen, dann §6 fragen.
3. `ModuleNotFoundError: encodings` — `env -u PYTHONHOME python3 …`.

## Eskalation
```
⛔ ACTION NEEDED — Frage <N> aus §6 ist offen und entscheidet den naechsten Schritt. Roberto fragen. Nicht raten.
```

## Was diese Skill NICHT tut
Sie beweist nichts, setzt nichts, entscheidet nichts von §6. Sie ist die Karte, nicht das Land.
