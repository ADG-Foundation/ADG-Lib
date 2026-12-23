%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_21-40_38 (original name: 6_GDD_FULL/21-40/38.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/21-40/38
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DA \perp BC$; $O$ is the circumcenter of $ABC$; $OD1 = OA$; $D$, $D1$, $A$ are
%            collinear; $D1P \perp AC$; $C$, $P$, $B$ are collinear. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $C$, $D1$ are not collinear, $A \neq C$, \ldots (9 in all). Then
%            $\angle[AO,AD] = \angle[AC,AP]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/21-40/38.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 3.521 s, urr 127.217 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.888 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.703 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.694 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.545 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.586 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.891 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / 126.5 s; 24 / 48 cores: 11.2 s / 10.3 s; tuned 24-strategy portfolio, 24 cores: 1.4 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   15 (   6 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, circumcenter, congruent, collinear, not_collinear, not_equal,
%                                      fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D O D1 P; TRIANGLE A B C; FOOT D A B C; CIRCLE O A B C;
%            ON_CIRCLE D1 O A; ON_LINE D1 A D; ON_TLINE D1 P A C; ON_LINE P B C; LINE O A; LINE A P
%          : JGEX goal: SHOW: EQANGLE O A D C A P
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 2 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-24 ground cut (Vampire with only the axioms of its proof): all 19 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 19 -> 18.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 18 -> 14.
fof(c_6_gdd_full_21_40_38,conjecture,
    ! [D,A,B,C,O,D1,P] :
      ( ( perpendicular(D,A,B,C)
        & circumcenter(O,A,B,C)
        & congruent(O,D1,O,A)
        & collinear(D,D1,A)
        & perpendicular(D1,P,A,C)
        & collinear(C,P,B)
        & not_collinear(A,B,C)
        & not_collinear(A,C,D1)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,P)
        & not_equal(B,C)
        & not_equal(C,P)
        & not_equal(D1,P)
        & not_equal(A,O) )
     => ( fullAngle(A,O,A,D) = fullAngle(A,C,A,P) ) ) ).
