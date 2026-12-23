%------------------------------------------------------------------------------
% File     : ex-gao_gao_C_C111 (original name: ex-gao/gao/C/C111.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/gao/C/C111
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DC \parallel AB$; $D$, $E$, $A$ are collinear; $C$, $F$, $A$ are collinear;
%            $FE \parallel AB$; $D$, $G$, $B$ are collinear; $F$, $G$, $E$ are collinear; $C$, $H$, $B$ are
%            collinear; $F$, $H$, $E$ are collinear. Non-degeneracy: $D$, $F$, $G$ are not collinear,
%            $A \neq B$, $C \neq D$, \ldots (5 in all). Order and orientation: $ACD$ and $AFE$ have the same
%            orientation; \ldots (2 in all). Then $EF = GH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/gao/C/C111.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 484.073 s, urr 763.226 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 34.476 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 34.6 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 25.524 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 13.692 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 21.869 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 19.405 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 95.9 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   15 (   8 main;    5 non-degeneracy;    2 order/orientation)
%            Predicates used         : parallel, collinear, sameOrientation, not_collinear, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; ON_PLINE D C A B; ON_LINE E A D; ON_LINE F A C;
%            ON_PLINE F E A B; ON_LINE G B D; ON_LINE G E F; ON_LINE H B C; ON_LINE H E F
%          : JGEX goal: SHOW: EQDISTANCE E F G H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-19: premises cut from 86 to 33, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 33 -> 31.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 31 -> 30.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 30 -> 15.
fof(ex_gao_gao_c_c111,conjecture,
    ! [D,C,A,B,E,F,G,H] :
      ( ( parallel(D,C,A,B)
        & collinear(D,E,A)
        & collinear(C,F,A)
        & parallel(F,E,A,B)
        & collinear(D,G,B)
        & collinear(F,G,E)
        & collinear(C,H,B)
        & collinear(F,H,E)
        & sameOrientation(A,C,D,A,F,E)
        & sameOrientation(B,C,D,B,H,G)
        & not_collinear(D,F,G)
        & not_equal(A,B)
        & not_equal(C,D)
        & not_equal(C,F)
        & not_equal(E,F) )
     => ( congruent(E,F,G,H) ) ) ).
