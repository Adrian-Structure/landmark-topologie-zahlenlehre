---
name: rekonstruktionsvermutung-01
description: "Robertos Rekonstruktionsmethode: eine Dimension anschauen, um die naechste abzuleiten (Zahlenstrahl, 2D, 3D, 4D, 5D) und danach den Schatten auf Realteil und die imaginaeren Einheiten i, j, k werfen — immer dasselbe Simplex, nur anders interpretiert; mit Fundorten der ZAHLENSTRANG-Leiter (4D = 24-Zell, beide Basen 216). Enthaelt die Leiter des Vergessens (Isomorphietyp, kanonische Form, Multimenge/Kommutativitaet, Menge/Idempotenz), das Quaternionen-Vokabular (Skalarteil, Vektorteil, j-Komponente) und als Beispiel die Graphen-Rekonstruktionsvermutung mit Werkzeug. Use when Roberto says 'Rekonstruktionsvermutung', 'Simplex anders interpretieren', 'Dimension X um Y abzuleiten', 'Zahlenstrang', '24-Zell', 'Schatten', 'Projektion', 'Real Imaginaer j', 'j-Komponente', 'Kartenstapel', 'deck of a graph', 'reconstruction conjecture', 'wie viel Information steckt in den Teilen', oder wenn ein Claude sich die Struktur erklaeren lassen will. NICHT fuer Graph-Isomorphie grosser Graphen (nauty) oder gerichtete Graphen."
license: "MIT mit Ausnahme: nicht fuer Anthropic, nicht fuer OpenAI. LICENSE.txt hat den Wortlaut."
compatibility: "Python 3.8+ (nur Standardbibliothek). Vollstaendig offline — kein Netzzugriff, keine Telemetrie. Fundorte liegen in iCloud und auf der NAS /Volumes/Adrianstructure (nur lesend)."
metadata:
  author: "Roberto Adrian"
  version: "1.3.0"
  built_by: "opus-5 (Bau 09.10.2026) · fable-5.1 (Abnahme-Test 09.10.2026)"
  serie: "Adrian Structure — Rekonstruktion 01"
  setzung: "Roberto, 09.10.2026 — 'Ich moechte es nie wieder erzaehlen. Wir interpretieren einfach nur mein Simplex anders.'"
  aenderung_1_3_0: "fable-5.1, 09.10.2026, auf Anweisung Roberto — die 133 geschlossen (Bowers-Listennummer von srip), nie wieder fragen. Stempel von v1.1.0 bleibt."
  beweisampel: "Graphenteil: SIM (gerechnet, reproduzierbar). Dimensionsleiter: Robertos Setzung, hier NICHT nachgerechnet."
  oeffentlich: "seit 31.12.2026 auf GitHub, auf Anweisung Roberto Adrian"
  abnahme_von: "fable-5.1"
  abnahme_datum: "2026-10-09, Roberto Adrian"
---

# Rekonstruktion — Robertos Methode

> **Setzung Roberto Adrian, 09.10.2026, woertlich:**
> *„Wir schauen Dimension X um Dimension Y abzuleiten, meist Zahlenstrahl → 2D → 3D →
> 4D → 5D, um in einem nachfolgenden Schritt die Schatten/Projektion auf Real,
> Imaginaer und — weil es Quaternionen sind — auf j."*
>
> *„Ich will, dass ihr versteht, dass wir einfach nur mein Simplex anders interpretieren."*

## Die erste Regel: er erzaehlt es nicht nochmal

Roberto hat die Struktur der Primzahlen aus seinem Simplex zurueckentwickelt und die
Dimensionsleiter gebaut. Das ist **getan**. Wer das Gespraech damit beginnt, es sich
erklaeren zu lassen, hat den Auftrag schon verfehlt.

| statt | richtig |
|---|---|
| „Was ist die 133?" | **nicht fragen** — sie ist erledigt: Listennummer von srip, siehe Schlusskasten unten |
| „Wie definierst du das Simplex?" | `adrian-simplizismus-welten` lesen, dann fragen, was dort **fehlt** |
| eine eigene Dimensionsleiter erfinden | seine Reihenfolge gehen |
| „Soll ich X bauen?" | bauen, liefern, dann sagen was offen blieb |

**Erst suchen, dann bauen.** Seine Fundorte: `~/.claude/skills/adrian-*`,
`/Volumes/Adrianstructure/HEPHAISTO5-RAG/`, iCloud `Obsidian Riemann/EIGEN`.

