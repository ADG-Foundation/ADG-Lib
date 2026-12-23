%------------------------------------------------------------------------------
% File     : imo_2022_p4_adapted.p (original name: 2022_p4, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2022, Problem 4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $P$, $A$, $B$ are collinear; $Q$, $A$, $B$ are collinear; $R$, $A$, $E$ are
%            collinear; $S$, $A$, $E$ are collinear; $P$, $C$, $D$ are collinear; $R$, $C$, $D$ are collinear;
%            $T$, $C$, $Q$ are collinear; $T$, $D$, $S$ are collinear; $DE = BC$; $DT = BT$; $ET = CT$;
%            $\angle[AB,BT] = \angle[ET,AE]$. Non-degeneracy: $P$, $Q$, $R$ are not collinear, $A \neq B$,
%            $A \neq E$, \ldots (7 in all). Order and orientation: $BCT$ and $DET$ have the same orientation;
%            \ldots (3 in all). Then $S$, $P$, $Q$, $R$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2022_p4
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 24.78 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 28.752 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 30.439 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 40.342 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 9.859 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 15.991 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 15.900 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.9 s / 1.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 158.1 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   22 (  12 main;    7 non-degeneracy;    3 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., sameOrientation, not_collinear,
%                                      not_equal, concyclic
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
%          : Newclid statement: b c = segment b c; d = free d; e = eqdistance e d b c; t = on_bline t b d,
%            on_bline t c e; a = eqangle2 a b t e; p = on_line p a b, on_line p c d; q = on_line q a b,
%            on_line q c t; r = on_line r a e, on_line r c d; s = on_line s a e, on_line s d t ? cyclic p q r
%            s
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 38 -> 35.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_2022_p4_faithful.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 35 -> 20.
fof(c_imo_2022_p4_adapted,conjecture,
    ! [P,A,B,Q,R,E,S,C,D,T] :
      ( ( collinear(P,A,B)
        & collinear(Q,A,B)
        & collinear(R,A,E)
        & collinear(S,A,E)
        & collinear(P,C,D)
        & collinear(R,C,D)
        & collinear(T,C,Q)
        & collinear(T,D,S)
        & congruent(D,E,B,C)
        & congruent(D,T,B,T)
        & congruent(E,T,C,T)
        & fullAngle(A,B,B,T) = fullAngle(E,T,A,E)
        & sameOrientation(B,C,T,D,E,T)
        & sameOrientation(C,D,T,Q,S,T)
        & sameOrientation(B,Q,T,E,T,S)
        & not_collinear(P,Q,R)
        & not_equal(A,B)
        & not_equal(A,E)
        & not_equal(P,S)
        & not_equal(R,S)
        & not_equal(B,T)
        & not_equal(E,T) )
     => ( concyclic(S,P,Q,R) ) ) ).
