%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_61-80_61 (original name: 6_GDD_FULL/61-80/61.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/61-80/61
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the circumcenter of $ABC$; $E$ is the midpoint of $BA$; $E$, $F$, $D$ are
%            collinear; $C$, $G$, $B$ are collinear; $FG = FA$. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $G$ are not collinear, $A \neq E$, \ldots (4 in all). Order and orientation:
%            $ACG$ and $ADF$ have the same orientation. Then \texttt{similarTrianglesDirectly(A,D,F,A,C,G)}.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/61-80/61.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 20.933 s, urr 44.569 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 40.650 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 7.868 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 21.603 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.009 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.969 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.867 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.3 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 111.2 s / not proved; tuned 24-strategy portfolio, 24 cores: 34.5 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   10 (   5 main;    4 non-degeneracy;    1 order/orientation)
%            Predicates used         : circumcenter, midpoint, collinear, congruent, sameOrientation,
%                                      not_collinear, not_equal, similarTrianglesDirectly
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; CIRCLE D A B C; LINE A B; MIDPOINT E B A; LINE D E;
%            ON_LINE F D E; CIRCLE F A; LINE C B; ON_LINE G B C; ON_CIRCLE G F A; LINE G A
%          : JGEX goal: SHOW: SIM_TRIANGLE A D F A C G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 25 premises used.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 11 -> 10.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 25 -> 11.
fof(c_6_gdd_full_61_80_61,conjecture,
    ! [D,A,B,C,E,F,G] :
      ( ( circumcenter(D,A,B,C)
        & midpoint(E,B,A)
        & collinear(E,F,D)
        & collinear(C,G,B)
        & congruent(F,G,F,A)
        & sameOrientation(A,C,G,A,D,F)
        & not_collinear(A,B,C)
        & not_collinear(A,B,G)
        & not_equal(A,E)
        & not_equal(D,E) )
     => ( similarTrianglesDirectly(A,D,F,A,C,G) ) ) ).
