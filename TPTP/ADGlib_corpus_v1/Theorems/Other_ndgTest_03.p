%------------------------------------------------------------------------------
% File     : Other_ndgTest_03 (original name: Other/ndgTest/03.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/ndgTest/03
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$, $H$, $B$ are collinear; $F$, $H$, $C$ are collinear; $A1$ is the midpoint of
%            $CB$; $P$ is the midpoint of $EB$; $Q$ is the midpoint of $FC$; $D$ is the foot of the
%            perpendicular from $A$ to $BC$; $E$ is the foot of the perpendicular from $B$ to $AC$; $F$ is the
%            foot of the perpendicular from $C$ to $AB$. Non-degeneracy: $A$, $C$, $F$ are not collinear, $B$,
%            $D$, $F$ are not collinear, $H$, $P$, $Q$ are not collinear, \ldots (15 in all). Then $D$, $P$,
%            $Q$, $H$ are concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/ndgTest/03.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 89.993 s, urr 87.863 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 11.416 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 11.87 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 15.731 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 12.994 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.964 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.908 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 4.6 s / 4.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            160.4 s / 160.3 s; 24 / 48 cores: 12.2 s / 9.0 s; tuned 24-strategy portfolio, 24 cores: 25.6 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   23 (   8 main;   15 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, midpoint, foot, not_collinear, not_equal, concyclic
%
% Comments : Moved from Unknown/vampire_proved_in_parts on 2026-11-21 (proved as a whole).
%          : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F H a1 P Q; FOOT D A B C; FOOT E B A C; FOOT F C A B;
%            INTERSECTION_LL H B E C F; MIDPOINT a1 C B; MIDPOINT P E B; MIDPOINT Q F C
%          : JGEX goal: SHOW: CYCLIC P Q H D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those the Vampire proofs of the steps of Newclid's proof use: 160 ->
%            53. Cutting premises makes the conjecture stronger.
%          : Premises: 2026-11-21 cut to those the Vampire proof of the whole conjecture uses: 53 -> 42.
%          : Axioms used (2026-11-21 proof): collinear_on, cyc_perm_1, cyc_perm_2, diff_perm,
%            foot_def, full_angle_lines_rot, full_angle_lines_rot_rot, line_on, line_sym, line_unique,
%            mid_perm, midpoint_fun_midpoint, ncoll4_of_abc, ncoll4_of_acd, perpendicular_dirn,
%            r03_arc_determines_internal_angles_4, r04_congruent_angles_are_in_a_cyclic,
%            midline_para, ang_exchange, r56_midpoint_coll_properties,
%            dir_of_coll3_1, dir_of_coll3_2, rot_rot, ncoll_perm_1, ncoll_perm_2
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 42 -> 40.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 40 -> 38.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 38 -> 34.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').


% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 34 -> 23.
fof(other_ndgtest_03,conjecture,
    ! [E,H,B,F,C,A1,P,Q,D,A] :
      ( ( collinear(E,H,B)
        & collinear(F,H,C)
        & midpoint(A1,C,B)
        & midpoint(P,E,B)
        & midpoint(Q,F,C)
        & foot(D,A,B,C)
        & foot(E,B,A,C)
        & foot(F,C,A,B)
        & not_collinear(A,C,F)
        & not_collinear(B,D,F)
        & not_collinear(H,P,Q)
        & not_equal(H,C)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(C,E)
        & not_equal(D,H)
        & not_equal(D,A1)
        & not_equal(F,H)
        & not_equal(A1,P)
        & not_equal(A1,Q) )
     => ( concyclic(D,P,Q,H) ) ) ).
