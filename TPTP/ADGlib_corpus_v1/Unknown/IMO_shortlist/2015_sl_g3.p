%------------------------------------------------------------------------------
% File     : 2015_sl_g3 (original name: imo_sl_2015_g3_variant, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2015, G3 (variant)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $H$, $A$, $B$ are collinear; $Y$, $A$, $D$ are collinear; $Z$, $A$, $D$ are
%            collinear; $P$, $B$, $D$ are collinear; $P$, $C$, $H$ are collinear; $Z$, $C$, $H$ are
%            collinear; $Y$, $C$, $Q$ are collinear; $AZ = DZ$; $BO = OQ$; $O$ is the midpoint of $BD$;
%            $AB \perp CH$; $AC \perp BC$; $OQ \perp PQ$. Non-degeneracy: $A$, $B$, $C$ are not collinear,
%            $A$, $B$, $D$ are not collinear, $A$, $B$, $O$ are not collinear, \ldots (151 in all). Order and
%            orientation: $HAC$ and $BDQ$ have the same orientation. Then $OY = BO$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2015_g3_variant
%
% Status   : Unknown
% Syntax   : Number of points        :   10
%            Number of premises      :  165 (  13 main;  151 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, congruent, midpoint, perpendicular, not_collinear,
%                                      not_equal, sameOrientation
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of IMO shortlist problems that were part of
%            the new_benchmark_50 from the original Newclid codebase, but with the JGEX formulations made by
%            the Newclid team.
%          : Newclid statement: c a b = r_triangle c a b; h = foot h c a b; z = on_line z c h; d = mirror d a
%            z; p = on_line p b d, on_line p c h; o = midpoint o b d; q = on_dia q p o, on_circle q o b; y =
%            on_line y a d, on_line y c q ? cong o y o b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 added sameOrientation(H,A,C,B,D,Q): chooses the configuration of the figure
%            for which the conjecture holds; found by a numerical search, not read off the source; without it
%            the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_2015_sl_g3,conjecture,
    ! [H,A,B,Y,D,Z,P,C,Q,O] :
      ( ( collinear(H,A,B)
        & collinear(Y,A,D)
        & collinear(Z,A,D)
        & collinear(P,B,D)
        & collinear(P,C,H)
        & collinear(Z,C,H)
        & collinear(Y,C,Q)
        & congruent(A,Z,D,Z)
        & congruent(B,O,O,Q)
        & midpoint(O,B,D)
        & perpendicular(A,B,C,H)
        & perpendicular(A,C,B,C)
        & perpendicular(O,Q,P,Q)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,O)
        & not_collinear(A,B,P)
        & not_collinear(A,B,Q)
        & not_collinear(A,B,Y)
        & not_collinear(A,B,Z)
        & not_collinear(A,C,D)
        & not_collinear(A,C,H)
        & not_collinear(A,C,O)
        & not_collinear(A,C,P)
        & not_collinear(A,C,Q)
        & not_collinear(A,C,Y)
        & not_collinear(A,C,Z)
        & not_collinear(A,D,H)
        & not_collinear(A,D,O)
        & not_collinear(A,D,P)
        & not_collinear(A,D,Q)
        & not_collinear(A,H,O)
        & not_collinear(A,H,P)
        & not_collinear(A,H,Q)
        & not_collinear(A,H,Y)
        & not_collinear(A,H,Z)
        & not_collinear(A,O,P)
        & not_collinear(A,O,Q)
        & not_collinear(A,O,Y)
        & not_collinear(A,O,Z)
        & not_collinear(A,P,Q)
        & not_collinear(A,P,Y)
        & not_collinear(A,P,Z)
        & not_collinear(A,Q,Y)
        & not_collinear(A,Q,Z)
        & not_collinear(B,C,D)
        & not_collinear(B,C,H)
        & not_collinear(B,C,O)
        & not_collinear(B,C,P)
        & not_collinear(B,C,Q)
        & not_collinear(B,C,Y)
        & not_collinear(B,C,Z)
        & not_collinear(B,D,H)
        & not_collinear(B,D,Q)
        & not_collinear(B,D,Y)
        & not_collinear(B,D,Z)
        & not_collinear(B,H,O)
        & not_collinear(B,H,P)
        & not_collinear(B,H,Q)
        & not_collinear(B,H,Y)
        & not_collinear(B,H,Z)
        & not_collinear(B,O,Q)
        & not_collinear(B,O,Y)
        & not_collinear(B,O,Z)
        & not_collinear(B,P,Q)
        & not_collinear(B,P,Y)
        & not_collinear(B,P,Z)
        & not_collinear(B,Q,Y)
        & not_collinear(B,Q,Z)
        & not_collinear(B,Y,Z)
        & not_collinear(C,D,H)
        & not_collinear(C,D,O)
        & not_collinear(C,D,P)
        & not_collinear(C,D,Q)
        & not_collinear(C,D,Y)
        & not_collinear(C,D,Z)
        & not_collinear(C,H,O)
        & not_collinear(C,H,Q)
        & not_collinear(C,H,Y)
        & not_collinear(C,O,P)
        & not_collinear(C,O,Q)
        & not_collinear(C,O,Y)
        & not_collinear(C,O,Z)
        & not_collinear(C,P,Q)
        & not_collinear(C,P,Y)
        & not_collinear(C,Q,Z)
        & not_collinear(C,Y,Z)
        & not_collinear(D,H,O)
        & not_collinear(D,H,P)
        & not_collinear(D,H,Q)
        & not_collinear(D,H,Y)
        & not_collinear(D,H,Z)
        & not_collinear(D,O,Q)
        & not_collinear(D,O,Y)
        & not_collinear(D,O,Z)
        & not_collinear(D,P,Q)
        & not_collinear(D,P,Y)
        & not_collinear(D,P,Z)
        & not_collinear(D,Q,Y)
        & not_collinear(D,Q,Z)
        & not_collinear(H,O,P)
        & not_collinear(H,O,Q)
        & not_collinear(H,O,Y)
        & not_collinear(H,O,Z)
        & not_collinear(H,P,Q)
        & not_collinear(H,P,Y)
        & not_collinear(H,Q,Y)
        & not_collinear(H,Q,Z)
        & not_collinear(H,Y,Z)
        & not_collinear(O,P,Q)
        & not_collinear(O,P,Y)
        & not_collinear(O,P,Z)
        & not_collinear(O,Q,Y)
        & not_collinear(O,Q,Z)
        & not_collinear(O,Y,Z)
        & not_collinear(P,Q,Y)
        & not_collinear(P,Q,Z)
        & not_collinear(P,Y,Z)
        & not_collinear(Q,Y,Z)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,D)
        & not_equal(C,H)
        & not_equal(C,Q)
        & (not_equal(A,Z))
        & (not_equal(B,O))
        & (not_equal(O,P))
        & not_equal(A,C)
        & not_equal(A,H)
        & not_equal(A,O)
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(A,Y)
        & not_equal(B,C)
        & not_equal(B,H)
        & not_equal(B,P)
        & not_equal(B,Q)
        & not_equal(B,Y)
        & not_equal(B,Z)
        & not_equal(C,D)
        & not_equal(C,O)
        & not_equal(C,P)
        & not_equal(C,Y)
        & not_equal(C,Z)
        & not_equal(D,H)
        & not_equal(D,O)
        & not_equal(D,P)
        & not_equal(D,Q)
        & not_equal(D,Y)
        & not_equal(D,Z)
        & not_equal(H,O)
        & not_equal(H,P)
        & not_equal(H,Q)
        & not_equal(H,Y)
        & not_equal(H,Z)
        & not_equal(O,Q)
        & not_equal(O,Y)
        & not_equal(O,Z)
        & not_equal(P,Q)
        & not_equal(P,Y)
        & not_equal(P,Z)
        & not_equal(Q,Y)
        & not_equal(Q,Z)
        & not_equal(Y,Z)
        & sameOrientation(H,A,C,B,D,Q) )
     => ( congruent(O,Y,B,O) ) ) ).
