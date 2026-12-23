%------------------------------------------------------------------------------
% File     : ex-gao_ex160_e124 (original name: ex-gao/ex160/e124.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/e124
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AD = AB$; $CD = CB$; $AE = AB$; $CF = CB$; $E$, $F$, $B$ are collinear; $CG = CD$;
%            $E$, $G$, $D$ are collinear; $EH \perp AE$; $E$, $I$, $H$ are collinear. Non-degeneracy: $B$,
%            $D$, $E$ are not collinear, $B$, $F$, $H$ are not collinear, $G \neq D$, \ldots (8 in all). Then
%            $GF \parallel HI$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/e124.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 22.533 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 13.083 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 7.08 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 15.607 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.161 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.223 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.224 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.1 s / 3.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 39.5 s / 20.8 s; tuned 24-strategy portfolio, 24 cores: 9.3 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   17 (   9 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, perpendicular, not_collinear, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; CIRCLE A B; CIRCLE C B; ON_CIRCLE D A B;
%            ON_CIRCLE D C B; ON_CIRCLE E A B; LINE B E; LINE D E; ON_CIRCLE F C B; ON_LINE F B E;
%            ON_CIRCLE G C D; ON_LINE G D E; LINE E A; ON_TLINE E H A E; ON_CIRCLE H C B; ON_CIRCLE I C H;
%            ON_LINE I H E; LINE G F
%          : JGEX goal: SHOW: PARALLEL G F H I
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-24 ground cut (Vampire with only the axioms of its proof): all 30 premises used.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 30 -> 29.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 18 -> 17.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 29 -> 18.
fof(ex_gao_ex160_e124,conjecture,
    ! [A,D,B,C,E,F,G,H,I] :
      ( ( congruent(A,D,A,B)
        & congruent(C,D,C,B)
        & congruent(A,E,A,B)
        & congruent(C,F,C,B)
        & collinear(E,F,B)
        & congruent(C,G,C,D)
        & collinear(E,G,D)
        & perpendicular(E,H,A,E)
        & collinear(E,I,H)
        & not_collinear(B,D,E)
        & not_collinear(B,F,H)
        & not_equal(G,D)
        & not_equal(I,H)
        & not_equal(A,E)
        & not_equal(C,D)
        & not_equal(E,H)
        & not_equal(F,G) )
     => ( parallel(G,F,H,I) ) ) ).
