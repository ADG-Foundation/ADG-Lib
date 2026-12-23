%------------------------------------------------------------------------------
% File     : imo_sl_2006_g4 (original name: imo_sl_2006_g4, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2006, G4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $K$, $A$, $B$ are collinear; $D$, $A$, $C$ are collinear; $L$, $A$, $C$ are
%            collinear; $P$, $A$, $J$ are collinear; $X$, $B$, $C$ are collinear; $P$, $K$, $L$ are
%            collinear; $AB = BD$; $IK = IL$; $IX = IL$; $\angle[AB,AI] = \angle[AI,AC]$;
%            $\angle[AB,BI] = \angle[BI,BC]$; $\angle[AC,CI] = \angle[CI,BC]$;
%            $\angle[BC,BJ] = \angle[BJ,BD]$; $\angle[BC,CJ] = \angle[CJ,CD]$;
%            $\angle[BD,DJ] = \angle[DJ,CD]$; $AB \perp IK$; $AC \perp IL$; $BC \perp IX$. Non-degeneracy:
%            $A$, $J$, $K$, $L$ are not all collinear, $AJ \nparallel KL$, $A$, $B$, $C$ are not collinear,
%            \ldots (158 in all). Order and orientation: $ABI$ and $ABC$ have the same orientation; $BCI$ and
%            $ABC$ have the same orientation; \ldots (7 in all). Then $JP = AP$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2006_g4
%
% Status   : Unknown
% Syntax   : Number of points        :   10
%            Number of premises      :  183 (  18 main;  158 non-degeneracy;    7 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., not_collinear4, not_parallel,
%                                      perpendicular, not_collinear, not_equal, sameOrientation, between
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; d = eqdistance d b b a, on_line d a c; x l k i =
%            incenter2 x l k i a b c; j = incenter j b c d; p = intersection_ll p a j k l ? cong a p p j
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 added sameOrientation(A,B,I,A,B,C), sameOrientation(B,C,I,A,B,C),
%            sameOrientation(C,A,I,A,B,C), sameOrientation(B,C,J,B,C,D), sameOrientation(C,D,J,B,C,D),
%            sameOrientation(D,B,J,B,C,D), between(A,D,C): I and J are incentres, not excentres, and D is on
%            the segment AC; without them the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2006_g4,conjecture,
    ! [K,A,B,D,C,L,P,J,X,I] :
      ( ( collinear(K,A,B)
        & collinear(D,A,C)
        & collinear(L,A,C)
        & collinear(P,A,J)
        & collinear(X,B,C)
        & collinear(P,K,L)
        & congruent(A,B,B,D)
        & congruent(I,K,I,L)
        & congruent(I,X,I,L)
        & fullAngle(A,B,A,I) = fullAngle(A,I,A,C)
        & fullAngle(A,B,B,I) = fullAngle(B,I,B,C)
        & fullAngle(A,C,C,I) = fullAngle(C,I,B,C)
        & fullAngle(B,C,B,J) = fullAngle(B,J,B,D)
        & fullAngle(B,C,C,J) = fullAngle(C,J,C,D)
        & fullAngle(B,D,D,J) = fullAngle(D,J,C,D)
        & not_collinear4(A,J,K,L)
        & not_parallel(A,J,K,L)
        & perpendicular(A,B,I,K)
        & perpendicular(A,C,I,L)
        & perpendicular(B,C,I,X)
        & not_collinear(A,B,C)
        & not_collinear(B,C,D)
        & not_collinear(A,B,D)
        & not_collinear(A,B,I)
        & not_collinear(A,B,J)
        & not_collinear(A,B,L)
        & not_collinear(A,B,P)
        & not_collinear(A,B,X)
        & not_collinear(A,C,I)
        & not_collinear(A,C,J)
        & not_collinear(A,C,K)
        & not_collinear(A,C,P)
        & not_collinear(A,C,X)
        & not_collinear(A,D,I)
        & not_collinear(A,D,J)
        & not_collinear(A,D,K)
        & not_collinear(A,D,P)
        & not_collinear(A,D,X)
        & not_collinear(A,I,J)
        & not_collinear(A,I,K)
        & not_collinear(A,I,L)
        & not_collinear(A,I,P)
        & not_collinear(A,I,X)
        & not_collinear(A,J,K)
        & not_collinear(A,J,L)
        & not_collinear(A,J,X)
        & not_collinear(A,K,L)
        & not_collinear(A,K,P)
        & not_collinear(A,K,X)
        & not_collinear(A,L,P)
        & not_collinear(A,L,X)
        & not_collinear(A,P,X)
        & not_collinear(B,C,I)
        & not_collinear(B,C,J)
        & not_collinear(B,C,K)
        & not_collinear(B,C,L)
        & not_collinear(B,C,P)
        & not_collinear(B,D,I)
        & not_collinear(B,D,J)
        & not_collinear(B,D,K)
        & not_collinear(B,D,L)
        & not_collinear(B,D,P)
        & not_collinear(B,D,X)
        & not_collinear(B,I,J)
        & not_collinear(B,I,K)
        & not_collinear(B,I,L)
        & not_collinear(B,I,P)
        & not_collinear(B,I,X)
        & not_collinear(B,J,K)
        & not_collinear(B,J,L)
        & not_collinear(B,J,P)
        & not_collinear(B,J,X)
        & not_collinear(B,K,L)
        & not_collinear(B,K,P)
        & not_collinear(B,K,X)
        & not_collinear(B,L,P)
        & not_collinear(B,L,X)
        & not_collinear(B,P,X)
        & not_collinear(C,D,I)
        & not_collinear(C,D,J)
        & not_collinear(C,D,K)
        & not_collinear(C,D,P)
        & not_collinear(C,D,X)
        & not_collinear(C,I,K)
        & not_collinear(C,I,L)
        & not_collinear(C,I,P)
        & not_collinear(C,I,X)
        & not_collinear(C,J,K)
        & not_collinear(C,J,L)
        & not_collinear(C,J,P)
        & not_collinear(C,J,X)
        & not_collinear(C,K,L)
        & not_collinear(C,K,P)
        & not_collinear(C,K,X)
        & not_collinear(C,L,P)
        & not_collinear(C,L,X)
        & not_collinear(C,P,X)
        & not_collinear(D,I,J)
        & not_collinear(D,I,K)
        & not_collinear(D,I,L)
        & not_collinear(D,I,P)
        & not_collinear(D,I,X)
        & not_collinear(D,J,K)
        & not_collinear(D,J,L)
        & not_collinear(D,J,P)
        & not_collinear(D,J,X)
        & not_collinear(D,K,L)
        & not_collinear(D,K,P)
        & not_collinear(D,K,X)
        & not_collinear(D,L,P)
        & not_collinear(D,L,X)
        & not_collinear(D,P,X)
        & not_collinear(I,J,K)
        & not_collinear(I,J,L)
        & not_collinear(I,J,P)
        & not_collinear(I,J,X)
        & not_collinear(I,K,L)
        & not_collinear(I,K,P)
        & not_collinear(I,K,X)
        & not_collinear(I,L,P)
        & not_collinear(I,L,X)
        & not_collinear(I,P,X)
        & not_collinear(J,K,L)
        & not_collinear(J,K,P)
        & not_collinear(J,K,X)
        & not_collinear(J,L,P)
        & not_collinear(J,L,X)
        & not_collinear(J,P,X)
        & not_collinear(K,L,X)
        & not_collinear(K,P,X)
        & not_collinear(L,P,X)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,J)
        & not_equal(B,C)
        & not_equal(K,L)
        & not_equal(A,D)
        & not_equal(A,I)
        & not_equal(A,K)
        & not_equal(A,L)
        & not_equal(A,P)
        & not_equal(A,X)
        & not_equal(B,D)
        & not_equal(B,I)
        & not_equal(B,J)
        & not_equal(B,K)
        & not_equal(B,L)
        & not_equal(B,P)
        & not_equal(B,X)
        & not_equal(C,D)
        & not_equal(C,I)
        & not_equal(C,J)
        & not_equal(C,K)
        & not_equal(C,L)
        & not_equal(C,P)
        & not_equal(C,X)
        & not_equal(D,I)
        & not_equal(D,J)
        & not_equal(D,K)
        & not_equal(D,L)
        & not_equal(D,P)
        & not_equal(D,X)
        & not_equal(I,J)
        & not_equal(I,K)
        & not_equal(I,L)
        & not_equal(I,P)
        & not_equal(I,X)
        & not_equal(J,K)
        & not_equal(J,L)
        & not_equal(J,P)
        & not_equal(J,X)
        & not_equal(K,P)
        & not_equal(K,X)
        & not_equal(L,P)
        & not_equal(L,X)
        & not_equal(P,X)
        & sameOrientation(A,B,I,A,B,C)
        & sameOrientation(B,C,I,A,B,C)
        & sameOrientation(C,A,I,A,B,C)
        & sameOrientation(B,C,J,B,C,D)
        & sameOrientation(C,D,J,B,C,D)
        & sameOrientation(D,B,J,B,C,D)
        & between(A,D,C) )
     => ( congruent(J,P,A,P) ) ) ).
