%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_21-40_35 (original name: 6_GDD_FULL/21-40/35.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/21-40/35
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $OK = OC$; $D$, $K$, $C$ are collinear; $D$, $H$,
%            $C$ are collinear; $E$, $H$, $B$ are collinear; $D$ is the foot of the perpendicular from $C$ to
%            $AB$; $E$ is the foot of the perpendicular from $B$ to $AC$. Non-degeneracy: $A$, $B$, $C$ are
%            not collinear, $A$, $K$, $H$ are not collinear, $K \neq C$, \ldots (9 in all). Then $AK = AH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/21-40/35.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 4.01 s, urr 271.711 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.315 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.412 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 5.432 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.646 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.645 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.686 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.8 s / 1.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 48.8 s / 26.7 s; tuned 24-strategy portfolio, 24 cores: 19.0 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   16 (   7 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, collinear, foot, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O D E K H; TRIANGLE A B C; CIRCLE O A B C; FOOT D C A B;
%            FOOT E B A C; ON_CIRCLE K O C; ON_LINE K C D; ON_LINE H C D; ON_LINE H B E
%          : JGEX goal: SHOW: EQDISTANCE A K A H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-24 ground cut (points as constants, each premise a hypothesis, Vampire with only
%            the axioms of its proof) 34 -> 33. Cutting premises makes the conjecture stronger.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 33 -> 23.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 16.
fof(c_6_gdd_full_21_40_35,conjecture,
    ! [O,A,B,C,K,D,H,E] :
      ( ( circumcenter(O,A,B,C)
        & congruent(O,K,O,C)
        & collinear(D,K,C)
        & collinear(D,H,C)
        & collinear(E,H,B)
        & foot(D,C,A,B)
        & foot(E,B,A,C)
        & not_collinear(A,B,C)
        & not_collinear(A,K,H)
        & not_equal(K,C)
        & not_equal(H,C)
        & not_equal(H,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,E)
        & not_equal(C,D) )
     => ( congruent(A,K,A,H) ) ) ).
