# Graphentheorie: der Kartenstapel — das durchgerechnete Beispiel

Dies ist das **Werkzeug-Kapitel**. Die Methode, der es dient, steht in
`references/robertos-methode.md`. Alle Zahlen hier sind selbst gerechnet.

# Rekonstruktionsvermutung — der Kartenstapel eines Graphen

## Worum es geht

Nimm einen Graphen `G` mit `n` Ecken. Loesche eine Ecke samt ihrer Kanten — das
ergibt eine **Karte**. Mache das mit jeder Ecke einzeln: `n` Karten. Die Karten
merken sich **nicht**, welche Ecke gefehlt hat und wie sie hiessen; sie sind nur
bis auf Isomorphie bestimmt. Diese Multimenge heisst der **Kartenstapel** (deck).

> **Rekonstruktionsvermutung (Kelly 1957, Ulam):** Fuer `n >= 3` legt der
> Kartenstapel den Graphen bis auf Isomorphie eindeutig fest.
>
> **Starke / Mengen-Rekonstruktionsvermutung (Harary 1963/64):** Fuer `n >= 4` genuegt
> sogar die *Menge* der Karten — die Vielfachheiten darf man wegwerfen.

Beide sind bis heute **weder bewiesen noch widerlegt**. Das ist der Reiz: ein
offenes Forschungsproblem, das man in drei Minuten erklaeren kann und fuer das
Papier und Bleistift reichen wuerden.

## Die zwei Zahlen, die oft falsch zitiert werden

Die Standardliteratur und die meisten Vortraege sagen fuer beide Fassungen
"n >= 3". Das ist fuer die starke Fassung **falsch**. Selbst nachgerechnet
(`deck.py verify 3`):

| Graph mit 3 Ecken | Multimengen-Stapel | Mengen-Stapel |
|---|---|---|
| eine Kante + isolierte Ecke (`K2 + K1`) | `{2K1, 2K1, K2}` | `{2K1, K2}` |
| Pfad `P3` | `{2K1, K2, K2}` | `{2K1, K2}` |

Die Multimengen-Stapel sind verschieden, die Mengen-Stapel sind **gleich**.
Also: Kelly ab `n >= 3`, Harary erst ab `n >= 4`. Wer die starke Fassung mit
`n >= 3` hinschreibt, hat ein Gegenbeispiel auf dem Tisch.

## Die Leiter des Vergessens

Weitz' Folien sind keine Illustration, sie sind ein Algorithmus. Jeder Schritt wirft
genau eine Sorte Information weg — jeder Pfeil nach unten ist ein **Quotient**.

| Stufe auf der Folie | weggeworfen | Name | kostet Information? |
|---|---|---|---|
| Kreise A–E  →  Quadrate 1–5 | Namen, Lage, Kreuzungen | **Isomorphismus** | nein |
| → schwarze Karten | Namen und Farben | **Isomorphietyp** — die Bahn unter S_n | ja |
| → graue Karten, gerade gezogen | die Zeichnung | **kanonische Form** | nein, war nie Information |
| → graue Karten, gemischt | die **Reihenfolge** | **Multimenge**, Gesetz: Kommutativitaet `a·b = b·a` | ja ← Rekonstruktionsvermutung |
| → Mengen-Folie | die **Vielfachheit** | **Menge** (Traeger), Gesetz: Idempotenz `a·a = a` | ja ← starke Rekonstruktionsvermutung |

Die beiden letzten Zeilen sind genau die beiden Rechengesetze, die man aufgibt:
Liste → Multimenge ist der Uebergang zum freien **kommutativen** Monoid,
Multimenge → Menge der zum freien **idempotenten** (Halbverband). "n-mal dasselbe
auf eins reduzieren" ist Idempotenz, nichts anderes.

Im Code sind das zwei Zeilen:

```
canon[card(g, mp)]        # schwarz: Bahn unter S_n, Isomorphietyp
tuple(sorted(...))        # grau:    kanonische Form + Reihenfolge weg
tuple(sorted(set(...)))   # blau:    Vielfachheit weg
```

