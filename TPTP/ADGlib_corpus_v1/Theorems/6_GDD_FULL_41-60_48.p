%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_41-60_48 (original name: 6_GDD_FULL/41-60/48.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/41-60/48
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $OD = OA$; $C$, $E$, $A$ are collinear; $D$, $E$,
%            $B$ are collinear; $I$ is the circumcenter of $ABE$. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $E$ are not collinear, $B \neq D$, \ldots (5 in all). Then $IE \perp CD$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/41-60/48.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 1.197 s, urr 59.466 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.936 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.107 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.121 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.595 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.493 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.544 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 1.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 18.9 s / 6.1 s; tuned 24-strategy portfolio, 24 cores: 6.4 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   10 (   5 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, collinear, not_collinear, not_equal, perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O D E I; CIRCLE O A B C; ON_CIRCLE D O A; LINE A D; LINE D C;
%            LINE C B; LINE B A; LINE A C; LINE D B; ON_LINE E A C; ON_LINE E B D; CIRCLE I A B E; LINE E I
%          : JGEX goal: SHOW: PERPENDICULAR I E C D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 3 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 16 -> 14.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 14 -> 9.
fof(c_6_gdd_full_41_60_48,conjecture,
    ! [O,A,B,C,D,E,I] :
      ( ( circumcenter(O,A,B,C)
        & congruent(O,D,O,A)
        & collinear(C,E,A)
        & collinear(D,E,B)
        & circumcenter(I,A,B,E)
        & not_collinear(A,B,C)
        & not_collinear(A,B,E)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(I,E) )
     => ( perpendicular(I,E,C,D) ) ) ).
