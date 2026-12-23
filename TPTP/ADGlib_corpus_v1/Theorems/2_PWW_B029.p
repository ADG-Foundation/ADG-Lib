%------------------------------------------------------------------------------
% File     : 2_PWW_B029 (original name: 2_PWW/B029.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 2_PWW/B029
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AD = AB$; $CD = CB$; $AE = AB$; $AF = AB$; $E$, $G$, $B$ are collinear; $CG = CB$;
%            $E$, $H$, $D$ are collinear; $CH = CB$; $F$, $I$, $D$ are collinear; $CI = CB$; $F$, $J$, $B$ are
%            collinear; $CJ = CB$. Non-degeneracy: $G \neq B$, $H \neq D$, $I \neq D$, \ldots (9 in all).
%            Order and orientation: $CGH$ and $CJI$ have the same orientation. Then $IJ = HG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/2_PWW/B029.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 136.155 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 30.180 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 46.536 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 26.748 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 18.900 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 17.000 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 17.388 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.4 s / 2.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 5.3 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   22 (  12 main;    9 non-degeneracy;    1 order/orientation)
%            Predicates used         : congruent, collinear, sameOrientation, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I J; CIRCLE A B; CIRCLE C B; INTERSECTION_CC D A B C B;
%            ON_CIRCLE E A B; ON_CIRCLE F A B; INTERSECTION_LC G B E C B; INTERSECTION_LC H D E C B;
%            INTERSECTION_LC I D F C B; INTERSECTION_LC J B F C B
%          : JGEX goal: SHOW: EQDISTANCE I J H G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 182 -> 37. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 189.056 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 21 axioms used) 37 -> 37.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 37 -> 22.
fof(c_2_pww_b029,conjecture,
    ! [A,D,B,C,E,F,G,H,I,J] :
      ( ( congruent(A,D,A,B)
        & congruent(C,D,C,B)
        & congruent(A,E,A,B)
        & congruent(A,F,A,B)
        & collinear(E,G,B)
        & congruent(C,G,C,B)
        & collinear(E,H,D)
        & congruent(C,H,C,B)
        & collinear(F,I,D)
        & congruent(C,I,C,B)
        & collinear(F,J,B)
        & congruent(C,J,C,B)
        & sameOrientation(C,G,H,C,J,I)
        & not_equal(G,B)
        & not_equal(H,D)
        & not_equal(I,D)
        & not_equal(J,B)
        & not_equal(A,B)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(D,E)
        & not_equal(D,F) )
     => ( congruent(I,J,H,G) ) ) ).
