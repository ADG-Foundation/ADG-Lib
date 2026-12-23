%------------------------------------------------------------------------------
% File     : examples_complete2_013_complete_004_6_GDD_FULL_81-109_88.gex (original name: examples/complete2/013/complete_004_6_GDD_FULL_81-109_88.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL_81-109_88 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $P$, $A$, $L$ are collinear; $Q1$, $A$, $L$ are collinear; $P1$, $B$, $L$ are
%            collinear; $Q$, $B$, $L$ are collinear; $X$, $O$, $P1$ are collinear; $Y$, $O$, $Q1$ are
%            collinear; $AP = AL$; $BL = BQ$; $A$ is the foot of the perpendicular from $L$ to $OX$; $B$ is
%            the foot of the perpendicular from $L$ to $OY$. Non-degeneracy: $O$, $P$, $P1$ are not collinear,
%            $O$, $P1$, $Q1$ are not collinear, $P$, $P1$, $Q1$ are not collinear, \ldots (13 in all). Then
%            $Q$, $O$, $P$, $P1$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/013/complete_004_6_GDD_FULL_81-109_88.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 707.557 s, urr 155.808 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 21.911 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 14.45 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 27.674 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 6.500 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.609 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.700 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.7 s / 2.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   10
%            Number of premises      :   23 (  10 main;   13 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, foot, not_collinear, not_equal, concyclic
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: o x l = triangle o x l; a = foot a l o x; y = free y; b = foot b l o y; p =
%            mirror p l a; q = mirror q l b; q1 = on_line q1 l a, on_line q1 o y; p1 = on_line p1 o x, on_line
%            p1 l b ? cyclic o p q p1
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : 2026-11-19: premises cut from 163 to 49, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 49 -> 47.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 47 -> 42.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 42 -> 23.
fof(examples_complete2_013_complete_004_6_gdd_full_81_109_88_gex,conjecture,
    ! [P,A,L,Q1,P1,B,Q,X,O,Y] :
      ( ( collinear(P,A,L)
        & collinear(Q1,A,L)
        & collinear(P1,B,L)
        & collinear(Q,B,L)
        & collinear(X,O,P1)
        & collinear(Y,O,Q1)
        & congruent(A,P,A,L)
        & congruent(B,L,B,Q)
        & foot(A,L,O,X)
        & foot(B,L,O,Y)
        & not_collinear(O,P,P1)
        & not_collinear(O,P1,Q1)
        & not_collinear(P,P1,Q1)
        & not_equal(A,L)
        & not_equal(B,L)
        & not_equal(B,O)
        & not_equal(O,X)
        & not_equal(O,Y)
        & not_equal(A,P1)
        & not_equal(B,Q1)
        & not_equal(L,P)
        & not_equal(L,Q)
        & not_equal(P,Q) )
     => ( concyclic(Q,O,P,P1) ) ) ).