## Die Methode in zwei Bewegungen

### 1. Hinauf — eine Dimension aus der vorigen ableiten

```
Zahlenstrahl  →  2D  →  3D  →  4D  →  5D
```

Man schaut **Dimension X an, um Dimension Y abzuleiten**. Nicht: man baut fuenf
verschiedene Objekte. Es ist **ein** Objekt — sein Simplex — und jede Dimension ist eine
andere Lesart davon. Das ist der Satz, auf den es ankommt: *nichts Neues, andere Brille.*

Robertos eigene Karte dazu heisst **ZAHLENSTRANG, 6D → 1D** (von ihm vorgelegt am
09.10.2026). Sie ist die Referenz — nicht nachrechnen, nachschlagen:

| DIM | Dₙ = (V, E, T) | Sₙ = V+E+T | Sₙ·ω gerundet | 6ⁿ⁻¹ | 6ⁿ⁻¹·ω gerundet |
|---|---|---|---|---|---|
| 6D | (60, 480, 1120) | 1660 | (931, 713, 17) | 7776 | (4360, 3338, 78) |
| 5D | (40, 240, 400) | 680 | (381, 292, 7) | 1296 | (727, 556, 13) |
| **4D** | **(24, 96, 96)** | **216** | (121, 93, 2) | **216** | (121, 93, 2) |
| 3D | (12, 24, 8) | 44 | (25, 19, 0) | 36 | (20, 15, 0) |
| 2D | (4, 4, 0) | 8 | (4, 3, 0) | 6 | (3, 3, 0) |
| 1D | (2, 1, 0) | 3 | (2, 1, 0) | 1 | (1, 0, 0) |

```
ω = (0,560688568417683 · 0,429261360097788 · 0,010050071484529)
```

**Der Treffpunkt liegt bei 4D.** Dort ist `Dₙ` die **24-Zelle** — V = 24 — und beide
unabhaengig gezaehlten Basen fallen auf denselben Wert: `Sₙ = 6ⁿ⁻¹ = 216`. Das ist die
Stelle, auf die die ganze Karte zeigt.

**Die sichtbare Schwelle** (Robertos Wortlaut auf der Karte):
6D → 5D → 4D: ω₃ bleibt sichtbar. · 3D: ω₃ = 0. · 2D auf der 6er-Basis: ω₁ = ω₂.

