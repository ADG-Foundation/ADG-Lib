%------------------------------------------------------------------------------
% File     : imo_sl_2006_g5a (original name: imo_sl_2006_g5a, larger_imo_eval.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2006, G5a
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$, $A$, $B$ are collinear; $D$, $A1$, $B1$ are collinear; $J$, $D$, $E$ are
%            collinear; $A1J = B1J$; $A1J = C1J$; $A1B1 \parallel C1J$; $AB1 \perp B1J$; $AC1 \perp C1J$;
%            $A1B \perp A1J$; $A1C \perp A1J$; $BC1 \perp C1J$; $B1C \perp B1J$; $C1E \perp DJ$.
%            Non-degeneracy: $C1$, $D$, $J$ are not collinear, $A$, $B$, $C$ are not collinear, $A$, $B$, $J$
%            are not collinear, \ldots (40 in all). Order and orientation: $ACC1$ and $BEC1$ have the same
%            orientation; \ldots (3 in all). Then $A1E \perp BE$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/larger_imo_eval.txt, entry imo_sl_2006_g5a
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 2.2 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.4 s / 5.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    9
%            Number of premises      :   56 (  13 main;   40 non-degeneracy;    3 order/orientation)
%            Predicates used         : collinear, congruent, parallel, perpendicular, sameOrientation,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset larger_imo_eval.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: j a1 b1 = iso_triangle j a1 b1; c1 = on_circle c1 j a1, on_pline c1 j a1 b1; c
%            = on_tline c a1 a1 j, on_tline c b1 b1 j; a = on_tline a b1 b1 j, on_tline a c1 c1 j; b =
%            on_tline b a1 a1 j, on_tline b c1 c1 j; d = intersection_ll d a b a1 b1; e = foot e c1 d j ? perp
%            b e e a1
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 138 -> 56.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2006_g5a,conjecture,
    ! [D,A,B,A1,B1,J,E,C1,C] :
      ( ( collinear(D,A,B)
        & collinear(D,A1,B1)
        & collinear(J,D,E)
        & congruent(A1,J,B1,J)
        & congruent(A1,J,C1,J)
        & parallel(A1,B1,C1,J)
        & perpendicular(A,B1,B1,J)
        & perpendicular(A,C1,C1,J)
        & perpendicular(A1,B,A1,J)
        & perpendicular(A1,C,A1,J)
        & perpendicular(B,C1,C1,J)
        & perpendicular(B1,C,B1,J)
        & perpendicular(C1,E,D,J)
        & sameOrientation(A,C,C1,B,E,C1)
        & sameOrientation(A1,D,E,B1,E,J)
        & sameOrientation(A,C,C1,B1,J,E)
        & not_collinear(C1,D,J)
        & not_collinear(A,B,C)
        & not_collinear(A,B,J)
        & not_collinear(A,J,B1)
        & not_collinear(B,C,J)
        & not_collinear(B,J,A1)
        & not_collinear(B,A1,C1)
        & not_collinear(C,J,A1)
        & not_collinear(C,J,B1)
        & not_collinear(D,E,C1)
        & not_collinear(D,A1,C1)
        & not_equal(A,B)
        & not_equal(A1,B1)
        & not_equal(D,E)
        & not_equal(A1,J)
        & not_equal(B1,J)
        & not_equal(C1,J)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,J)
        & not_equal(A,B1)
        & not_equal(A,C1)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,J)
        & not_equal(B,A1)
        & not_equal(B,C1)
        & not_equal(C,J)
        & not_equal(C,A1)
        & not_equal(C,B1)
        & not_equal(D,J)
        & not_equal(D,A1)
        & not_equal(D,B1)
        & not_equal(D,C1)
        & not_equal(E,J)
        & not_equal(E,A1)
        & not_equal(E,C1)
        & not_equal(A1,C1)
        & not_equal(B1,C1) )
     => ( perpendicular(A1,E,B,E) ) ) ).
