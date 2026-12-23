%------------------------------------------------------------------------------
% File     : Other_ndgTest_33 (original name: Other/ndgTest/33.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/ndgTest/33
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $OD = OA$; $B$, $I$, $A$ are collinear; $D$, $I$,
%            $C$ are collinear; $ED \perp DC$; $EA \perp BA$; $FC \perp DC$; $FB \perp BA$. Non-degeneracy:
%            $A$, $B$, $C$ are not collinear, $A$, $I$, $E$ are not collinear, $B$, $I$, $F$ are not
%            collinear, \ldots (15 in all). Then $\angle[IA,IE] = \angle[IF,IC]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/ndgTest/33.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 11.928 s, urr 159.331 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 11.776 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 12.437 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 16.037 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 5.642 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.396 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.142 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 13.7 s / 8.6 s; tuned 24-strategy portfolio, 24 cores: 7.5 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   23 (   8 main;   15 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, collinear, perpendicular, not_collinear, not_equal,
%                                      fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O D I E F; CIRCLE O A B C; ON_CIRCLE D O A;
%            INTERSECTION_LL I A B C D; INTERSECTION_TT E D D C A B A; INTERSECTION_TT F C D C B B A
%          : JGEX goal: SHOW: EQANGLE A I E F I C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 3 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : 2026-11-18: premises cut from 24 to 22, those a Vampire proof uses; the cut conjecture proved
%            again.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 22 -> 18.
fof(other_ndgtest_33,conjecture,
    ! [O,A,B,C,D,I,E,F] :
      ( ( circumcenter(O,A,B,C)
        & congruent(O,D,O,A)
        & collinear(B,I,A)
        & collinear(D,I,C)
        & perpendicular(E,D,D,C)
        & perpendicular(E,A,B,A)
        & perpendicular(F,C,D,C)
        & perpendicular(F,B,B,A)
        & not_collinear(A,B,C)
        & not_collinear(A,I,E)
        & not_collinear(B,I,F)
        & not_equal(I,C)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(C,D)
        & not_equal(C,F)
        & not_equal(D,I)
        & not_equal(D,E)
        & not_equal(E,A)
        & not_equal(F,B)
        & not_equal(I,A)
        & not_equal(I,E)
        & not_equal(I,F) )
     => ( fullAngle(I,A,I,E) = fullAngle(I,F,I,C) ) ) ).
