%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_81-109_85 (original name: 6_GDD_FULL/81-109/85.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/81-109/85
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the circumcenter of $ABC$; $\angle[AB,AE] = \angle[AE,AC]$; $FA = FE$; $D$,
%            $F$, $A$ are collinear. Non-degeneracy: $A$, $B$, $C$ are not collinear, $F \neq A$, $A \neq E$,
%            \ldots (7 in all). Then $EF \perp BC$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/81-109/85.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 4.403 s, urr 6.393 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 2.835 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 3.068 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 2.843 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.174 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.179 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.562 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            113.0 s / 112.2 s; 24 / 48 cores: 6.1 s / 5.8 s; tuned 24-strategy portfolio, 24 cores: 1.2 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   11 (   4 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, fullAngle = ..., congruent, collinear, not_collinear,
%                                      not_equal, perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; TRIANGLE A B C; CIRCLE D A B C; ANGLE_BISECTOR E B A C;
%            ON_LINE E B C; ON_BLINE F A E; LINE D A; ON_LINE F A D; LINE F E
%          : JGEX goal: SHOW: PERPENDICULAR E F B C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 12 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 12 -> 10.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 10 -> 7.
fof(c_6_gdd_full_81_109_85,conjecture,
    ! [D,A,B,C,E,F] :
      ( ( circumcenter(D,A,B,C)
        & fullAngle(A,B,A,E) = fullAngle(A,E,A,C)
        & congruent(F,A,F,E)
        & collinear(D,F,A)
        & not_collinear(A,B,C)
        & not_equal(F,A)
        & not_equal(A,E)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(E,F)
        & not_equal(B,C) )
     => ( perpendicular(E,F,B,C) ) ) ).
