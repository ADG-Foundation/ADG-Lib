%------------------------------------------------------------------------------
% File     : ex-gao_gao_M_M010-32 (original name: ex-gao/gao/M/M010-32.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/gao/M/M010-32
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DA \parallel BC$; $DC \parallel AB$; $C$, $E$, $B$ are collinear; $D$, $F$, $A$ are
%            collinear; $FE \parallel AB$; $E$, $G$, $A$ are collinear; $F$, $G$, $B$ are collinear; $F$, $H$,
%            $C$ are collinear; $E$, $H$, $D$ are collinear. Non-degeneracy: $A \neq B$, $C \neq D$,
%            $E \neq F$, \ldots (8 in all). Order and orientation: $ABD$ and $BCD$ have the same orientation;
%            \ldots (4 in all). Then $HG \parallel DA$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/gao/M/M010-32.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 119.179 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 60.298 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 43.516 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 28.215 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 27.378 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 21.092 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 21.713 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 5.5 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   21 (   9 main;    8 non-degeneracy;    4 order/orientation)
%            Predicates used         : parallel, collinear, sameOrientation, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; ON_PLINE D A B C; ON_PLINE D C A B; ON_LINE E B C;
%            ON_LINE F A D; ON_PLINE F E A B; ON_LINE G A E; ON_LINE G B F; ON_LINE H C F; ON_LINE H D E
%          : JGEX goal: SHOW: PARALLEL H G D A
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 37 -> 36.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 36 -> 21.
fof(ex_gao_gao_m_m010_32,conjecture,
    ! [D,A,B,C,E,F,G,H] :
      ( ( parallel(D,A,B,C)
        & parallel(D,C,A,B)
        & collinear(C,E,B)
        & collinear(D,F,A)
        & parallel(F,E,A,B)
        & collinear(E,G,A)
        & collinear(F,G,B)
        & collinear(F,H,C)
        & collinear(E,H,D)
        & sameOrientation(A,B,D,B,C,D)
        & sameOrientation(A,B,E,A,E,F)
        & sameOrientation(A,F,G,B,G,E)
        & sameOrientation(C,D,H,E,H,F)
        & not_equal(A,B)
        & not_equal(C,D)
        & not_equal(E,F)
        & not_equal(G,H)
        & not_equal(B,C)
        & not_equal(A,D)
        & not_equal(B,F)
        & not_equal(C,F) )
     => ( parallel(H,G,D,A) ) ) ).
