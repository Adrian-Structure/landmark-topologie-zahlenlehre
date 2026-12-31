#!/usr/bin/env python3
"""
deck.py — Kartenstapel (deck) eines Graphen und die Rekonstruktionsvermutung,
exakt nachgerechnet statt behauptet.

Reine Standardbibliothek. Keine Netzwerkzugriffe. Schreibt nichts auf Platte.

Darstellung: ein Graph auf n Ecken ist EIN Integer. Bit k steht fuer das
k-te Eckenpaar (i<j) in lexikographischer Ordnung. Ecke loeschen = die Bits
der betroffenen Paare streichen und die restlichen umnummerieren. Es wird
nirgends gerechnet, nur maskiert und permutiert.

Unterbefehle:
  counts  n      Anzahl der Graphen mit 1..n Ecken bis auf Isomorphie
  deck    n ...  Kartenstapel eines konkreten Graphen (Kantenliste)
  verify  n      beide Vermutungen fuer ALLE Graphen mit n Ecken pruefen
  rn      n      Rekonstruktionszahl-Verteilung (wie viele Karten reichen?)
  lemma   n      Kelly-Lemma: Ecken- und Kantenzahl aus dem Stapel ablesen
"""

import argparse
import sys
import time
from itertools import combinations, permutations


# ---------------------------------------------------------------- Grundlagen

def pair_index(n):
    """{(i,j): bitposition} fuer alle i<j, plus Anzahl der Bits."""
    idx = {}
    k = 0
    for i in range(n):
        for j in range(i + 1, n):
            idx[(i, j)] = k
            k += 1
    return idx, k


def remap(g, mp):
    """Bits von g gemaess Bit-Abbildung mp (Liste) umlegen."""
    h = 0
    while g:
        b = g & -g
        h |= 1 << mp[b.bit_length() - 1]
        g ^= b
    return h


def perm_maps(n):
    """Fuer jede Permutation der Ecken die induzierte Bit-Abbildung."""
    idx, m = pair_index(n)
    maps = []
    for p in permutations(range(n)):
        mp = [0] * m
        for (i, j), b in idx.items():
            a, c = p[i], p[j]
            if a > c:
                a, c = c, a
            mp[b] = idx[(a, c)]
        maps.append(mp)
    return maps, m


def canon_table(n):
    """
    canon[g] = Index des Isomorphie-Vertreters von g; reps = Vertreterliste.
    Baut die Tabelle per Bahnmarkierung: jeder Vertreter wird genau einmal
    durch alle n! Permutationen geschickt, der Rest faellt dabei ab.
    """
    if n <= 1:
        return [0], [0], 0
    maps, m = perm_maps(n)
    canon = [-1] * (1 << m)
    reps = []
    for g in range(1 << m):
        if canon[g] >= 0:
            continue
        r = len(reps)
        reps.append(g)
        for mp in maps:
            canon[remap(g, mp)] = r
    return canon, reps, m


def delete_maps(n):
    """Fuer jede Ecke v: Bit-Abbildung von G (n Ecken) nach G-v (n-1 Ecken)."""
    idx_n, _ = pair_index(n)
    idx_m, _ = pair_index(n - 1)
    out = []
    for v in range(n):
        relabel = {}
        k = 0
        for u in range(n):
            if u != v:
                relabel[u] = k
                k += 1
        mp = {}
        for (i, j), b in idx_n.items():
            if i == v or j == v:
                continue
            mp[b] = idx_m[(relabel[i], relabel[j])]
        out.append(mp)
    return out


def card(g, mp):
    """Eine Karte: G minus eine Ecke, als Integer ueber n-1 Ecken."""
    h = 0
    while g:
        b = g & -g
        t = mp.get(b.bit_length() - 1)
        if t is not None:
            h |= 1 << t
        g ^= b
    return h


def edges_of(g, n):
    idx, _ = pair_index(n)
    return [(i, j) for (i, j), b in sorted(idx.items(), key=lambda kv: kv[1])
            if g >> b & 1]


def describe(g, n):
    e = edges_of(g, n)
    deg = [0] * n
    for i, j in e:
        deg[i] += 1
        deg[j] += 1
    names = "ABCDEFGHIJ"
    es = " ".join(names[i] + names[j] for i, j in e) or "(keine Kante)"
    return f"{n} Ecken, {len(e)} Kanten, Grade {sorted(deg, reverse=True)}: {es}"


