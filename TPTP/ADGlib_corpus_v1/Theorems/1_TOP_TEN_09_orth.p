%------------------------------------------------------------------------------
% File     : 1_TOP_TEN_09_orth (original name: 1_TOP_TEN/09_orth.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 1_TOP_TEN/09_orth
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$, $F$, $C$ are collinear; $E$, $F$, $B$ are collinear; $F$, $G$, $A$ are
%            collinear; $C$, $G$, $B$ are collinear; $D$ is the foot of the perpendicular from $C$ to $AB$;
%            $E$ is the foot of the perpendicular from $B$ to $AC$. Non-degeneracy: $C$, $D$, $G$ are not
%            collinear, $D \neq A$, $F \neq B$, \ldots (13 in all). Then $\angle[GD,GA] = \angle[GA,GE]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/1_TOP_TEN/09_orth.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 98.426 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 15.778 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 12.729 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 22.189 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.747 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.807 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.707 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 23.3 s / 29.4 s; tuned 24-strategy portfolio, 24 cores: 2.9 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   19 (   6 main;   13 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, foot, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; FOOT D C A B; FOOT E B A C; INTERSECTION_LL F C D B E;
%            INTERSECTION_LL G A F B C
%          : JGEX goal: SHOW: EQANGLE D G A A G E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 29 -> 28. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 54.094 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 31 axioms used) 28 -> 28.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 28 -> 27.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 27 -> 26.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 26 -> 18.
fof(c_1_top_ten_09_orth,conjecture,
    ! [D,F,C,E,B,G,A] :
      ( ( collinear(D,F,C)
        & collinear(E,F,B)
        & collinear(F,G,A)
        & collinear(C,G,B)
        & foot(D,C,A,B)
        & foot(E,B,A,C)
        & not_collinear(C,D,G)
        & not_equal(D,A)
        & not_equal(F,B)
        & not_equal(G,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,F)
        & not_equal(B,E)
        & not_equal(C,E)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(F,G)
        & not_equal(G,D) )
     => ( fullAngle(G,D,G,A) = fullAngle(G,A,G,E) ) ) ).
