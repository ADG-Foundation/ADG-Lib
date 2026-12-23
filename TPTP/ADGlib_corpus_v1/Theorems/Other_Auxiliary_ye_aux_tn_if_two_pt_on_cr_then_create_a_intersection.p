%------------------------------------------------------------------------------
% File     : Other_Auxiliary_ye_aux_tn_if_two_pt_on_cr_then_create_a_intersection (original name: Other/Auxiliary/ye_aux/tn_if_two_pt_on_cr_then_create_a_intersection.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/Auxiliary/ye_aux/tn_if_two_pt_on_cr_then_create_a_intersection
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AI] = \angle[AI,AC]$; $\angle[BA,BI] = \angle[BI,BC]$; $O$ is the
%            circumcenter of $ABC$; $OM = OC$; $I$, $M$, $C$ are collinear; $BL1 \perp BI$; $OL1 = OA$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $M \neq C$, $A \neq I$, \ldots (12 in all). Then
%            $ML1 \parallel AI$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/Auxiliary/ye_aux/tn_if_two_pt_on_cr_then_create_a_intersection.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 14.205 s, urr 94.009 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.416 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 7.273 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 6.585 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.847 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.747 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.736 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.4 s / 1.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 75.1 s; tuned 24-strategy portfolio, 24 cores: 5.7 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   19 (   7 main;   12 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., circumcenter, congruent, collinear, perpendicular,
%                                      not_collinear, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C I O M L1 H; TRIANGLE A B C; INCENTER I A B C; CIRCLE O A B C;
%            LINE C I; ON_CIRCLE M O C; ON_LINE M C I; LINE B I; ON_TLINE B L1 B I; ON_CIRCLE L1 O A;
%            LINE L1 M; ON_CIRCLE H O B; ON_LINE H B I
%          : JGEX goal: SHOW: PARALLEL M L1 A I
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 95 -> 24; proved
%            again with the full ADGlib (49.254 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 24 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 24 -> 23.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 23 -> 21.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 21 -> 16.
fof(other_auxiliary_ye_aux_tn_if_two_pt_on_cr_then_create_a_intersection,conjecture,
    ! [A,B,I,C,O,M,L1] :
      ( ( fullAngle(A,B,A,I) = fullAngle(A,I,A,C)
        & fullAngle(B,A,B,I) = fullAngle(B,I,B,C)
        & circumcenter(O,A,B,C)
        & congruent(O,M,O,C)
        & collinear(I,M,C)
        & perpendicular(B,L1,B,I)
        & congruent(O,L1,O,A)
        & not_collinear(A,B,C)
        & not_equal(M,C)
        & not_equal(A,I)
        & not_equal(A,M)
        & not_equal(A,L1)
        & not_equal(B,I)
        & not_equal(B,L1)
        & not_equal(C,I)
        & not_equal(M,L1)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C) )
     => ( parallel(M,L1,A,I) ) ) ).
