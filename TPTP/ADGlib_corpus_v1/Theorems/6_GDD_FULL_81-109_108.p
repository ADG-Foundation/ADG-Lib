%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_81-109_108 (original name: 6_GDD_FULL/81-109/108.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/81-109/108
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the midpoint of $BA$; $OC = OA$; $OP = OA$; $OD = OA$; $CD = CB$; $C$, $E$,
%            $A$ are collinear; $P$, $E$, $B$ are collinear; $D$, $F$, $A$ are collinear; $P$, $F$, $C$ are
%            collinear. Non-degeneracy: $B$, $C$, $D$ are not collinear, $F \neq A$, $A \neq B$, \ldots (12 in
%            all). Then $EF \perp AD$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/81-109/108.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 39.706 s, urr 57.388 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 12.200 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 6.342 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 21.906 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 7.724 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 7.766 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 10.998 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.3 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    8
%            Number of premises      :   21 (   9 main;   12 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, congruent, collinear, not_collinear, not_equal, perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B O C P D G E F; LINE A B; MIDPOINT O B A; CIRCLE O A;
%            ON_CIRCLE C O A; LINE A C; LINE C B; ON_CIRCLE P O A; LINE B P; LINE P A; CIRCLE C B;
%            ON_CIRCLE D O A; ON_CIRCLE D C B; LINE A D; ON_LINE G B P; ON_LINE G A D; ON_LINE E A C;
%            ON_LINE E B P; LINE P C; ON_LINE F A D; ON_LINE F C P; LINE E F
%          : JGEX goal: SHOW: PERPENDICULAR E F A D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-24 ground cut (points as constants, each premise a hypothesis, Vampire with only
%            the axioms of its proof) 36 -> 34. Cutting premises makes the conjecture stronger.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 34 -> 32.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 32 -> 31.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 31 -> 21.
fof(c_6_gdd_full_81_109_108,conjecture,
    ! [O,B,A,C,P,D,E,F] :
      ( ( midpoint(O,B,A)
        & congruent(O,C,O,A)
        & congruent(O,P,O,A)
        & congruent(O,D,O,A)
        & congruent(C,D,C,B)
        & collinear(C,E,A)
        & collinear(P,E,B)
        & collinear(D,F,A)
        & collinear(P,F,C)
        & not_collinear(B,C,D)
        & not_equal(F,A)
        & not_equal(A,B)
        & not_equal(A,O)
        & not_equal(A,C)
        & not_equal(A,P)
        & not_equal(A,D)
        & not_equal(B,P)
        & not_equal(C,P)
        & not_equal(P,E)
        & not_equal(P,F)
        & not_equal(E,F) )
     => ( perpendicular(E,F,A,D) ) ) ).
