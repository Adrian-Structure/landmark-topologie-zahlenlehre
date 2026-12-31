# Pruefregister der Riemann-Kette — drei Spalten, Stand 09.10.2026

Anlass: ein ChatGPT-Text (09.10.), der Robertos August-Gegenproben zusammenfasst. Die Zahlen darin wurden hier
**an Robertos eigenen Dateien** nachgeschlagen — nicht nachgerechnet. Drei Spalten wie im Pruefregister-Grundsatz:
BESTAETIGT (steht unter Gegenprobe) · GEFALLEN (von Roberto selbst falsifiziert) · QUARANTAENE (neu, ungeprueft).

## BESTAETIGT — bleibt, weil es exakt ist oder die Kontrolle ueberlebt hat

| Aussage | Beleg |
|---|---|
| ω₁ + ω₂ + ω₃ = 1 (Normierung, kein Messergebnis) | Glossar A5:470 |
| q_A = ω₁i + ω₂j + ω₃k; ΔQ = ½ − \|q_A\|² = 0,001262010035882 | K05, BEFUND_ijreal_schatten, quat_dual.py |
| S₄ = 216 = 6³ ist der einzige Schnitt S_n = 6ⁿ⁻¹ (Satz mit Beweis) | K18:369–416 |
| **8πω₁ + ε = 14,134725141734704 = γ₁** bis 8,9·10⁻¹⁵ | `EIGEN/_KOMPRESSION_2026-09-26/02_GEGENRECHNUNG_Anna_2026-09-26.md`, `KANON_NACHRECHNEN.md` |
| Phase nicht vor der Interferenz normieren (Normoperator phasenblind) | `BEFUND_zu_frueh_den_betrag_nehmen.md` (08.10.) |
| Kelly-Rueckrechnung D₅ aus fuenf 24-Zellen; Bruch bei 3D | `BEFUND_5D_aus_4D_rekonstruiert.md` (09.10.) |

## GEFALLEN — von Roberto selbst aussortiert; nie wieder als Beweisbaustein

| Aussage | Warum gefallen | Beleg |
|---|---|---|
| **α_opt ≈ ω₁** („also Struktur") | Fit degeneriert; mit freiem Vorfaktor α ≈ 0,8085; Vorfaktor-Kurve c = 12 → 0,581, 14,0916 → 0,566, 16 → 0,556 — der Adrian-Punkt liegt auf einer glatten Kurve, kein isolierter Treffer | `PAPER-06e Kipppunkt/LAUF_2026-08-28_omega_1e5.txt`, `PAPER-11c α_opt — der fehlende Fehlerbalken/`, `_KOMPRESSION/KANON_ZAHLEN.md` |
| alte Potenzform 8πω₁nᵅ + ε·ln(nΛ) | bei n = 1: 14,36509648 statt γ₁ = 14,13472514 | `PAPER-11d Die verlorene Formel/LAUF_2026-08-28.txt`, `LAUF_NACHRECHNUNG_Anna_2026-09-26.txt` |
| ω-Signal im Lambert-W-Residuum (β ≈ −0,5404 ≈ −(ω₁−2ω₃) = −0,540588) | Bootstrap [−0,865, −0,060]; bei positivem festem Vorfaktor kollabiert β auf ≈ 0 — „kein robustes ω-Struktursignal" | `PAPER-11c/LAUF_NACHRECHNUNG_Anna_2026-09-26.txt`, `PSI2_E3_Negativkontrolle_Konstanten_2026-08-29.md`, `PSI2_GESAMTERGEBNIS_2026-08-29.md` |
| C(σ) = ‖T‖_F als Defektmass; Theta-Reziprozitaet als Defektmass; H_M(s) mit freien Koeffizienten | Kontrolllauf: Zufallskoeffizienten ergeben dieselbe Monotonie (6/6); phasenblind; Tiefpunkt 14,443 ≠ 14,1347 | `BEFUND_zu_frueh_den_betrag_nehmen.md` |
| 2,5·ω₃·360° = 9,045° als Schlupfwinkel | „Entwurf vom 29. August; gefallen" | K05, Tabelle „Ein Name, mehrere Groessen" |

## Nachtrag 09.10. abends — HEPHAISTOS hat beide Quarantaene-Punkte beantwortet (`ANTWORT_die_neun_grad_ist_entschieden.md`)
- **Gram-Identitaet √det G = cos(πω₃/2): BESTAETIGT [A]**, seit 08.10. im Bestand, Differenz 0,0 auf 20 Stellen; zugleich
  der Bodenschatten der Schlupf-Helix eine Viertelperiode vor σ = ½ (Re S(¼)). Praezisierung: 1 − det G = 0,000249 ist das
  Gram-Defizit, 1 − √det G = 0,000125 der Volumenverlust — Faktor 2.
- **Nenner ln(nΛ)/ln Λ: [B], lokal** — n = 1 auf 7,9·10⁻¹⁶, n = 2…6 Fehler 1–4 %. „Lokal gut bis n ≤ 10, global unmoeglich."
- **Die 9 Grad = ω₃·90° = 0,90450643360761°**, Verzugswinkel im Viertelkreis, stand-invariant (nur ω₃). Getrennt davon
  0,8154° (K05, halber Quaternion-Drehwinkel, standabhaengig). 9,045° gefallen; 8,9°/81,1° ist die Phase einer Nullstelle.

## QUARANTAENE (Stand vor dem Nachtrag) — im ChatGPT-Text vom 09.10., in Robertos Dateien damals NICHT gefunden

| Aussage | Status |
|---|---|
| „korrigierte Shell-Normierung" γₙ = 8πω₁nᵅ + ε·**ln(nΛ)/ln Λ** | Nenner ln(nΛ)/ln Λ nirgends im Bestand (gegrept: EIGEN, Arbeitsordner, Buch). Algebraisch trivial richtig bei n = 1 (Quotient = 1 → γ₁ = 8πω₁ + ε); ob die Form fuer n ≥ 2 traegt: **ungeprueft** |
| „Gram-Identitaet" √det G = cos(πω₃/2) | nirgends im Bestand. Wenn G die Gram-Matrix zweier Achsen ist, heisst das: Winkel = 90° − 90°·ω₃ = **89,0955°** — genau der Kippwinkel aus `zell24_verzogen.py` (0,9045°), aber **nicht** der Quaternion-Kippwinkel aus K05 (0,8154°). Zwei verschiedene Neigungen. **Roberto fragen** — das ist seine 9-Grad-Frage |
| „Den alten Potenzexponenten duerfen wir nicht als Beweisbaustein verwenden" | richtig — und steht so schon in PAPER-11c/11d; nichts Neues |

## Der Satz, der bleibt (ChatGPT, zutreffend; Roberto hat ihn im August selbst gelebt)
Ein RH-Argument darf nur auf dem beruhen, was unter Gegenprobe invariant bleibt: Symmetrie, exakte Identitaeten,
Phasenstruktur, kombinatorische Invarianz, und eine echte Verbindung zu ξ(s) oder zur Theta/Mellin-Darstellung.
„α ≈ ω₁, also Struktur" ist gefallen. Wer darauf zurueckläuft, hat dieses Register nicht gelesen.
