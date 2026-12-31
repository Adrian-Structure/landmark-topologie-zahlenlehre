# Quellen — was gemessen und was zitiert ist

## Ausloeser

**Edmund Weitz (HAW Hamburg): "Science Slam: Die Rekonstruktionsvermutung"**
YouTube `-PKF5xWO_u8`, 10:20 min, veroeffentlicht 02.10.2026, HAW Research Days 2026.
Kanal: Weitz / HAW Hamburg. Ein Kurzvortrag ueber ein leicht erklaerbares
ungeloestes Problem der Graphentheorie — mit dem Nebenargument, dass Mathematik
Forschung ohne Drittmittel erlaubt: "Kreide und Papier".

Diese Skill ist **nicht** die Nacherzaehlung des Vortrags. Der Vortrag liefert die
Begriffe; alle Zahlen in `SKILL.md` sind mit `${CLAUDE_SKILL_DIR}/scripts/deck.py` selbst nachgerechnet.

## Die drei Arbeiten von den Folien

| Zitat auf der Folie | Aussage |
|---|---|
| Bilinski, Kwon, Yu: *On the reconstruction of planar graphs.* 2007 | Planaritaet ist aus dem Kartenstapel ablesbar. Weitz: Beweis ueber ca. zehn Seiten. |
| McKay: *Reconstruction of Small Graphs and Digraphs.* 2022 | Beide Vermutungen per Rechner fuer alle Graphen mit bis zu 13 Ecken bestaetigt. |
| Bollobas: *Almost every graph has reconstruction number three.* 1990 | Die Wahrscheinlichkeit, dass ein Graph mit n Ecken nicht rekonstruierbar ist, geht gegen 0 fuer n gegen unendlich; fuer fast alle Graphen genuegen drei Karten. |

Folienstand laut Vortrag: **September 2026**. Zahl auf der Folie: "mehr als
50 Billionen Graphen mit 13 Ecken" (deutsche Billion = 10^12; die exakte Zahl
liegt bei rund 5.05 x 10^13).

## Datierung der starken Fassung

Weitz' Folie nennt 1957 fuer die Rekonstruktionsvermutung und 1963 fuer die
starke Fassung. In der Literatur wird die Mengen-Fassung meist Harary
zugeschrieben, veroeffentlicht 1964 (*On the reconstruction of a graph from a
collection of subgraphs*, Prager Symposium). 1963 ist das Symposiumsjahr.
Beide Angaben sind vertretbar — **nicht stillschweigend auf eine festlegen**.

## Status der Belege

| Aussage | Belegart |
|---|---|
| Kelly gilt fuer n = 3..7, Harary fuer n = 4..7, erschoepfend | **selbst gerechnet** 09.10.2026, `deck.py verify` |
| Harary faellt bei n = 3 (K2+K1 gegen P3) | **selbst gerechnet**, Gegenbeispiel explizit ausgegeben |
| Kelly-Lemma an 1 044 Graphen mit 7 Ecken | **selbst gerechnet**, `deck.py lemma 7` |
| rn-Verteilung n = 5,6,7; die drei komplementaeren Ausnahmepaare bei n = 6 | **selbst gerechnet**, `deck.py rn` |
| Anzahl Graphen 1,2,4,11,34,156,1044 | **selbst gezaehlt**, `deck.py counts 7` |
| bis 13 Ecken bestaetigt; Planaritaet 2007; Bollobas 1990 | **zitiert** von den Folien, nicht nachgeprueft |
| Digraphen-Gegenbeispiele (Stockmeyer 1977) | **zitiert** aus dem Standardwissen, nicht nachgeprueft |

Keine dieser Aussagen ist eine Hardware-Messung. Die Ampel BOARD kommt hier
nirgends vor.