**Was die letzte Stufe kostet** (selbst gerechnet, `deck.py verify`):

| n | verschiedene Multimengen-Stapel | verschiedene Mengen-Stapel |
|---|---|---|
| 3 | 4 von 4 | **3 von 4 — eine Kollision** |
| 4 | 11 von 11 | 11 von 11 |
| 5 | 34 von 34 | 34 von 34 |
| 6 | 156 von 156 | 156 von 156 |
| 7 | 1 044 von 1 044 | 1 044 von 1 044 |

Ab n = 4 ist das Reduzieren gratis. Bei n = 3 nicht — siehe oben. Und die starke
Fassung ist die staerkere Aussage, weil aus ihr die schwache folgt: wer aus
weniger rekonstruieren kann, kann es aus mehr erst recht.

## Was das Werkzeug kann

Alles in `${CLAUDE_SKILL_DIR}/scripts/deck.py`, reine Standardbibliothek, kein Netz, schreibt nichts.
Ein Graph ist **ein Integer**: Bit `k` steht fuer das `k`-te Eckenpaar `(i<j)`.
Ecke loeschen = Bits maskieren und umnummerieren. Isomorphie = Minimum ueber alle
`n!` Bit-Permutationen. Es wird nirgends gerechnet, nur maskiert und permutiert.

```bash
python3 "${CLAUDE_SKILL_DIR}/scripts/deck.py" counts 7              # Graphen bis auf Isomorphie zaehlen
python3 "${CLAUDE_SKILL_DIR}/scripts/deck.py" deck 5 AB AC BD CE    # Kartenstapel eines konkreten Graphen
python3 "${CLAUDE_SKILL_DIR}/scripts/deck.py" verify 7              # beide Vermutungen erschoepfend pruefen
python3 "${CLAUDE_SKILL_DIR}/scripts/deck.py" lemma 7               # Kelly-Lemma nachrechnen
python3 "${CLAUDE_SKILL_DIR}/scripts/deck.py" rn 6                  # Rekonstruktionszahlen messen
```

**Achtung auf diesem Mac:** `oss-cad-suite` setzt `PYTHONHOME`. Wenn ein Aufruf mit
`ModuleNotFoundError: No module named 'encodings'` stirbt, davor `env -u PYTHONHOME`
setzen.

## Was gemessen wurde (09.10.2026, dieser Mac, nicht nachgeschlagen)

Erschoepfend, alle Graphen bis auf Isomorphie, `deck.py verify`:

| n | Graphen | Kelly (Multimenge) | Harary (Menge) | Laufzeit |
|---|---|---|---|---|
| 2 | 2 | **faellt** (bekannte Ausnahme) | **faellt** | 0.00 s |
| 3 | 4 | gilt | **faellt** (siehe oben) | 0.00 s |
| 4 | 11 | gilt | gilt | 0.00 s |
| 5 | 34 | gilt | gilt | 0.00 s |
| 6 | 156 | gilt | gilt | 0.06 s |
| 7 | 1 044 | gilt | gilt | 4.22 s |

Die Zeile `n=4` mit 11 Graphen ist genau die Folie "Evidenz: alle 11 Graphen mit
vier Ecken" — hier selbst erzeugt statt abgezeichnet.

**Kelly-Lemma** (`deck.py lemma 7`), an allen 1 044 Graphen mit 7 Ecken bestaetigt:
Eckenzahl und Kantenzahl liest man dem Stapel direkt ab, ohne irgendetwas zu
rekonstruieren. Jede Kante fehlt auf genau zwei Karten, also

```
|E(G)| = (Summe der Kantenzahlen aller Karten) / (n - 2)
```

**Rekonstruktionszahl** `rn(G)` = kleinste Anzahl Karten, die schon genuegt
(`deck.py rn`). Bollobas 1990: fast jeder Graph hat `rn = 3`. Gemessen:

| n | rn = 3 | Ausnahmen |
|---|---|---|
| 5 | 34 / 34 (100 %) | keine |
| 6 | 150 / 156 (96.2 %) | 4 Graphen mit rn=4, 2 mit rn=5 |
| 7 | 1 044 / 1 044 (100 %) | keine |