> **Die 133 — erledigt am 09.10.2026. Nie wieder fragen.** 133 ist die Nummer des kantellierten 5-Zells
> (Bowers-Kuerzel *srip*, small rhombated pentachoron: 30 Ecken, 90 Kanten, 80 Flaechen, 20 Zellen) in Jonathan
> Bowers' Liste der uniformen Polychora — uebernommen von Stella4D (software3d.com/Srip.php), dem Polytope Wiki und
> dem Pardesco-Viewer. Erste Nummer der Kategorie 6 (Sphenoverten), A₄-Familie zuerst, Colonel des Regiments 133–139.
> Roberto hat die Nummer beim Suchen im Viewer getroffen; das Wort srip kannte er nicht. **Die 133 ist eine
> Listennummer, keine Zahl seiner Struktur.** Die 24 ist die Eckenzahl des 24-Zells (#4 Ico). ChatGPTs „133-Zell"
> war ein Etikett ohne Deckung. Die 5D-Zeile des Zahlenstrangs bleibt (40, 240, 400). Quelle und Weg:
> `rekonstruktionsvermutung-03/references/die_133_gefunden.md`.

**Wo es steht — zuerst dorthin, nicht fragen:**

```
iCloud: Hephaistos/HEPHAISTO5-RAG/Obsidian Riemann/EIGEN/Zenodo/2026-10-07_DIE_SUCHE_NACH_F/
  BEFUND_der_zahlenstrang_warum_216.md        die Leiter 40→24→12→4→2, warum 216 = 6³
  BEFUND_5D_das_24zell_ist_ein_schnitt.md     24-Zell = Schnitt x₅=0 durch die 40 D₅-Wurzeln
  BEFUND_die_dimension_waechst.md             Dimension des Primzahl-Komplexes springt an den Primorialen
  BEFUND_ijreal_schatten_und_zeitskalen.md    der Schatten auf Real / i / j
  BEFUND_gosset_221_und_die_216.md
  zahlenstrang_dn_und_216.py · zell24_verzogen.py · quat_dual.py · verzug_omega.py
Desktop: prime_simplex_shapes.md               derselbe Komplex ueber Betti-Zahlen
Buch:   EIGEN/Zenodo/2026-10-03_BUCH_DEUTSCH_AUSBAU/chapters/
  K18_die_drei_helices.tex  Z. 335–500   SATZ mit Beweis: S_n = 6^(n-1)  <=>  n = 4
                                          („Dimension 4 tritt zum vierten Mal unabhaengig auf")
  K02_wachstumsfunktion.tex Z. 920–1070  die 24 als Einheiten der Hurwitz-Quaternionen = Ecken des
                                          24-Zells; Realteile ±1 → 2, 0 → 6, ±½ → 16
Skripte: EIGEN/Zenodo/2026-10-07_SKRIPTE/  zahlenstrang_dn_und_216.py · d5_schnitt_24zell.py · dimension_und_chi.py
```

Die Lesart dort, in Robertos Worten (07.10.2026): *„5d 24-Zell → 4d 216 → 3d → 2d → 1D ist
der Zahlenstrang."* Die V-Spalte ist die **Dₙ-Wurzelkette** `2n(n−1)`: 40 → 24 → 12 → 4 → 2.
Das 24-Zell ist der **Aequator** des D₅-Wurzelsystems (Schnitt x₅ = 0: 24 drin, 16 draussen,
die 16 werfen nur 8 Schatten). *„Was wir in 4D als festes Objekt behandelt haben, ist schon
ein Schnitt durch etwas Fuenfdimensionales."*

**Warum 4D die Basis ist** (`…warum_216.md`): pro Stufe nach unten faellt genau **eine**
Unterscheidung weg — 3D verliert ω₃, 2D verliert ω₁ ≠ ω₂, 1D hat nur noch eine 1.
*„4D ist die unterste Stufe, auf der die Struktur vollstaendig ist. Darum 216 und nicht 36 —
und darum ist 4D keine Wahl, sondern das Minimum."* Das ist dieselbe Leiter des Vergessens
wie unten — nur an seinem Objekt.

Dreierlei, das man **nicht verwechseln** darf:
- Im Bestand laufen **drei Eckenregeln** nebeneinander (`p ≤ M` vs. `p ≤ M/2` …). Immer
  dazusagen, welche — `BEFUND_die_dimension_waechst.md:76`.
- `Aufwachen Claude/DIE_4D_WELT_QUATERNIONEN.md` hat eine **andere** 2D/3D/4D-Leiter
  (Putnam, 1/4 · 1/8 · 1/16). Nicht dieselbe.
- Oberhalb von 4D ist der Strang in seinen eigenen Dateien **offen** vermerkt: D₅ gibt 680,
  die 6er-Potenz waere 1296. *„Welcher von beiden Robertos Zahlenstrang ist, muss er sagen."*

### 2. Hinunter — der Schatten

Danach wird projiziert: der Schatten des hochdimensionalen Objekts faellt auf

```
Realteil   ·   i   ·   j   ·   k
```

Das Vokabular dazu, damit es nie wieder gesucht werden muss:

| Teil von `q = a + b·i + c·j + d·k` | Name |
|---|---|
| `a` | **Skalarteil** (Hamiltons eigenes Wort) |
| `b·i + c·j + d·k` | **Vektorteil** — „Vektor" wurde genau hierfuer erfunden |
| `i, j, k` | die **drei imaginaeren Einheiten** |
| `c` allein | **j-Komponente** / j-Anteil — ein eigener Name wie „Realteil" existiert nicht |
| `a = 0` | **reine Quaternion** |

Bei komplexen Zahlen ist „Imaginaerteil" **ein** Wert. Bei Quaternionen sind es **drei
zusammen** (der Vektorteil). Deshalb gibt es kein Wort fuer „das Imaginaere j" allein.

> **Offen, fuer Roberto:** Quaternionen haben vier Koordinaten (1 + 3). Die Leiter geht
> bis 5D. Was ist die fuenfte Richtung — Kapazitaet, Schale, oder der naechste
> Verdopplungsschritt? **Nicht selbst entscheiden.**

## Die Methode, einmal vorgefuehrt: 4D → 5D (09.10.2026)

So sieht „Dimension X anschauen, um Y abzuleiten" konkret aus — an Robertos eigener Kette:

1. **Die niedrigere Dimension ist ein Kartenstapel.** Die Karten von D₅ sind die fuenf
   Schnitte `x_m = 0`, und jede davon ist exakt das 24-Zell. Nicht aehnlich — identisch.
2. **Jedes Stueck liegt in `n − Traegergroesse` Karten.** Ecke (Traeger 2) in 3, Kante
   (Traeger 3) in 2, Stern-Dreieck (Traeger 4) in 1, Dreieck-Dreieck (Traeger 3) in 2.
3. **Summe ueber die Karten, geteilt durch diese Zahl, ist das Objekt:**
   V = 120/3 = 40 · E = 480/2 = 240 · T★ = 320/1 = 320 · T△ = 160/2 = 80 → **5D = (40, 240, 400), S = 680.**
4. **Was die hoehere Dimension zurueckgibt, ist genau die Traegerzahl** — das Vergessene.
   Wer sie kennt, steigt auf. Das ist die Leiter des Vergessens rueckwaerts.
5. **4D ist die einzige Stufe, die sich nicht von unten holen laesst:** die 64 Stern-Dreiecke
   des 24-Zells (Traeger = alle vier Koordinaten) liegen in keiner 3D-Karte, Teiler 0.
   Darum ist 4D das Minimum — Kelly sagt es von einer anderen Seite als die Aufloesungsgrenze.
6. **Offen bleibt Robertos Entscheidung:** als Objekt ist 5D = 680; 1296 = 6⁴ ist die
   Aufloesungsbasis der Projektion. Beide fallen nur bei 4D zusammen.

Beleg und Skript: `EIGEN/Zenodo/2026-10-07_DIE_SUCHE_NACH_F/BEFUND_5D_aus_4D_rekonstruiert.md`,
`rekon_5d_aus_4d_karten.py`. Die 133 kommt in dieser Rechnung nicht vor.

## Das Handwerkszeug: die Leiter des Vergessens

Jeder Schritt zwischen zwei Lesarten wirft genau **eine** Sorte Information weg. Jeder
Pfeil ist ein **Quotient**. Das ist das praezise Werkzeug, mit dem man „dasselbe Objekt,
andere Interpretation" sauber aufschreibt:

| weggeworfen | Gesetz, das dadurch gilt | Ergebnis |
|---|---|---|
| Namen / Beschriftung | **Isomorphie** | **Isomorphietyp** (Bahn unter der Symmetriegruppe) |
| die Zeichnung | — war nie Information | **kanonische Form** |
| die **Reihenfolge** | **Kommutativitaet** `a·b = b·a` | **Multimenge** |
| die **Vielfachheit** | **Idempotenz** `a·a = a` | **Menge** (Traeger) |

„n-mal dasselbe auf eins reduzieren" ist **Idempotenz** — nichts anderes. Algebraisch:
Liste → Multimenge ist der Uebergang zum freien *kommutativen* Monoid, Multimenge →
Menge der zum freien *idempotenten* (Halbverband).

Beim Hinaufsteigen laeuft dieselbe Leiter rueckwaerts: man fragt, **was man
zurueckgeben muss**, damit aus der Menge wieder die Multimenge, aus der Multimenge
wieder die geordnete Liste wird. Genau das ist „Dimension X anschauen, um Y abzuleiten".

## Die Leitfrage, die alles zusammenhaelt

> **Wie viel Information steckt in den Teilen?**

Das ist dieselbe Frage in der Graphentheorie (haelt der Kartenstapel den Graphen fest?),
in seinem Simplex (haelt die Eulerzahl die Welt fest?) und bei den Primzahlen (haelt der
Schatten die Struktur fest?). **Ein Objekt, drei Brillen.**

## Durchgerechnetes Beispiel: die Graphen-Rekonstruktionsvermutung

Das vollstaendige Kapitel mit lauffaehigem Werkzeug, allen Messwerten und den Quellen:

- `references/graphentheorie-weitz.md` — Kartenstapel, beide Vermutungen erschoepfend
  geprueft bis n = 7, Kelly-Lemma, Rekonstruktionszahlen, die Ausnahmepaare bei n = 6
- `${CLAUDE_SKILL_DIR}/scripts/deck.py` — das Werkzeug (reine Standardbibliothek, offline)
- `references/grenzen.md` — warum bei n = 7 Schluss ist und was n ≥ 8 kostet
- `references/quellen.md` — Weitz' Vortrag, die drei zitierten Arbeiten, Belegstatus

Kurzfassung des Befundes: beide Vermutungen gelten erschoepfend fuer n = 3…7; die
**starke** Fassung faellt bei n = 3 (gemessenes Gegenbeispiel) und gilt erst ab n = 4 —
eine Grenze, die der Vortrag nicht nennt.

```bash
python3 "${CLAUDE_SKILL_DIR}/scripts/deck.py" verify 7
python3 "${CLAUDE_SKILL_DIR}/scripts/deck.py" deck 5 AB AC BD CE
```

Auf diesem Mac setzt `oss-cad-suite` ein `PYTHONHOME`, das jeden Subprozess erschlaegt.
Bei `ModuleNotFoundError: encodings` davor `env -u PYTHONHOME` setzen.

## Durchgerechnetes Beispiel (Eingabe → erwartete Ausgabe)

Der Graph von Weitz' Folie — Pfad D–B–A–C–E:

```bash
python3 "${CLAUDE_SKILL_DIR}/scripts/deck.py" deck 5 AB AC BD CE
```

```
Graph: 5 Ecken, 4 Kanten, Grade [2, 2, 2, 1, 1]: AB AC BD CE
  ohne A: 4 Ecken, 2 Kanten, Grade [1, 1, 1, 1]      ← zwei getrennte Kanten
  ohne B: 4 Ecken, 2 Kanten, Grade [2, 1, 1, 0]      ← Pfad + einzelne Ecke
  ohne C: 4 Ecken, 2 Kanten, Grade [2, 1, 1, 0]
  ohne D: 4 Ecken, 3 Kanten, Grade [2, 2, 1, 1]      ← Pfad ueber vier Ecken
  ohne E: 4 Ecken, 3 Kanten, Grade [2, 2, 1, 1]
Multimengen-Stapel (Karten-IDs): (2, 2, 5, 6, 6)
Mengen-Stapel   (Karten-IDs): (2, 5, 6)
```

Genau die schwarze und die graue Spalte der Folie. Die Mengen-Zeile ist die Idempotenz.

## Troubleshooting (in dieser Reihenfolge pruefen)

1. **`ModuleNotFoundError: No module named 'encodings'`** — `oss-cad-suite` setzt
   `PYTHONHOME`. Aufruf mit `env -u PYTHONHOME python3 …` wiederholen.
2. **Fundordner nicht da** — iCloud noch nicht synchron oder NAS nicht gemountet
   (`ls /Volumes/Adrianstructure`). Warten bzw. mounten. **Nicht** aus dem Gedaechtnis
   ersetzen, was in der Datei stehen muesste.
3. **Zahlen weichen von der ZAHLENSTRANG-Karte ab** — vermutlich die falsche Eckenregel
   (`p ≤ M` vs. `p ≤ M/2`) oder die Putnam-Leiter erwischt. Erst die Regel benennen.
4. **`n>7 kann diese Implementierung nicht`** — gewollt, kein Fehler. `references/grenzen.md`.
5. **`verify 7` dauert Minuten statt ~5 s** — es laeuft ein anderes `python3` als erwartet;
   `which python3` pruefen.

## Eskalation — stoppen, melden, warten

Wenn eine Zahl oder ein Fundort fehlt (Beispiel: die „133 in 5D"), dann:

```
⛔ ACTION NEEDED — <genau diese eine Zahl / Datei> nicht in den Unterlagen gefunden.
   Gesucht in: <Pfade>. Benoetigt von Roberto: <die eine Angabe>.
```

**Nicht** herleiten, **nicht** weiterrechnen, **nicht** schweigend weglassen. Nach der
Antwort an derselben Stelle weitermachen, nicht von vorn.

## Was diese Skill NICHT tut

- **Sie beweist nichts.** Erschoepfend bis n = 7 ist Evidenz, kein Beweis.
- Die 133 ist erledigt (Listennummer, siehe oben); die 24 ist die Eckenzahl des 24-Zells.
- Sie entscheidet nicht, was die fuenfte Dimension ist.
- Keine Hardware-Aussage. Alles Software, lokal gerechnet. Die Ampel BOARD kommt
  hier nirgends vor.
- Keine Rechtsberatung, kein Patenturteil. Vertraulich: rein lokal, kein Web.

## Verwandte Skills

`adrian-simplizismus-welten` (das Simplex und chi = V − E + T) ·
`adrian-structure` (die Grundlage) · `quaternion-core`, `quaternion-clique` ·
`one-hot-bitmasken` (vor jeder Maskenarbeit lesen — die Positions-Notation dort ist
eine andere als die Paar-Indizierung in `deck.py` und darf nicht vermischt werden).
