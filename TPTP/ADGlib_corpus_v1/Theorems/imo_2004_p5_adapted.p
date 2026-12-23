%------------------------------------------------------------------------------
% File     : imo_2004_p5_adapted.p (original name: 2004_p5, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2004, Problem 5
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $DO = AO$; $\angle[AB,BD] = \angle[BP,BC]$;
%            $\angle[AD,BD] = \angle[DP,CD]$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $B$, $O$, $P$
%            are not collinear, $A \neq D$, \ldots (9 in all). Then $AP = CP$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2004_p5
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 67.185 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 74.712 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 39.296 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 60.757 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 19.713 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 18.089 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 18.243 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 1.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 66.2 s / 87.5 s; tuned 24-strategy portfolio, 24 cores: 43.1 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   13 (   4 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, fullAngle = ..., not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo.txt: Collection of IMO problems gathered for the different benchmarks,
%            notably containing the original imo_ag_30 benchmark from AlphaGeometry. For the problems in the
%            imo_ag_30 with aux constructions. They were either taken from the original paper (including
%            2019_2 suggested by humans), from Newclid's paper (2008_p1b, which contains 2008_p1a,
%            reformulated and suggested by humans), and different points for 2020_p1 suggested by Harmonic's
%            LLM (for a different formulation of the problem: imo_sl_2020_g2) as we could not reproduce the
%            proof in AG's paper.
%          : Newclid dataset imo.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; d = on_circle d o a; p = on_aline
%            p b c a b d, on_aline p d c a d b ? cong a p c p
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 21 -> 19.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_2004_p5_1_faithful, imo_2004_p5_2_faithful.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 19 -> 18.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 18 -> 16.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 11 -> 10.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 16 -> 11.
fof(c_imo_2004_p5_adapted,conjecture,
    ! [O,A,B,C,D,P] :
      ( ( circumcenter(O,A,B,C)
        & congruent(D,O,A,O)
        & fullAngle(A,B,B,D) = fullAngle(B,P,B,C)
        & fullAngle(A,D,B,D) = fullAngle(D,P,C,D)
        & not_collinear(A,B,C)
        & not_collinear(B,O,P)
        & not_equal(A,D)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(D,P)
        & not_equal(A,B)
        & not_equal(B,P)
        & not_equal(B,C) )
     => ( congruent(A,P,C,P) ) ) ).
