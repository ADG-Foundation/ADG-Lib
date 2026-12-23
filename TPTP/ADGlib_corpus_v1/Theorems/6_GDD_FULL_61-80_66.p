%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_61-80_66 (original name: 6_GDD_FULL/61-80/66.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/61-80/66
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AE \perp BC$; $D$, $E$, $C$ are collinear; $F$ is the midpoint of $AE$; $G$ is the
%            midpoint of $CB$; $D$ is the foot of the perpendicular from $C$ to $AB$. Non-degeneracy:
%            $D \neq A$, $D \neq F$, $D \neq G$, \ldots (9 in all). Then $DG \perp DF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/61-80/66.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 4.415 s, urr 74.151 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.613 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 4.238 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 4.907 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.005 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.362 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.360 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            181.8 s / not proved; 24 / 48 cores: 9.4 s / 3.0 s; tuned 24-strategy portfolio, 24 cores: 9.9 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   5 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, collinear, midpoint, foot, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRIANGLE A B C; FOOT D C A B; ON_TLINE A E B C;
%            ON_LINE E C D; LINE B E; MIDPOINT F A E; MIDPOINT G C B; LINE G D; LINE D F
%          : JGEX goal: SHOW: PERPENDICULAR D G D F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-24 ground cut (Vampire with only the axioms of its proof): all 17 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 17 -> 14.
fof(c_6_gdd_full_61_80_66,conjecture,
    ! [A,E,B,C,D,F,G] :
      ( ( perpendicular(A,E,B,C)
        & collinear(D,E,C)
        & midpoint(F,A,E)
        & midpoint(G,C,B)
        & foot(D,C,A,B)
        & not_equal(D,A)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(A,B)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(D,E)
        & not_equal(A,E)
        & not_equal(B,C) )
     => ( perpendicular(D,G,D,F) ) ) ).
