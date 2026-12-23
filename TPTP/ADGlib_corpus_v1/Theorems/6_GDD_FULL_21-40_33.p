%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_21-40_33 (original name: 6_GDD_FULL/21-40/33.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/21-40/33
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $OD = OA$; $B$, $I$, $A$ are collinear; $D$, $I$,
%            $C$ are collinear; $DE \perp CD$; $AE \perp AB$; $CF \perp CD$; $BF \perp AB$. Non-degeneracy:
%            $A$, $B$, $C$ are not collinear, $A$, $I$, $E$ are not collinear, $C$, $I$, $F$ are not
%            collinear, \ldots (16 in all). Then $\angle[IA,IE] = \angle[IF,IC]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/21-40/33.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 12.481 s, urr 204.902 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.586 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 10.223 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 15.943 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 4.003 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.127 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.384 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 70.5 s / 52.4 s; tuned 24-strategy portfolio, 24 cores: 7.9 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   24 (   8 main;   16 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, collinear, perpendicular, not_collinear, not_equal,
%                                      fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O D I E F; CIRCLE O A B C; ON_CIRCLE D O A; LINE D C; LINE A B;
%            ON_LINE I A B; ON_LINE I C D; ON_TLINE D E C D; ON_TLINE A E A B; ON_TLINE C F C D;
%            ON_TLINE B F A B
%          : JGEX goal: SHOW: EQANGLE A I E F I C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 2 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : 2026-11-18: premises cut from 25 to 22, those a Vampire proof uses; the cut conjecture proved
%            again.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 22 -> 18.
fof(c_6_gdd_full_21_40_33,conjecture,
    ! [O,A,B,C,D,I,E,F] :
      ( ( circumcenter(O,A,B,C)
        & congruent(O,D,O,A)
        & collinear(B,I,A)
        & collinear(D,I,C)
        & perpendicular(D,E,C,D)
        & perpendicular(A,E,A,B)
        & perpendicular(C,F,C,D)
        & perpendicular(B,F,A,B)
        & not_collinear(A,B,C)
        & not_collinear(A,I,E)
        & not_collinear(C,I,F)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,I)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(D,I)
        & not_equal(D,E)
        & not_equal(A,E)
        & not_equal(C,F)
        & not_equal(I,A)
        & not_equal(I,E)
        & not_equal(I,F)
        & not_equal(I,C) )
     => ( fullAngle(I,A,I,E) = fullAngle(I,F,I,C) ) ) ).
