%------------------------------------------------------------------------------
% File     : imo_sl_2014_g4 (original name: imo_sl_2014_g4, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2014, G4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$, $A$, $B$ are collinear; $Y$, $B$, $X$ are collinear; $P$, $C$, $M$ are
%            collinear; $BX = CP$; $CM = BY$; $P$, $A$, $B$, $C$ are concyclic; $Q$, $A$, $M$, $P$ are
%            concyclic; $Q$, $B$, $C$, $M$ are concyclic; $AX \parallel DY$. Non-degeneracy:
%            $BX \nparallel AX$, $A$, $B$, $C$ are not collinear, $A$, $D$, $X$ are not collinear, \ldots
%            (118 in all). Order and orientation: $DBC$ and $BCQ$ have the same orientation. Then
%            $\angle[AB,BC] = \angle[DQ,BQ]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2014_g4
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  128 (   9 main;  118 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, congruent, concyclic, not_parallel, parallel, not_collinear,
%                                      not_equal, fullAngle = ..., sameOrientation
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; p = on_circum p a b c; d = on_line d a b; x =
%            eqdistance x b c p; y = intersection_lp y b x d a x; m = on_line m c p, eqdistance m c y b; q =
%            on_circum q a m p, on_circum q b m c ? eqangle d q q b a b b c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 added sameOrientation(D,B,C,B,C,Q): chooses the configuration of the figure
%            for which the conjecture holds; found by a numerical search, not read off the source; without it
%            the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2014_g4,conjecture,
    ! [D,A,B,Y,X,P,C,M,Q] :
      ( ( collinear(D,A,B)
        & collinear(Y,B,X)
        & collinear(P,C,M)
        & congruent(B,X,C,P)
        & congruent(C,M,B,Y)
        & (concyclic(P,A,B,C))
        & (concyclic(Q,A,M,P))
        & (concyclic(Q,B,C,M))
        & not_parallel(B,X,A,X)
        & parallel(A,X,D,Y)
        & not_collinear(A,B,C)
        & not_collinear(A,D,X)
        & not_collinear(A,M,P)
        & not_collinear(B,C,M)
        & not_collinear(B,D,X)
        & not_collinear(A,B,M)
        & not_collinear(A,B,P)
        & not_collinear(A,B,Q)
        & not_collinear(A,B,X)
        & not_collinear(A,B,Y)
        & not_collinear(A,C,D)
        & not_collinear(A,C,M)
        & not_collinear(A,C,P)
        & not_collinear(A,C,Q)
        & not_collinear(A,C,X)
        & not_collinear(A,C,Y)
        & not_collinear(A,D,M)
        & not_collinear(A,D,P)
        & not_collinear(A,D,Q)
        & not_collinear(A,D,Y)
        & not_collinear(A,M,Q)
        & not_collinear(A,M,X)
        & not_collinear(A,M,Y)
        & not_collinear(A,P,Q)
        & not_collinear(A,P,X)
        & not_collinear(A,P,Y)
        & not_collinear(A,Q,X)
        & not_collinear(A,Q,Y)
        & not_collinear(A,X,Y)
        & not_collinear(B,C,D)
        & not_collinear(B,C,P)
        & not_collinear(B,C,Q)
        & not_collinear(B,C,X)
        & not_collinear(B,C,Y)
        & not_collinear(B,D,M)
        & not_collinear(B,D,P)
        & not_collinear(B,D,Q)
        & not_collinear(B,D,Y)
        & not_collinear(B,M,P)
        & not_collinear(B,M,Q)
        & not_collinear(B,M,X)
        & not_collinear(B,M,Y)
        & not_collinear(B,P,Q)
        & not_collinear(B,P,X)
        & not_collinear(B,P,Y)
        & not_collinear(B,Q,X)
        & not_collinear(B,Q,Y)
        & not_collinear(C,D,M)
        & not_collinear(C,D,P)
        & not_collinear(C,D,Q)
        & not_collinear(C,D,X)
        & not_collinear(C,D,Y)
        & not_collinear(C,M,Q)
        & not_collinear(C,M,X)
        & not_collinear(C,M,Y)
        & not_collinear(C,P,Q)
        & not_collinear(C,P,X)
        & not_collinear(C,P,Y)
        & not_collinear(C,Q,X)
        & not_collinear(C,Q,Y)
        & not_collinear(C,X,Y)
        & not_collinear(D,M,P)
        & not_collinear(D,M,Q)
        & not_collinear(D,M,X)
        & not_collinear(D,M,Y)
        & not_collinear(D,P,Q)
        & not_collinear(D,P,X)
        & not_collinear(D,P,Y)
        & not_collinear(D,Q,X)
        & not_collinear(D,Q,Y)
        & not_collinear(D,X,Y)
        & not_collinear(M,P,Q)
        & not_collinear(M,P,X)
        & not_collinear(M,P,Y)
        & not_collinear(M,Q,X)
        & not_collinear(M,Q,Y)
        & not_collinear(M,X,Y)
        & not_collinear(P,Q,X)
        & not_collinear(P,Q,Y)
        & not_collinear(P,X,Y)
        & not_collinear(Q,X,Y)
        & not_equal(A,B)
        & not_equal(B,X)
        & not_equal(C,M)
        & (not_equal(B,Y))
        & (not_equal(C,P))
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,M)
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(A,X)
        & not_equal(A,Y)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,M)
        & not_equal(B,P)
        & not_equal(B,Q)
        & not_equal(C,D)
        & not_equal(C,Q)
        & not_equal(C,X)
        & not_equal(C,Y)
        & not_equal(D,M)
        & not_equal(D,P)
        & not_equal(D,Q)
        & not_equal(D,X)
        & not_equal(D,Y)
        & not_equal(M,P)
        & not_equal(M,Q)
        & not_equal(M,X)
        & not_equal(M,Y)
        & not_equal(P,Q)
        & not_equal(P,X)
        & not_equal(P,Y)
        & not_equal(Q,X)
        & not_equal(Q,Y)
        & not_equal(X,Y)
        & sameOrientation(D,B,C,B,C,Q) )
     => ( fullAngle(A,B,B,C) = fullAngle(D,Q,B,Q) ) ) ).
