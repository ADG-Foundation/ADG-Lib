%------------------------------------------------------------------------------
% File     : imo_sl_2017_g3 (original name: imo_sl_2017_g3, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2017, G3
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $W$ is the circumcenter of $HPQ$; $P$, $A$, $O$ are
%            collinear; $Q$, $A$, $O$ are collinear; $P$, $B$, $H$ are collinear; $Q$, $C$, $H$ are collinear;
%            $M$ is the midpoint of $BC$; $AB \perp CH$; $AC \perp BH$; $AH \perp BC$. Non-degeneracy: $A$,
%            $B$, $H$, $O$ are not all collinear, $A$, $C$, $H$, $O$ are not all collinear,
%            $BH \nparallel AO$, \ldots (116 in all). Then $W$, $A$, $M$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2017_g3
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  126 (  10 main;  116 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, midpoint, not_collinear4, not_parallel,
%                                      perpendicular, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; h = orthocenter h a b c; p =
%            intersection_ll p o a b h; q = intersection_ll q o a c h; w = circle w p q h; m = midpoint m b c
%            ? coll a m w
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2017_g3,conjecture,
    ! [O,A,B,C,W,H,P,Q,M] :
      ( ( (circumcenter(O,A,B,C))
        & (circumcenter(W,H,P,Q))
        & collinear(P,A,O)
        & collinear(Q,A,O)
        & collinear(P,B,H)
        & collinear(Q,C,H)
        & midpoint(M,B,C)
        & not_collinear4(A,B,H,O)
        & not_collinear4(A,C,H,O)
        & not_parallel(B,H,A,O)
        & not_parallel(C,H,A,O)
        & perpendicular(A,B,C,H)
        & perpendicular(A,C,B,H)
        & perpendicular(A,H,B,C)
        & not_collinear(A,B,C)
        & not_collinear(H,P,Q)
        & not_collinear(A,B,H)
        & not_collinear(A,B,M)
        & not_collinear(A,B,O)
        & not_collinear(A,B,P)
        & not_collinear(A,B,Q)
        & not_collinear(A,B,W)
        & not_collinear(A,C,H)
        & not_collinear(A,C,M)
        & not_collinear(A,C,O)
        & not_collinear(A,C,P)
        & not_collinear(A,C,Q)
        & not_collinear(A,C,W)
        & not_collinear(A,H,M)
        & not_collinear(A,H,O)
        & not_collinear(A,H,P)
        & not_collinear(A,H,Q)
        & not_collinear(A,H,W)
        & not_collinear(A,M,O)
        & not_collinear(A,M,P)
        & not_collinear(A,M,Q)
        & not_collinear(A,O,W)
        & not_collinear(A,P,W)
        & not_collinear(A,Q,W)
        & not_collinear(B,C,H)
        & not_collinear(B,C,O)
        & not_collinear(B,C,P)
        & not_collinear(B,C,Q)
        & not_collinear(B,C,W)
        & not_collinear(B,H,M)
        & not_collinear(B,H,O)
        & not_collinear(B,H,Q)
        & not_collinear(B,H,W)
        & not_collinear(B,M,O)
        & not_collinear(B,M,P)
        & not_collinear(B,M,Q)
        & not_collinear(B,M,W)
        & not_collinear(B,O,P)
        & not_collinear(B,O,Q)
        & not_collinear(B,O,W)
        & not_collinear(B,P,Q)
        & not_collinear(B,P,W)
        & not_collinear(B,Q,W)
        & not_collinear(C,H,M)
        & not_collinear(C,H,O)
        & not_collinear(C,H,P)
        & not_collinear(C,H,W)
        & not_collinear(C,M,O)
        & not_collinear(C,M,P)
        & not_collinear(C,M,Q)
        & not_collinear(C,M,W)
        & not_collinear(C,O,P)
        & not_collinear(C,O,Q)
        & not_collinear(C,O,W)
        & not_collinear(C,P,Q)
        & not_collinear(C,P,W)
        & not_collinear(C,Q,W)
        & not_collinear(H,M,O)
        & not_collinear(H,M,P)
        & not_collinear(H,M,Q)
        & not_collinear(H,M,W)
        & not_collinear(H,O,P)
        & not_collinear(H,O,Q)
        & not_collinear(H,O,W)
        & not_collinear(H,P,W)
        & not_collinear(H,Q,W)
        & not_collinear(M,O,P)
        & not_collinear(M,O,Q)
        & not_collinear(M,O,W)
        & not_collinear(M,P,Q)
        & not_collinear(M,P,W)
        & not_collinear(M,Q,W)
        & not_collinear(O,P,W)
        & not_collinear(O,Q,W)
        & not_collinear(P,Q,W)
        & not_equal(A,O)
        & not_equal(B,H)
        & not_equal(C,H)
        & (not_equal(B,C))
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,H)
        & not_equal(A,M)
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(A,W)
        & not_equal(B,M)
        & not_equal(B,O)
        & not_equal(B,P)
        & not_equal(B,Q)
        & not_equal(B,W)
        & not_equal(C,M)
        & not_equal(C,O)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(C,W)
        & not_equal(H,M)
        & not_equal(H,O)
        & not_equal(H,P)
        & not_equal(H,Q)
        & not_equal(H,W)
        & not_equal(M,O)
        & not_equal(M,P)
        & not_equal(M,Q)
        & not_equal(M,W)
        & not_equal(O,P)
        & not_equal(O,Q)
        & not_equal(O,W)
        & not_equal(P,Q)
        & not_equal(P,W)
        & not_equal(Q,W) )
     => ( collinear(W,A,M) ) ) ).
