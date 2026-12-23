%------------------------------------------------------------------------------
% File     : ex-gao_ex160_e122 (original name: ex-gao/ex160/e122.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/e122
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC = AB$; $AD = AB$; $DE \parallel BC$; $AE = AB$; $AF = AB$; $DG \parallel CF$;
%            $AG = AB$. Non-degeneracy: $C$, $F$, $G$ are not collinear, $D$, $E$, $F$ are not collinear, $D$,
%            $F$, $G$ are not collinear, \ldots (10 in all). Then $GB \parallel EF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/e122.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 1.018 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.942 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.099 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.273 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.698 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.648 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.850 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.2 s / 1.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 16.7 s / 6.5 s; tuned 24-strategy portfolio, 24 cores: 3.6 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   17 (   7 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, parallel, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; CIRCLE A B; ON_CIRCLE C A B; LINE B C; ON_CIRCLE D A B;
%            ON_PLINE D E B C; ON_CIRCLE E A B; ON_CIRCLE F A B; LINE C F; ON_PLINE D G C F; ON_CIRCLE G A B;
%            LINE G B; LINE F E
%          : JGEX goal: SHOW: PARALLEL G B E F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 4 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 18 -> 17.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 17 -> 16.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 16 -> 13.
fof(ex_gao_ex160_e122,conjecture,
    ! [A,C,B,D,E,F,G] :
      ( ( congruent(A,C,A,B)
        & congruent(A,D,A,B)
        & parallel(D,E,B,C)
        & congruent(A,E,A,B)
        & congruent(A,F,A,B)
        & parallel(D,G,C,F)
        & congruent(A,G,A,B)
        & not_collinear(C,F,G)
        & not_collinear(D,E,F)
        & not_collinear(D,F,G)
        & not_equal(A,C)
        & not_equal(B,G)
        & not_equal(B,C)
        & not_equal(D,E)
        & not_equal(D,G)
        & not_equal(C,F)
        & not_equal(E,F) )
     => ( parallel(G,B,E,F) ) ) ).
