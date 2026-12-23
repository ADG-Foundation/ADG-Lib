%------------------------------------------------------------------------------
% File     : ex-gao_ex160_e105 (original name: ex-gao/ex160/e105.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/e105
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AD = AB$; $CD = CB$; $AE = AB$; $CF = CB$; $E$, $F$, $B$ are collinear; $CG = CD$;
%            $E$, $G$, $D$ are collinear. Non-degeneracy: $B$, $D$, $E$ are not collinear, $F \neq B$,
%            $G \neq D$, \ldots (7 in all). Then $EA \perp FG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/e105.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 16.588 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.850 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.537 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.954 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.748 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.698 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.749 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 1.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            121.4 s / not proved; 24 / 48 cores: 16.8 s / 15.2 s; tuned 24-strategy portfolio, 24 cores: 6.0 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   7 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, not_collinear, not_equal, perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; CIRCLE A B; CIRCLE C B; ON_CIRCLE D A B;
%            ON_CIRCLE D C B; ON_CIRCLE E A B; LINE E B; LINE E D; ON_CIRCLE F C B; ON_LINE F B E;
%            ON_CIRCLE G C D; ON_LINE G D E; LINE E A; LINE F G
%          : JGEX goal: SHOW: PERPENDICULAR E A F G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 24 -> 21.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 14 -> 13.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 21 -> 14.
fof(ex_gao_ex160_e105,conjecture,
    ! [A,D,B,C,E,F,G] :
      ( ( congruent(A,D,A,B)
        & congruent(C,D,C,B)
        & congruent(A,E,A,B)
        & congruent(C,F,C,B)
        & collinear(E,F,B)
        & congruent(C,G,C,D)
        & collinear(E,G,D)
        & not_collinear(B,D,E)
        & not_equal(F,B)
        & not_equal(G,D)
        & not_equal(A,B)
        & not_equal(C,D)
        & not_equal(F,G)
        & not_equal(E,A) )
     => ( perpendicular(E,A,F,G) ) ) ).
