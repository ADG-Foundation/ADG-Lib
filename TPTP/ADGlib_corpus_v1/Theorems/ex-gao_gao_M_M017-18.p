%------------------------------------------------------------------------------
% File     : ex-gao_gao_M_M017-18 (original name: ex-gao/gao/M/M017-18.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/gao/M/M017-18
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $A$, $C$, $B$ are collinear; $AC = AB$; $AD = AB$; $AE = AB$; $F$ is the foot of the
%            perpendicular from $B$ to $DE$; $G$ is the foot of the perpendicular from $C$ to $DE$.
%            Non-degeneracy: $B$, $C$, $D$ are not collinear, $B$, $D$, $E$ are not collinear, $B \neq F$,
%            \ldots (5 in all). Order and orientation: $ADF$ and $AGE$ have the same orientation. Then
%            $FA = AG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/gao/M/M017-18.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 49.869 s, urr 39.242 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 28.514 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 20.492 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 23.558 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 198.225 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 205.214 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 211.407 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.8 s / 1.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 59.1 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   12 (   6 main;    5 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, congruent, sameOrientation, foot, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; ON_LINE C B A; ON_CIRCLE C A B; ON_CIRCLE D A B;
%            ON_CIRCLE E A B; FOOT F B D E; FOOT G C D E
%          : JGEX goal: SHOW: EQDISTANCE F A A G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-19: premises cut from 66 to 33, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 33 -> 30.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 30 -> 12.
fof(ex_gao_gao_m_m017_18,conjecture,
    ! [A,C,B,D,E,F,G] :
      ( ( collinear(A,C,B)
        & congruent(A,C,A,B)
        & congruent(A,D,A,B)
        & congruent(A,E,A,B)
        & sameOrientation(A,D,F,A,G,E)
        & foot(F,B,D,E)
        & foot(G,C,D,E)
        & not_collinear(B,C,D)
        & not_collinear(B,D,E)
        & not_equal(B,F)
        & not_equal(C,G)
        & not_equal(D,E) )
     => ( congruent(F,A,A,G) ) ) ).
