%------------------------------------------------------------------------------
% File     : imo_2002_p2a_adapted.p (original name: 2002_p2a, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2002, Problem 2 (A)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $J$, $A$, $C$ are collinear; $AF = FO$; $BO = AO$; $BO = DO$; $EO = AE$; $EO = BO$;
%            $\angle[AB,AD] = \angle[BD,AB]$; $O$ is the midpoint of $BC$; $AD \parallel JO$. Non-degeneracy:
%            $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear, $A$, $C$, $E$ are not
%            collinear, \ldots (13 in all). Then $\angle[CE,EJ] = \angle[EJ,EF]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2002_p2a
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 44.777 s, urr 34.117 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 16.921 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 17.206 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 32.161 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 9.403 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 10.531 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 10.522 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.4 s / 2.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    8
%            Number of premises      :   22 (   9 main;   13 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., midpoint, parallel, not_collinear,
%                                      not_equal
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
%          : Newclid dataset imo.txt: Collection of 172 problems from old IMO exams or IMO shortlists gathered
%            by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of problems
%            for the new system. The ones that could not be solved by DDAR alone were filtered and added to
%            the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: b c = segment b c; o = midpoint o b c; a = on_circle a o b; d = on_circle d o
%            b, on_bline d a b; e = on_bline e o a, on_circle e o b; f = on_bline f o a, on_circle f o b; j =
%            on_pline j o a d, on_line j a c ? eqangle e c e j e j e f
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 29 -> 28.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Theorems/imo_2002_p2_1_faithful, Unknown/IMO_faithful/imo_2002_p2_2_faithful, imo_2002_p2_3_faithful.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 28 -> 17.
fof(c_imo_2002_p2a_adapted,conjecture,
    ! [J,A,C,F,O,B,D,E] :
      ( ( collinear(J,A,C)
        & congruent(A,F,F,O)
        & congruent(B,O,A,O)
        & congruent(B,O,D,O)
        & congruent(E,O,A,E)
        & congruent(E,O,B,O)
        & fullAngle(A,B,A,D) = fullAngle(B,D,A,B)
        & midpoint(O,B,C)
        & parallel(A,D,J,O)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,C,E)
        & not_collinear(A,J,O)
        & not_collinear(E,J,O)
        & not_equal(A,F)
        & not_equal(E,F)
        & not_equal(A,D)
        & not_equal(A,B)
        & not_equal(B,D)
        & not_equal(J,O)
        & not_equal(C,E)
        & not_equal(E,J) )
     => ( fullAngle(C,E,E,J) = fullAngle(E,J,E,F) ) ) ).
