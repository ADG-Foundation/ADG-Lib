%------------------------------------------------------------------------------
% File     : imo_2008_p1b_2_adapted.p (original name: 2008_p1b, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2008, Problem 1 (B) (part 2 of 3)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C1$, $A$, $B$ are collinear; $C2$, $A$, $B$ are collinear; $C$, $A$, $B1$ are
%            collinear; $C$, $A$, $B2$ are collinear; $C$, $A1$, $B$ are collinear; $C$, $A2$, $B$ are
%            collinear; $A2D = DH$; $B1E = EH$; $B2E = EH$; $C1F = FH$; $C2F = FH$; $DH = A1D$; $D$ is the
%            midpoint of $BC$; $E$ is the midpoint of $AC$; $F$ is the midpoint of $AB$; $AB \perp CH$;
%            $AC \perp BH$; $AH \perp BC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A1$, $B1$, $A2$
%            are not collinear, $A1$, $C1$, $C2$ are not collinear, \ldots (26 in all). Then $C1$, $A1$, $A2$,
%            $B1$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2008_p1b
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 8.9 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 5.0 s / 5.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 46.8 s.
% Syntax   : Number of points        :   13
%            Number of premises      :   44 (  18 main;   26 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, midpoint, perpendicular, not_collinear, not_equal,
%                                      concyclic
%
% Comments : Source: Newclid.
%          : Newclid dataset imo.txt: Collection of IMO problems gathered for the different benchmarks,
%            notably containing the original imo_ag_30 benchmark from AlphaGeometry. For the problems in the
%            imo_ag_30 with aux constructions. They were either taken from the original paper (including
%            2019_2 suggested by humans), from Newclid's paper (2008_p1b, which contains 2008_p1a,
%            reformulated and suggested by humans), and different points for 2020_p1 suggested by Harmonic's
%            LLM (for a different formulation of the problem: imo_sl_2020_g2) as we could not reproduce the
%            proof in AG's paper.
%          : Newclid statement: a b c = triangle a b c; h = orthocenter h a b c; d = midpoint d b c; e =
%            midpoint e a c; f = midpoint f a b; a1 = on_circle a1 d h, on_line a1 b c; a2 = on_circle a2 d h,
%            on_line a2 b c; b1 = on_circle b1 e h, on_line b1 c a; b2 = on_circle b2 e h, on_line b2 c a; c1
%            = on_circle c1 f h, on_line c1 a b; c2 = on_circle c2 f h, on_line c2 a b | o1 = eqdistance o1 e
%            e h, on_tline o1 h e f; o2 = eqdistance o2 e e h, on_tline o2 h e d; o3 = eqdistance o3 f f h,
%            on_tline o3 h f d; o = circle o c1 c2 b1 ? cyclic c1 c2 b1 b2 a1 a2
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Part: 2 of 3: the goal of 2008_p1b (a conjunction of 3 atoms) split into single atoms
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_2008_p1_1_faithful, imo_2008_p1_2_faithful, imo_2008_p1_3_faithful.
%          : Moved: 2026-12-16 from Unknown/IMO_newclid to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 352 -> 44.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_imo_2008_p1b_2_adapted,conjecture,
    ! [C1,A,B,C2,C,B1,B2,A1,A2,D,H,E,F] :
      ( ( collinear(C1,A,B)
        & collinear(C2,A,B)
        & collinear(C,A,B1)
        & collinear(C,A,B2)
        & collinear(C,A1,B)
        & collinear(C,A2,B)
        & congruent(A2,D,D,H)
        & congruent(B1,E,E,H)
        & congruent(B2,E,E,H)
        & congruent(C1,F,F,H)
        & congruent(C2,F,F,H)
        & congruent(D,H,A1,D)
        & midpoint(D,B,C)
        & midpoint(E,A,C)
        & midpoint(F,A,B)
        & perpendicular(A,B,C,H)
        & perpendicular(A,C,B,H)
        & perpendicular(A,H,B,C)
        & not_collinear(A,B,C)
        & not_collinear(A1,B1,A2)
        & not_collinear(A1,C1,C2)
        & not_collinear(B1,C1,B2)
        & not_equal(A,B)
        & not_equal(A,B1)
        & not_equal(A,B2)
        & not_equal(A1,B)
        & not_equal(A2,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(A,E)
        & not_equal(A,H)
        & not_equal(A,C1)
        & not_equal(B,D)
        & not_equal(B,H)
        & not_equal(B,C1)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,H)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(E,F)
        & not_equal(A1,A2)
        & not_equal(B1,B2)
        & not_equal(C1,C2) )
     => ( concyclic(C1,A1,A2,B1) ) ) ).