# ------------------------------------------------------------------ Stapel

def all_decks(n):
    """
    Liefert (reps_n, decks, canon_m, reps_m, m_count).
    decks[i] = sortiertes Tupel der Karten-IDs (Multimenge) fuer reps_n[i].
    """
    canon_m, reps_m, _ = canon_table(n - 1)
    _, reps_n, _ = canon_table(n)
    dmaps = delete_maps(n)
    decks = []
    for g in reps_n:
        decks.append(tuple(sorted(canon_m[card(g, mp)] for mp in dmaps)))
    return reps_n, decks, canon_m, reps_m


# --------------------------------------------------------------- Befehle

def cmd_counts(args):
    print("Graphen bis auf Isomorphie (selbst nachgezaehlt, nicht nachgeschlagen)")
    print(f"{'n':>3}  {'Anzahl':>14}  {'Zeit':>8}")
    for n in range(1, args.n + 1):
        t0 = time.time()
        _, reps, _ = canon_table(n)
        print(f"{n:>3}  {len(reps):>14,}  {time.time() - t0:>7.2f}s")


def cmd_deck(args):
    n = args.n
    idx, _ = pair_index(n)
    g = 0
    for spec in args.edges:
        a, b = spec.replace("-", "").replace(",", "").strip().upper()[:2]
        i, j = ord(a) - 65, ord(b) - 65
        if i > j:
            i, j = j, i
        if not (0 <= i < j < n):
            sys.exit(f"Kante {spec} passt nicht zu n={n}")
        g |= 1 << idx[(i, j)]
    canon_m, reps_m, _ = canon_table(n - 1)
    print("Graph: " + describe(g, n))
    print("\nKartenstapel (eine Karte je geloeschter Ecke):")
    cards = []
    for v, mp in enumerate(delete_maps(n)):
        c = canon_m[card(g, mp)]
        cards.append(c)
        print(f"  ohne {'ABCDEFGHIJ'[v]}: " + describe(reps_m[c], n - 1))
    print(f"\nMultimengen-Stapel (Karten-IDs): {tuple(sorted(cards))}")
    print(f"Mengen-Stapel   (Karten-IDs): {tuple(sorted(set(cards)))}")


def cmd_lemma(args):
    """Kelly-Lemma: was der Stapel ohne jede Rekonstruktion schon verraet."""
    n = args.n
    reps_n, decks, canon_m, reps_m = all_decks(n)
    print(f"Kelly-Lemma an allen {len(reps_n)} Graphen mit {n} Ecken geprueft:")
    bad_v = bad_e = 0
    for g, d in zip(reps_n, decks):
        # Eckenzahl: eine Karte hat n-1 Ecken -> n folgt sofort.
        # Kantenzahl: jede Kante fehlt auf genau 2 der n Karten,
        #             also |E| = (Summe der Kartenkanten) / (n-2).
        tot = sum(bin(reps_m[c]).count("1") for c in d)
        if n > 2:
            if tot % (n - 2) or tot // (n - 2) != bin(g).count("1"):
                bad_e += 1
        if len(d) != n:
            bad_v += 1
    print(f"  Eckenzahl  aus dem Stapel ablesbar: {len(reps_n) - bad_v}/{len(reps_n)}")
    if n > 2:
        print(f"  Kantenzahl aus dem Stapel ablesbar: {len(reps_n) - bad_e}/{len(reps_n)}"
              f"   (Formel |E| = Summe der Kartenkanten / (n-2))")
    else:
        print("  Kantenzahl: Formel braucht n>2.")


