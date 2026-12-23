%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_21-40_23 (original name: 6_GDD_FULL/21-40/23.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/21-40/23
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ACD$; $AB \perp CO$; $OE = OA$; $B$, $G$, $A$ are
%            collinear; $E$, $G$, $C$ are collinear. Non-degeneracy: $A$, $C$, $D$ are not collinear, $C$,
%            $D$, $E$ are not collinear, $G \neq A$, \ldots (8 in all). Then $\angle[GA,GC] = \angle[DC,DE]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/21-40/23.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.493 s, urr 10.268 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.346 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.511 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.452 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.443 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.443 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.442 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            115.0 s / 32.1 s; 24 / 48 cores: 5.1 s / 1.1 s; tuned 24-strategy portfolio, 24 cores: 0.8 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   13 (   5 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, perpendicular, congruent, collinear, not_collinear, not_equal,
%                                      fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A C D O B M E F G; CIRCLE O A C D; LINE C O; ON_TLINE A B C O;
%            ON_CIRCLE B O A; ON_LINE M C O; ON_LINE M A B; ON_CIRCLE E O A; LINE C E; LINE C D;
%            ON_LINE F A B; ON_LINE F C D; ON_LINE G A B; ON_LINE G C E
%          : JGEX goal: SHOW: EQANGLE A G C C D E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 premises cut 16 -> 14.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 14 -> 12.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 12 -> 11.
fof(c_6_gdd_full_21_40_23,conjecture,
    ! [O,A,C,D,B,E,G] :
      ( ( circumcenter(O,A,C,D)
        & perpendicular(A,B,C,O)
        & congruent(O,E,O,A)
        & collinear(B,G,A)
        & collinear(E,G,C)
        & not_collinear(A,C,D)
        & not_collinear(C,D,E)
        & not_equal(G,A)
        & not_equal(G,C)
        & not_equal(A,B)
        & not_equal(C,O)
        & not_equal(D,C)
        & not_equal(D,E) )
     => ( fullAngle(G,A,G,C) = fullAngle(D,C,D,E) ) ) ).
