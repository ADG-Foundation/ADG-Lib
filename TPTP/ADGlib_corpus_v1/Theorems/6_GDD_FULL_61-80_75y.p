%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_61-80_75y (original name: 6_GDD_FULL/61-80/75y.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/61-80/75y
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AD = AB$; $CD = CB$; $AF = AB$; $CG = CB$; $F$, $G$, $B$ are collinear; $F$, $H$,
%            $A$ are collinear; $G$, $H$, $C$ are collinear. Non-degeneracy: $B$, $D$, $F$ are not collinear,
%            $B$, $D$, $G$ are not collinear, $H \neq A$, \ldots (8 in all). Then
%            $\angle[DF,DG] = \angle[HA,HC]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/61-80/75y.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 6.044 s, urr 5.295 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.814 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.858 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.823 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.003 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.106 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.055 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 17.4 s / 10.0 s; tuned 24-strategy portfolio, 24 cores: 1.7 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   15 (   7 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; CIRCLE A B; CIRCLE C B; ON_CIRCLE D A B;
%            ON_CIRCLE D C B; LINE B D; MIDPOINT E D B; LINE A C; ON_CIRCLE F A B; LINE B F; ON_CIRCLE G C B;
%            ON_LINE G B F; LINE F D; LINE F A; LINE G C; ON_LINE H A F; ON_LINE H C G
%          : JGEX goal: SHOW: EQANGLE F D G A H C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-19: premises cut from 93 to 29, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 29 -> 22.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 22 -> 13.
fof(c_6_gdd_full_61_80_75y,conjecture,
    ! [A,D,B,C,F,G,H] :
      ( ( congruent(A,D,A,B)
        & congruent(C,D,C,B)
        & congruent(A,F,A,B)
        & congruent(C,G,C,B)
        & collinear(F,G,B)
        & collinear(F,H,A)
        & collinear(G,H,C)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_equal(H,A)
        & not_equal(H,C)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(D,F)
        & not_equal(D,G) )
     => ( fullAngle(D,F,D,G) = fullAngle(H,A,H,C) ) ) ).