def cmd_verify(args):
    n = args.n
    t0 = time.time()
    reps_n, decks, canon_m, reps_m = all_decks(n)
    N = len(reps_n)

    def collide(keyfun, label):
        buckets = {}
        for i, d in enumerate(decks):
            buckets.setdefault(keyfun(d), []).append(i)
        bad = [v for v in buckets.values() if len(v) > 1]
        print(f"\n{label}")
        print(f"  verschiedene Stapel: {len(buckets):,} von {N:,} Graphen")
        if not bad:
            print(f"  -> KEINE Kollision. Vermutung gilt fuer n={n}.")
        else:
            print(f"  -> {len(bad)} Kollision(en) — Vermutung FAELLT fuer n={n}:")
            for v in bad:
                print("     ---")
                for i in v:
                    print("     " + describe(reps_n[i], n))
        return bad

    print(f"Alle {N:,} Graphen mit {n} Ecken (bis auf Isomorphie), "
          f"Karten aus {len(reps_m):,} Graphen mit {n-1} Ecken.")
    collide(lambda d: d, "Rekonstruktionsvermutung (Multimengen-Stapel, Kelly 1957, gilt ab n>=3)")
    collide(lambda d: tuple(sorted(set(d))),
            "Starke Rekonstruktionsvermutung (Mengen-Stapel, Harary 1963/64, gilt erst ab n>=4)")
    print(f"\nLaufzeit {time.time() - t0:.2f}s")
    if n <= 2:
        print("Hinweis: beide Vermutungen setzen n>=3 voraus — n=2 ist die "
              "bekannte Ausnahme und muss hier scheitern.")


def cmd_rn(args):
    """
    Rekonstruktionszahl rn(G): kleinstes k, so dass IRGENDEINE Auswahl von
    k Karten aus dem Stapel von G zu keinem anderen Graphen mit n Ecken passt.
    Bollobas 1990: fast jeder Graph hat rn(G) = 3.
    """
    n = args.n
    t0 = time.time()
    reps_n, decks, canon_m, reps_m = all_decks(n)
    N = len(reps_n)
    rn = [None] * N
    offen = set(range(N))
    for k in range(1, n + 1):
        if not offen:
            break
        zaehler = {}
        for i, d in enumerate(decks):
            for sub in set(combinations(d, k)):
                zaehler[sub] = zaehler.get(sub, 0) + 1
        for i in list(offen):
            for sub in set(combinations(decks[i], k)):
                if zaehler[sub] == 1:
                    rn[i] = k
                    offen.discard(i)
                    break
    print(f"Rekonstruktionszahl aller {N:,} Graphen mit {n} Ecken:")
    vert = {}
    for r in rn:
        vert[r] = vert.get(r, 0) + 1
    for k in sorted(vert, key=lambda x: (x is None, x)):
        anteil = 100.0 * vert[k] / N
        name = f"rn = {k}" if k is not None else "rn nicht bestimmbar"
        print(f"  {name:>22}: {vert[k]:>7,}  ({anteil:5.1f} %)")
    drei = sum(v for k, v in vert.items() if k is not None and k <= 3)
    print(f"\n  hoechstens 3 Karten genuegen: {drei:,}/{N:,} "
          f"({100.0*drei/N:.1f} %)")
    print(f"Laufzeit {time.time() - t0:.2f}s")


def main():
    p = argparse.ArgumentParser(description=__doc__,
                                formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = p.add_subparsers(dest="cmd", required=True)

    a = sub.add_parser("counts", help="Anzahl Graphen bis auf Isomorphie")
    a.add_argument("n", type=int)
    a.set_defaults(func=cmd_counts)

    a = sub.add_parser("deck", help="Kartenstapel eines konkreten Graphen")
    a.add_argument("n", type=int)
    a.add_argument("edges", nargs="*", help="Kanten wie AB CD BE")
    a.set_defaults(func=cmd_deck)

    a = sub.add_parser("verify", help="beide Vermutungen fuer alle Graphen mit n Ecken")
    a.add_argument("n", type=int)
    a.set_defaults(func=cmd_verify)

    a = sub.add_parser("rn", help="Rekonstruktionszahl-Verteilung")
    a.add_argument("n", type=int)
    a.set_defaults(func=cmd_rn)

    a = sub.add_parser("lemma", help="Kelly-Lemma: Ecken/Kanten aus dem Stapel")
    a.add_argument("n", type=int)
    a.set_defaults(func=cmd_lemma)

    args = p.parse_args()
    if args.n > 7:
        sys.exit("n>7 kann diese Implementierung nicht: fuer n=8 braeuchte die "
                 "Kanonisierungstabelle 2^28 Eintraege (mehrere GB). "
                 "Warum und was es dafuer braucht: references/grenzen.md")
    args.func(args)


if __name__ == "__main__":
    main()
