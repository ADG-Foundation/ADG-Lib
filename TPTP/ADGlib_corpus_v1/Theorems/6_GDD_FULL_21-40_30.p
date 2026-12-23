%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_21-40_30 (original name: 6_GDD_FULL/21-40/30.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/21-40/30
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $D$ is the foot of the perpendicular from $C$ to
%            $AB$; $E$ is the foot of the perpendicular from $B$ to $AC$. Non-degeneracy: $A$, $B$, $C$ are
%            not collinear, $A \neq B$, $A \neq C$, \ldots (9 in all). Then $AO \perp DE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/21-40/30.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 10.411 s, urr 29.866 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.709 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.249 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 2.898 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.107 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.160 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.992 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 12.0 s / 7.5 s; tuned 24-strategy portfolio, 24 cores: 2.5 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   12 (   3 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, foot, not_collinear, not_equal, perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O D E; TRIANGLE A B C; CIRCUMCENTER O A B C; FOOT D C A B;
%            FOOT E B A C
%          : JGEX goal: SHOW: PERPENDICULAR A O D E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 16 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 16 -> 15.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 15 -> 11.
fof(c_6_gdd_full_21_40_30,conjecture,
    ! [O,A,B,C,D,E] :
      ( ( circumcenter(O,A,B,C)
        & foot(D,C,A,B)
        & foot(E,B,A,C)
        & not_collinear(A,B,C)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,E)
        & not_equal(C,D)
        & not_equal(D,E)
        & not_equal(A,O) )
     => ( perpendicular(A,O,D,E) ) ) ).
