%------------------------------------------------------------------------------
% File     : ex-gao_ex160_4_e04 (original name: ex-gao/ex160/4/e04.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/4/e04
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$ is the midpoint of $BA$; $AE \perp AB$; $CD = CA$; $DE \perp CD$; $F$, $G$, $D$
%            are collinear; $E$, $G$, $B$ are collinear; $F$ is the foot of the perpendicular from $D$ to
%            $AB$. Non-degeneracy: $A$, $D$, $E$ are not collinear, $D$, $E$, $G$ are not collinear,
%            $A \neq B$, \ldots (9 in all). Then $DG = GF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/4/e04.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 531.103 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 56.591 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 111.99 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 81.021 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 13.410 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 17.362 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 22.501 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    7
%            Number of premises      :   16 (   7 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, perpendicular, congruent, collinear, foot, not_collinear,
%                                      not_equal
%
% Comments : Moved from Theorems to Unknown/vampire_proved_in_parts on 2026-11-21: no proof with the current axioms
%            (after the 2026-11-19 changes).
%          : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; LINE A B; MIDPOINT C B A; CIRCLE C A; ON_TLINE A E A B;
%            ON_CIRCLE D C A; LINE C D; ON_TLINE D E C D; FOOT F D A B; LINE E B; ON_LINE G D F; ON_LINE G B E
%          : JGEX goal: SHOW: EQDISTANCE D G G F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 59 -> 28. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 1276.27 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 34 axioms used) 26 -> 22.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 22 -> 14.
fof(ex_gao_ex160_4_e04_needed_axioms,conjecture,
    ! [C,B,A,E,D,F,G] :
      ( ( midpoint(C,B,A)
        & perpendicular(A,E,A,B)
        & congruent(C,D,C,A)
        & perpendicular(D,E,C,D)
        & collinear(F,G,D)
        & collinear(E,G,B)
        & foot(F,D,A,B)
        & not_collinear(A,D,E)
        & not_collinear(D,E,G)
        & not_equal(A,B)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(D,F)
        & not_equal(F,G)
        & not_equal(A,E)
        & not_equal(D,E) )
     => ( congruent(D,G,G,F) ) ) ).
