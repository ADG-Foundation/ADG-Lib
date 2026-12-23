%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_01-20_07 (original name: 6_GDD_FULL/01-20/07.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/01-20/07
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $OD = OA$; $E$ is the foot of the perpendicular
%            from $D$ to $BC$; $F$ is the foot of the perpendicular from $D$ to $AC$; $G$ is the foot of the
%            perpendicular from $D$ to $AB$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $D$, $E$, $F$
%            are not collinear, $D$, $E$, $G$ are not collinear, \ldots (10 in all). Then $G$, $E$, $F$ are
%            collinear.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/01-20/07.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 37.782 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 10.113 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 11.841 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 11.897 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 5.014 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.629 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.681 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 106.9 s / 71.7 s; tuned 24-strategy portfolio, 24 cores: 14.2 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   15 (   5 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, foot, not_collinear, not_equal, collinear
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O D E F G; TRIANGLE A B C; CIRCLE O A B C; ON_CIRCLE D O A;
%            FOOT E D B C; FOOT F D A C; FOOT G D A B
%          : JGEX goal: SHOW: COLLINEAR E F G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-24 ground cut (Vampire with only the axioms of its proof): all 25 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 25 -> 15.
fof(c_6_gdd_full_01_20_07,conjecture,
    ! [O,A,B,C,D,E,F,G] :
      ( ( circumcenter(O,A,B,C)
        & congruent(O,D,O,A)
        & foot(E,D,B,C)
        & foot(F,D,A,C)
        & foot(G,D,A,B)
        & not_collinear(A,B,C)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_equal(E,B)
        & not_equal(A,B)
        & not_equal(B,G)
        & not_equal(A,C)
        & not_equal(C,F)
        & not_equal(B,C)
        & not_equal(C,E) )
     => ( collinear(G,E,F) ) ) ).
