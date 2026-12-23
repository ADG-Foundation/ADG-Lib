%------------------------------------------------------------------------------
% File     : ex-gao_ex160_4_004 (original name: ex-gao/ex160/4/004.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/4/004
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CE \perp AC$; $C$, $D$, $B$ are collinear; $AD = AB$; $BE \perp AB$; $DF \perp AD$;
%            $E$, $F$, $C$ are collinear. Non-degeneracy: $A$, $B$, $E$ are not collinear, $C$, $D$, $F$ are
%            not collinear, $D \neq B$, \ldots (10 in all). Then $EC = CF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/4/004.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 50.031 s, urr 36.226 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 5.514 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 5.579 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 9.066 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 5.028 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.036 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.105 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 149.5 s / 108.1 s; tuned 24-strategy portfolio, 24 cores: 17.7 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   16 (   6 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, collinear, congruent, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; CIRCLE A B; LINE A C; ON_TLINE C E A C; LINE C B;
%            ON_LINE D B C; ON_CIRCLE D A B; LINE A D; LINE A B; ON_TLINE B E A B; ON_TLINE D F A D;
%            ON_LINE F C E
%          : JGEX goal: SHOW: EQDISTANCE E C C F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 40 -> 20. Cutting premises makes the conjecture stronger.
%          : 2026-11-19: premises cut from 20 to 18, those a Vampire proof uses; the cut conjecture proved
%            again.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 18 -> 14.
fof(ex_gao_ex160_4_004_needed_axioms,conjecture,
    ! [C,E,A,D,B,F] :
      ( ( perpendicular(C,E,A,C)
        & collinear(C,D,B)
        & congruent(A,D,A,B)
        & perpendicular(B,E,A,B)
        & perpendicular(D,F,A,D)
        & collinear(E,F,C)
        & not_collinear(A,B,E)
        & not_collinear(C,D,F)
        & not_equal(D,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(C,E)
        & not_equal(B,E)
        & not_equal(D,F) )
     => ( congruent(E,C,C,F) ) ) ).