Die sechs Ausnahmen bei `n=6` sind **drei komplementaere Paare** — `rn` ist
invariant unter Komplementbildung:

| Paar | rn |
|---|---|
| `3K2` (perfektes Matching, 3 Kanten) ↔ `K2,2,2` (12 Kanten) | 4 |
| `K3,3` (9 Kanten, 3-regulaer) ↔ `2K3` (6 Kanten, 2-regulaer) | 5 |
| 7-Kanten-Graph ↔ sein 8-Kanten-Komplement | 4 |

Hohe Rekonstruktionszahl haengt an **Symmetrie**: die Ausreisser sind die
regulaeren und die hochsymmetrischen Graphen. Das ist der Hebel, an dem man
ansetzt, wenn man ein Gegenbeispiel suchen will — nicht bei den generischen.

## Der Stand der Forschung

| Was | Wer | Wann |
|---|---|---|
| Vermutung formuliert | Kelly / Ulam | 1957 |
| starke (Mengen-)Fassung | Harary | 1963/64 (Datierung: siehe quellen.md) |
| fast jeder Graph braucht nur 3 Karten | Bollobas, *Almost every graph has reconstruction number three* | 1990 |
| Planaritaet ist aus dem Stapel ablesbar | Bilinski, Kwon, Yu, *On the reconstruction of planar graphs* | 2007 |
| beide Vermutungen bis 13 Ecken per Rechner bestaetigt | McKay, *Reconstruction of Small Graphs and Digraphs* | 2022 |

Was aus dem Stapel schon bekannt ablesbar ist, ohne die Vermutung zu brauchen:
Eckenzahl, Kantenzahl, Gradfolge, Zusammenhang, Planaritaet, das charakteristische
Polynom. Bewiesen ist die Vermutung ausserdem fuer ganze Klassen — Baeume,
regulaere Graphen, disconnected Graphen, Ausserplanare. Der allgemeine Fall steht.

## Warum hier bei n=7 Schluss ist

`deck.py` kanonisiert ueber **alle** `n!` Permutationen und haelt eine Tabelle
ueber **alle** `2^(n(n-1)/2)` markierten Graphen. Fuer `n=8` sind das `2^28`
Eintraege — mehrere GB. Dass McKay 2022 bis 13 Ecken kam, ist deshalb keine
Fleissarbeit: es gibt ueber **50 Billionen** Graphen mit 13 Ecken. Was ein
ernsthafter Angriff braucht (nauty/geng, Invarianten-Vorfilter, Bahnzerlegung):
`references/grenzen.md`.

## Was diese Skill NICHT tut

- **Sie beweist nichts.** Erschoepfende Pruefung bis `n=7` ist Evidenz, kein Beweis.
  Ein einziger grosser Graph kann alles kippen, und genau das ist seit 1957 offen.
- Kein Isomorphietest fuer grosse Graphen — dafuer nauty.
- Keine gerichteten Graphen, keine Multigraphen, keine Hypergraphen.
  Fuer **Digraphen ist die Vermutung widerlegt** (Stockmeyer 1977) — das ist der
  wichtigste Grund, die Richtung ernst zu nehmen, in der man ein Gegenbeispiel
  suchen wuerde.
- Keine Hardware-Aussage. Alle Zahlen oben sind Software, lokal gerechnet.

## Offene Bruecke

Die Kernoperation ist "Maske streichen und umnummerieren" — kein Addierer, kein
Multiplizierer. Ob sich der Stapel-Vergleich als Maskenoperation in HEPHAISTO5
abbilden laesst, ist **ungeprueft**. Vor jeder Arbeit in diese Richtung erst die
Skill `one-hot-bitmasken` lesen; die Positions-Notation dort ist eine andere als
die Paar-Indizierung hier und darf nicht vermischt werden.

## Quellen

`references/quellen.md` — der Vortrag, die drei Arbeiten von den Folien, und was
davon gemessen und was zitiert ist.
