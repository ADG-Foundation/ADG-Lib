%------------------------------------------------------------------------------
% File     : 7_Book_00EE_10_E073-18 (original name: 7_Book/00EE/10/E073-18.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/10/E073-18
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \parallel CD$; $AD \parallel BC$; $D$, $E$, $B$ are collinear; $F$, $H$, $E$ are
%            collinear; $D$, $H$, $C$ are collinear; $G$, $I$, $E$ are collinear; $D$, $I$, $A$ are collinear;
%            $F$ is the foot of the perpendicular from $E$ to $AB$; $G$ is the foot of the perpendicular from
%            $E$ to $BC$. Non-degeneracy: $B$, $E$, $F$ are not collinear, $D$, $E$, $H$ are not collinear,
%            $G \neq B$, \ldots (12 in all). Then $HI \parallel GF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/10/E073-18.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 37.366 s, urr 448.608 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 8.972 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 4.432 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 4.383 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.614 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.020 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.959 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 1.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 36.8 s / 32.6 s; tuned 24-strategy portfolio, 24 cores: 25.0 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   21 (   9 main;   12 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, collinear, foot, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; PARALLELOGRAM A B C D; ON_LINE E B D; FOOT F E A B;
%            FOOT G E B C; ON_LINE H E F; ON_LINE H C D; ON_LINE I E G; ON_LINE I A D
%          : JGEX goal: SHOW: PARALLEL H I G F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 124 -> 34. Cutting premises makes the conjecture stronger.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 34 -> 32.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 32 -> 21.
fof(c_7_book_00ee_10_e073_18_needed_axioms,conjecture,
    ! [A,B,C,D,E,F,H,G,I] :
      ( ( parallel(A,B,C,D)
        & parallel(A,D,B,C)
        & collinear(D,E,B)
        & collinear(F,H,E)
        & collinear(D,H,C)
        & collinear(G,I,E)
        & collinear(D,I,A)
        & foot(F,E,A,B)
        & foot(G,E,B,C)
        & not_collinear(B,E,F)
        & not_collinear(D,E,H)
        & not_equal(G,B)
        & not_equal(I,E)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(D,I)
        & not_equal(E,G)
        & not_equal(F,G)
        & not_equal(H,I) )
     => ( parallel(H,I,G,F) ) ) ).
