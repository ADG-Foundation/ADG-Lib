%------------------------------------------------------------------------------
% File     : Other_Auxiliary_ye_aux_wang3 (original name: Other/Auxiliary/ye_aux/wang3.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/Auxiliary/ye_aux/wang3
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AD \parallel BC$; $AB \perp BC$; $BC = CD$; $AC \perp BD$; $D$, $E$, $B$ are
%            collinear; $C$, $E$, $A$ are collinear; $\angle[DA,DF] = \angle[DF,DB]$; $G$, $H$, $C$ are
%            collinear; $D$, $H$, $A$ are collinear; $D$, $I$, $B$ are collinear; $G$, $I$, $C$ are collinear;
%            $G$ is the foot of the perpendicular from $C$ to $DF$. Non-degeneracy: $C$, $D$, $E$ are not
%            collinear, $D$, $H$, $I$ are not collinear, $E \neq B$, \ldots (12 in all). Then
%            $\frac{AH}{EI} = \frac{2}{1}$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/Auxiliary/ye_aux/wang3.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 90.323 s (2026-11-25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 85.757 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 131.572 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 45.263 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 10.455 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 12.819 s (2026-12-05, after the removal of a redundant premise).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 12.918 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.2 s / 2.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    9
%            Number of premises      :   24 (  12 main;   12 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, perpendicular, congruent, collinear, fullAngle = ..., foot,
%                                      not_collinear, not_equal, ratio = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; SQUARE A B C D; LINE B D; LINE A C; ON_LINE E B D;
%            ON_LINE E A C; ANGLE_BISECTOR F A D B; ON_LINE F A C; FOOT G C D F; ON_LINE H C G; ON_LINE H A D;
%            ON_LINE I B D; ON_LINE I C G
%          : JGEX goal: SHOW: RATIO A H E I 2 1
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-25 proved in parts: all 40 steps of Newclid's proof proved by Vampire (2026-11-14 on a
%            laptop, the failed ones again on 2026-11-24 on a 48-core server, 300 s); as a whole not proved (casc,
%            48 cores, 1000 s, full library, on a 48-core server); moved from
%            Unknown/newclid_proved_vampire_failed.
%          : 2026-11-25 premises: ground cut with the needed axioms (points as constants, each premise a
%            hypothesis) 124 -> 41; the cut conjecture proved as a whole with the full library (casc, 48-core
%            server, 90.323 s); moved from Unknown/vampire_proved_in_parts.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 41 -> 37.
%          : Premises: 2026-12-05 the premise parallel(A,B,C,D) removed: it follows from the others; without it, casc proves
%            the conjecture in 71.9 s (found while making the premises illustratable).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 36 -> 24.
fof(other_auxiliary_ye_aux_wang3,conjecture,
    ! [A,B,C,D,E,F,G,H,I] :
      ( ( parallel(A,D,B,C)
        & perpendicular(A,B,B,C)
        & congruent(B,C,C,D)
        & perpendicular(A,C,B,D)
        & collinear(D,E,B)
        & collinear(C,E,A)
        & fullAngle(D,A,D,F) = fullAngle(D,F,D,B)
        & collinear(G,H,C)
        & collinear(D,H,A)
        & collinear(D,I,B)
        & collinear(G,I,C)
        & foot(G,C,D,F)
        & not_collinear(C,D,E)
        & not_collinear(D,H,I)
        & not_equal(E,B)
        & not_equal(H,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(C,G)
        & not_equal(D,F)
        & not_equal(E,I) )
     => ( ratio(length(A,H),length(E,I)) = r_2_1 ) ) ).
