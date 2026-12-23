%------------------------------------------------------------------------------
% File     : imo_sl_2008_g1b (original name: imo_sl_2008_g1b, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2008, G1b
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C1$, $A$, $B$ are collinear; $C2$, $A$, $B$ are collinear; $C$, $A$, $B1$ are
%            collinear; $C$, $A$, $B2$ are collinear; $C$, $A1$, $B$ are collinear; $C$, $A2$, $B$ are
%            collinear; $A2D = DH$; $B1E = EH$; $B2E = EH$; $C1F = FH$; $C2F = FH$; $DH = A1D$; $D$ is the
%            midpoint of $BC$; $E$ is the midpoint of $AC$; $F$ is the midpoint of $AB$; $AB \perp CH$;
%            $AC \perp BH$; $AH \perp BC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B1$, $C1$
%            are not collinear, $A1$, $B1$, $C1$ are not collinear, \ldots (27 in all). Then $C2$, $A1$, $B1$,
%            $C1$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2008_g1b
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 11.5 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 5.8 s / 12.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 42.9 s.
% Syntax   : Number of points        :   13
%            Number of premises      :   45 (  18 main;   27 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, midpoint, perpendicular, not_collinear, not_equal,
%                                      concyclic
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; h = orthocenter h a b c; d = midpoint d b c; e =
%            midpoint e a c; f = midpoint f a b; a1 = on_circle a1 d h, on_line a1 b c; a2 = on_circle a2 d h,
%            on_line a2 b c; b1 = on_circle b1 e h, on_line b1 c a; b2 = on_circle b2 e h, on_line b2 c a; c1
%            = on_circle c1 f h, on_line c1 a b; c2 = on_circle c2 f h, on_line c2 a b ? cyclic c1 c2 b1 a1
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 352 -> 45.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2008_g1b,conjecture,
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
        & not_collinear(A,B1,C1)
        & not_collinear(A1,B1,C1)
        & not_collinear(A1,B1,B2)
        & not_collinear(A1,A2,C2)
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
     => ( (concyclic(C2,A1,B1,C1)) ) ) ).
