%------------------------------------------------------------------------------
% File     : ex-gao_ex160_4_e10 (original name: ex-gao/ex160/4/e10.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/4/e10
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \parallel CD$; $AB \perp BC$; $AB = BC$; $AC \perp BD$; $BC = BE$; $C$, $F$, $D$
%            are collinear; $E$ is the foot of the perpendicular from $F$ to $BD$. Non-degeneracy: $C$, $E$,
%            $F$ are not collinear, $D$, $E$, $F$ are not collinear, $A \neq B$, \ldots (7 in all). Then
%            $ED = CF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/4/e10.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 2.331 s, urr 3.119 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.858 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.84 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.412 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.698 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.657 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.738 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 1.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 188.9 s / not proved; tuned 24-strategy portfolio, 24 cores: 9.5 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   14 (   7 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, perpendicular, congruent, collinear, foot, not_collinear,
%                                      not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; SQUARE A B C D; LINE B D; ON_LINE E B D;
%            EQDISTANCE B C B E; ON_TLINE E F B D; ON_LINE F D C
%          : JGEX goal: SHOW: EQDISTANCE E D C F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 20 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 14.
fof(ex_gao_ex160_4_e10,conjecture,
    ! [A,B,C,D,E,F] :
      ( ( parallel(A,B,C,D)
        & perpendicular(A,B,B,C)
        & congruent(A,B,B,C)
        & perpendicular(A,C,B,D)
        & congruent(B,C,B,E)
        & collinear(C,F,D)
        & foot(E,F,B,D)
        & not_collinear(C,E,F)
        & not_collinear(D,E,F)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(C,D) )
     => ( congruent(E,D,C,F) ) ) ).
