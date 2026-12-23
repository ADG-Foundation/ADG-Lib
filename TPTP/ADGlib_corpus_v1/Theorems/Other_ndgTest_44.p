%------------------------------------------------------------------------------
% File     : Other_ndgTest_44 (original name: Other/ndgTest/44.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/ndgTest/44
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $OD = OA$; $D$, $A1$, $C$ are collinear;
%            $A1A \perp BA$; $B$, $C1$, $A$ are collinear; $C1C \perp DC$. Non-degeneracy: $A$, $B$, $C$ are
%            not collinear, $A$, $C$, $A1$ are not collinear, $C1 \neq A$, \ldots (9 in all). Then
%            $DB \parallel A1C1$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/ndgTest/44.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 12.968 s, urr 95.778 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 2.660 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 2.84 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 12.899 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.019 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.112 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.119 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 1.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 20.1 s / 32.0 s; tuned 24-strategy portfolio, 24 cores: 6.8 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   15 (   6 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, collinear, perpendicular, not_collinear, not_equal,
%                                      parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O D A1 C1; CIRCLE O A B C; ON_CIRCLE D O A;
%            INTERSECTION_LT A1 C D A B A; INTERSECTION_LT C1 A B C D C
%          : JGEX goal: SHOW: PARALLEL D B A1 C1
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 2 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 premises cut 18 -> 17.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 17 -> 16.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 16 -> 13.
fof(other_ndgtest_44,conjecture,
    ! [O,A,B,C,D,A1,C1] :
      ( ( circumcenter(O,A,B,C)
        & congruent(O,D,O,A)
        & collinear(D,A1,C)
        & perpendicular(A1,A,B,A)
        & collinear(B,C1,A)
        & perpendicular(C1,C,D,C)
        & not_collinear(A,B,C)
        & not_collinear(A,C,A1)
        & not_equal(C1,A)
        & not_equal(A,B)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(C,C1)
        & not_equal(A1,A)
        & not_equal(A1,C1) )
     => ( parallel(D,B,A1,C1) ) ) ).
