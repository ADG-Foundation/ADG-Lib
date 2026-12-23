%------------------------------------------------------------------------------
% File     : ex-gao_ex160_007 (original name: ex-gao/ex160/007.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/007
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \parallel CD$; $AD \parallel BC$; $AD = BC$; $B$, $E$, $A$ are collinear;
%            $EF \parallel AD$; $D$, $F$, $C$ are collinear; $F$, $G$, $A$ are collinear; $E$, $G$, $D$ are
%            collinear; $F$, $H$, $B$ are collinear; $E$, $H$, $C$ are collinear. Non-degeneracy: $A$, $D$,
%            $G$ are not collinear, $B$, $C$, $H$ are not collinear, $C$, $F$, $H$ are not collinear, \ldots
%            (16 in all). Then $GH \parallel AB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/007.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 237.826 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 45.502 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 43.236 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 27.615 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 7.680 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 14.933 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 14.671 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            165.1 s / not proved; 24 / 48 cores: 14.6 s / 7.1 s; tuned 24-strategy portfolio, 24 cores: 4.8 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   26 (  10 main;   16 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, congruent, collinear, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; PARALLELOGRAM A B C D; ON_LINE E A B;
%            ON_PLINE E F A D; ON_LINE F C D; LINE A F; LINE F B; LINE D E; LINE E C; ON_LINE G A F;
%            ON_LINE G D E; ON_LINE H B F; ON_LINE H C E; LINE G H
%          : JGEX goal: SHOW: PARALLEL G H A B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 93 -> 38.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 38 -> 36.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 36 -> 26.
fof(ex_gao_ex160_007,conjecture,
    ! [A,B,C,D,E,F,G,H] :
      ( ( parallel(A,B,C,D)
        & parallel(A,D,B,C)
        & congruent(A,D,B,C)
        & collinear(B,E,A)
        & parallel(E,F,A,D)
        & collinear(D,F,C)
        & collinear(F,G,A)
        & collinear(E,G,D)
        & collinear(F,H,B)
        & collinear(E,H,C)
        & not_collinear(A,D,G)
        & not_collinear(B,C,H)
        & not_collinear(C,F,H)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(E,H)
        & not_equal(F,G)
        & not_equal(G,H) )
     => ( parallel(G,H,A,B) ) ) ).
