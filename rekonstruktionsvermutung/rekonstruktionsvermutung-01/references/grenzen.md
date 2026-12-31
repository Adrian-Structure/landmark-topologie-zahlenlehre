# Grenzen — warum bei n=7 Schluss ist und was n=8 kosten wuerde

## Was `deck.py` tut

Zwei Dinge wachsen:

1. **Markierte Graphen:** `2^(n(n-1)/2)`. Die Kanonisierungstabelle ist ein
   Array dieser Laenge.
2. **Permutationen:** `n!`. Jeder Isomorphie-Vertreter wird einmal durch alle
   geschickt (Bahnmarkierung), der Rest faellt dabei ab.

| n | markierte Graphen `2^(n(n-1)/2)` | n! | Graphen bis auf Iso | Tabelle (int-Array) |
|---|---|---|---|---|
| 5 | 1 024 | 120 | 34 | wenige KB |
| 6 | 32 768 | 720 | 156 | < 1 MB |
| 7 | 2 097 152 | 5 040 | 1 044 | ~ 60 MB |
| 8 | 268 435 456 | 40 320 | 12 346 | **mehrere GB** |
| 9 | 6.9 x 10^10 | 362 880 | 274 668 | aussichtslos |

Deshalb bricht das Skript bei `n > 7` mit einer Meldung ab, statt den Rechner
in den Swap zu fahren. Die Kosten liegen **nicht** bei der Anzahl der Graphen
bis auf Isomorphie (12 346 bei n=8 ist nichts), sondern bei der Tabelle ueber
alle markierten Graphen.

## Was n=8 bis n=10 brauchen wuerde

Der Engpass ist die Tabelle, nicht die Rechnung. Drei Hebel:

1. **Graphen direkt bis auf Isomorphie erzeugen**, statt alle markierten zu
   markieren: `geng` aus McKays *nauty*-Paket liefert genau die 12 346 Graphen
   mit 8 Ecken (und die 12 005 168 mit 10 Ecken) ohne Tabelle.
2. **Kanonische Form per nauty** statt Minimum ueber `n!` — nauty verfeinert
   Farbklassen und faellt nie auf die volle Permutationsgruppe zurueck.
3. **Invarianten-Vorfilter.** Zwei Graphen mit verschiedener Gradfolge oder
   verschiedenem charakteristischem Polynom koennen keinen gleichen Stapel haben.
   Nur innerhalb gleicher Invarianten-Klasse muss ueberhaupt verglichen werden.
   Nach Kelly-Lemma ist die Kantenzahl aus dem Stapel ablesbar — man vergleicht
   also ohnehin nur Graphen gleicher Eckenzahl UND gleicher Kantenzahl.

Mit diesen drei Hebeln ist n=10 eine Fleissaufgabe. **Bis 13 Ecken** ist das,
was McKay 2022 geschafft hat — bei ueber 50 Billionen Graphen mit 13 Ecken.
Weitz' Punkt im Vortrag: allein ein Programm zu schreiben, das vor dem Ende des
Universums fertig wird, ist dort schon die Leistung.

## Wenn jemand n=14,15,16 angehen will

Das ist die konkrete offene Aufgabe aus dem Vortrag — "vielleicht moechte jemand
das mit einem geeigneten Algorithmus auf 14, 15 oder 16 Ecken ausdehnen". Dafuer
reicht kein schnellerer Rechner, es braucht einen besseren Algorithmus. Ansatz-
punkte, bevor man anfaengt:

- Man muss **nicht** jeden Graphen rekonstruieren, sondern nur ausschliessen,
  dass zwei nicht-isomorphe denselben Stapel haben. Das ist ein Kollisionstest,
  kein Rekonstruktionsverfahren.
- Nach Kelly-Lemma sind Ecken- und Kantenzahl Stapel-Invarianten; der Suchraum
  zerfaellt damit sofort in `C(n,2)+1` unabhaengige Teile.
- Die Ausreisser mit hoher Rekonstruktionszahl sind die **symmetrischen**
  Graphen (bei n=6: perfektes Matching, K3,3, 2K3 und deren Komplemente).
  Wenn irgendwo ein Gegenbeispiel sitzt, dann dort — eine Suche, die zuerst die
  hochsymmetrischen Klassen abraeumt, liefert frueher eine Antwort als eine, die
  stur aufzaehlt.
