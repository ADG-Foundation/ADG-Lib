%------------------------------------------------------------------------------
% File     : imo_sl_2022_g6 (original name: imo_sl_2022_g6, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2022, G6
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $A$, $B$ are collinear; $E$, $A$, $C$ are collinear; $Q$, $A$, $H$ are
%            collinear; $R$, $A$, $H$ are collinear; $H$, $B$, $C$ are collinear; $R$, $B$, $E$ are collinear;
%            $R$, $C$, $F$ are collinear; $Q$, $E$, $F$ are collinear; $\angle[AB,BC] = \angle[BK,AB]$;
%            $\angle[AC,BC] = \angle[CK,AC]$; $\angle[BC,BR] = \angle[BR,BP]$;
%            $\angle[BC,CR] = \angle[CR,CP]$; $AH \perp BC$. Non-degeneracy: $A$, $B$, $C$, $R$ are not all
%            collinear, $A$, $E$, $F$, $H$ are not all collinear, $AC \nparallel BR$, \ldots (159 in all).
%            Then $Q$, $K$, $P$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2022_g6
%
% Status   : Unknown
% Syntax   : Number of points        :   10
%            Number of premises      :  172 (  13 main;  159 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, fullAngle = ..., not_collinear4, not_parallel,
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
%          : Newclid statement: a b c = triangle a b c; h = foot h a b c; r = on_line r a h; p = angle_mirror
%            p c b r, angle_mirror p b c r; e = intersection_ll e a c b r; f = intersection_ll f a b c r; q =
%            intersection_ll q e f a h; k = angle_mirror k b c a, angle_mirror k c b a ? coll p q k
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2022_g6,conjecture,
    ! [F,A,B,E,C,Q,H,R,K,P] :
      ( ( collinear(F,A,B)
        & collinear(E,A,C)
        & collinear(Q,A,H)
        & collinear(R,A,H)
        & collinear(H,B,C)
        & collinear(R,B,E)
        & collinear(R,C,F)
        & collinear(Q,E,F)
        & fullAngle(A,B,B,C) = fullAngle(B,K,A,B)
        & fullAngle(A,C,B,C) = fullAngle(C,K,A,C)
        & fullAngle(B,C,B,R) = fullAngle(B,R,B,P)
        & fullAngle(B,C,C,R) = fullAngle(C,R,C,P)
        & not_collinear4(A,B,C,R)
        & not_collinear4(A,E,F,H)
        & not_parallel(A,C,B,R)
        & not_parallel(C,R,A,B)
        & not_parallel(E,F,A,H)
        & perpendicular(A,H,B,C)
        & not_collinear(A,B,C)
        & not_collinear(B,C,R)
        & not_collinear(A,B,E)
        & not_collinear(A,B,H)
        & not_collinear(A,B,K)
        & not_collinear(A,B,P)
        & not_collinear(A,B,Q)
        & not_collinear(A,B,R)
        & not_collinear(A,C,F)
        & not_collinear(A,C,H)
        & not_collinear(A,C,K)
        & not_collinear(A,C,P)
        & not_collinear(A,C,Q)
        & not_collinear(A,C,R)
        & not_collinear(A,E,F)
        & not_collinear(A,E,H)
        & not_collinear(A,E,K)
        & not_collinear(A,E,P)
        & not_collinear(A,E,Q)
        & not_collinear(A,E,R)
        & not_collinear(A,F,H)
        & not_collinear(A,F,K)
        & not_collinear(A,F,P)
        & not_collinear(A,F,Q)
        & not_collinear(A,F,R)
        & not_collinear(A,H,K)
        & not_collinear(A,H,P)
        & not_collinear(A,K,P)
        & not_collinear(A,K,Q)
        & not_collinear(A,K,R)
        & not_collinear(A,P,Q)
        & not_collinear(A,P,R)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,C,K)
        & not_collinear(B,C,P)
        & not_collinear(B,C,Q)
        & not_collinear(B,E,F)
        & not_collinear(B,E,H)
        & not_collinear(B,E,K)
        & not_collinear(B,E,P)
        & not_collinear(B,E,Q)
        & not_collinear(B,F,H)
        & not_collinear(B,F,K)
        & not_collinear(B,F,P)
        & not_collinear(B,F,Q)
        & not_collinear(B,F,R)
        & not_collinear(B,H,K)
        & not_collinear(B,H,P)
        & not_collinear(B,H,Q)
        & not_collinear(B,H,R)
        & not_collinear(B,K,P)
        & not_collinear(B,K,Q)
        & not_collinear(B,K,R)
        & not_collinear(B,P,Q)
        & not_collinear(B,P,R)
        & not_collinear(B,Q,R)
        & not_collinear(C,E,F)
        & not_collinear(C,E,H)
        & not_collinear(C,E,K)
        & not_collinear(C,E,P)
        & not_collinear(C,E,Q)
        & not_collinear(C,E,R)
        & not_collinear(C,F,H)
        & not_collinear(C,F,K)
        & not_collinear(C,F,P)
        & not_collinear(C,F,Q)
        & not_collinear(C,H,K)
        & not_collinear(C,H,P)
        & not_collinear(C,H,Q)
        & not_collinear(C,H,R)
        & not_collinear(C,K,P)
        & not_collinear(C,K,Q)
        & not_collinear(C,K,R)
        & not_collinear(C,P,Q)
        & not_collinear(C,P,R)
        & not_collinear(C,Q,R)
        & not_collinear(E,F,H)
        & not_collinear(E,F,K)
        & not_collinear(E,F,P)
        & not_collinear(E,F,R)
        & not_collinear(E,H,K)
        & not_collinear(E,H,P)
        & not_collinear(E,H,Q)
        & not_collinear(E,H,R)
        & not_collinear(E,K,P)
        & not_collinear(E,K,Q)
        & not_collinear(E,K,R)
        & not_collinear(E,P,Q)
        & not_collinear(E,P,R)
        & not_collinear(E,Q,R)
        & not_collinear(F,H,K)
        & not_collinear(F,H,P)
        & not_collinear(F,H,Q)
        & not_collinear(F,H,R)
        & not_collinear(F,K,P)
        & not_collinear(F,K,Q)
        & not_collinear(F,K,R)
        & not_collinear(F,P,Q)
        & not_collinear(F,P,R)
        & not_collinear(F,Q,R)
        & not_collinear(H,K,P)
        & not_collinear(H,K,Q)
        & not_collinear(H,K,R)
        & not_collinear(H,P,Q)
        & not_collinear(H,P,R)
        & not_collinear(K,P,R)
        & not_collinear(K,Q,R)
        & not_collinear(P,Q,R)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,H)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(C,F)
        & not_equal(E,F)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,K)
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(A,R)
        & not_equal(B,F)
        & not_equal(B,H)
        & not_equal(B,K)
        & not_equal(B,P)
        & not_equal(B,Q)
        & not_equal(B,R)
        & not_equal(C,E)
        & not_equal(C,H)
        & not_equal(C,K)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(C,R)
        & not_equal(E,H)
        & not_equal(E,K)
        & not_equal(E,P)
        & not_equal(E,Q)
        & not_equal(E,R)
        & not_equal(F,H)
        & not_equal(F,K)
        & not_equal(F,P)
        & not_equal(F,Q)
        & not_equal(F,R)
        & not_equal(H,K)
        & not_equal(H,P)
        & not_equal(H,Q)
        & not_equal(H,R)
        & not_equal(K,P)
        & not_equal(K,Q)
        & not_equal(K,R)
        & not_equal(P,Q)
        & not_equal(P,R)
        & not_equal(Q,R) )
     => ( collinear(Q,K,P) ) ) ).
