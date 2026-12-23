%------------------------------------------------------------------------------
% File     : 7_Book_00EE_11_tp (original name: 7_Book/00EE/11/tp.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/11/tp
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \parallel CD$; $E$ is the midpoint of $BD$; $F$ is the midpoint of $AC$; $F$,
%            $G$, $E$ are collinear; $C$, $G$, $B$ are collinear. Non-degeneracy: $A \neq B$, $C \neq D$,
%            $A \neq C$, \ldots (6 in all). Order and orientation: $E$ lies between $B$ and $D$ exactly when
%            $F$ lies between $A$ and $C$; \ldots (2 in all). Then $G$ is the midpoint of $BC$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/11/tp.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 6.65 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 8.250 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 7.386 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 5.735 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.816 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.459 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.460 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 14.1 s / 12.8 s; tuned 24-strategy portfolio, 24 cores: 1.9 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   13 (   5 main;    6 non-degeneracy;    2 order/orientation)
%            Predicates used         : parallel, midpoint, collinear, sameBetweenness, sameOrientation,
%                                      not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRAPEZOID A B C D; LINE D B; LINE A C; MIDPOINT E B D;
%            MIDPOINT F A C; LINE F E; ON_LINE G E F; ON_LINE G B C
%          : JGEX goal: SHOW: MIDPOINT G B C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameOrientation(A,B,C,C,F,G),
%            sameside(E,B,D,F,A,C)
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 23 -> 20. Cutting
%            premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 20 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 13.
fof(c_7_book_00ee_11_tp,conjecture,
    ! [A,B,C,D,E,F,G] :
      ( ( parallel(A,B,C,D)
        & midpoint(E,B,D)
        & midpoint(F,A,C)
        & collinear(F,G,E)
        & collinear(C,G,B)
        & sameBetweenness(B,E,D,A,F,C)
        & sameOrientation(B,C,D,B,G,E)
        & not_equal(A,B)
        & not_equal(C,D)
        & not_equal(A,C)
        & not_equal(A,F)
        & not_equal(E,F)
        & not_equal(C,G) )
     => ( midpoint(G,B,C) ) ) ).
