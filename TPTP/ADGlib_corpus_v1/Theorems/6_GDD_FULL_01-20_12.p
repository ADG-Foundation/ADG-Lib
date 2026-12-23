%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_01-20_12 (original name: 6_GDD_FULL/01-20/12.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/01-20/12
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $BD \perp AC$; $OD = OA$; $C$, $E$, $A$ are
%            collinear; $D$, $E$, $B$ are collinear; $F$ is the midpoint of $BA$. Non-degeneracy: $A$, $B$,
%            $C$ are not collinear, $E \neq A$, $E \neq B$, \ldots (8 in all). Then $FE \perp CD$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/01-20/12.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 21.452 s, urr 124.478 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 4.408 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 13.212 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 8.17 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.938 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.702 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.816 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 12.1 s / 7.3 s; tuned 24-strategy portfolio, 24 cores: 8.6 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   6 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, perpendicular, congruent, collinear, midpoint, not_collinear,
%                                      not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O D E F; CIRCLE O A B C; LINE A C; ON_TLINE B D A C;
%            ON_CIRCLE D O A; ON_LINE E A C; ON_LINE E B D; LINE A B; LINE D C; MIDPOINT F B A; LINE E F
%          : JGEX goal: SHOW: PERPENDICULAR F E C D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-24 ground cut (Vampire with only the axioms of its proof): all 16 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 16 -> 13.
fof(c_6_gdd_full_01_20_12,conjecture,
    ! [O,A,B,C,D,E,F] :
      ( ( circumcenter(O,A,B,C)
        & perpendicular(B,D,A,C)
        & congruent(O,D,O,A)
        & collinear(C,E,A)
        & collinear(D,E,B)
        & midpoint(F,B,A)
        & not_collinear(A,B,C)
        & not_equal(E,A)
        & not_equal(E,B)
        & not_equal(A,C)
        & not_equal(A,F)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(F,E) )
     => ( perpendicular(F,E,C,D) ) ) ).
