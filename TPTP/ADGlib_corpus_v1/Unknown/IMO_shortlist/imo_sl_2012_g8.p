%------------------------------------------------------------------------------
% File     : imo_sl_2012_g8 (original name: imo_sl_2012_g8, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2012, G8
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $Z$, $A$, $B$ are collinear; $Y$, $A$, $C$ are
%            collinear; $X$, $B$, $C$ are collinear; $Y$, $P$, $X$ are collinear; $Z$, $X$, $Y$ are collinear;
%            $X$, $A$, $P$, $Q$ are concyclic; $Y$, $B$, $P$, $Q$ are concyclic; $OP \perp XY$.
%            Non-degeneracy: $A$, $B$, $X$, $Y$ are not all collinear, $XY \nparallel AB$, $A$, $B$, $C$ are
%            not collinear, \ldots (115 in all). Then $\angle[CP,CQ] = \angle[PZ,QZ]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2012_g8
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  124 (   9 main;  115 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, concyclic, not_collinear4, not_parallel,
%                                      perpendicular, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; x = on_line x b c; y = on_line y c
%            a; z = intersection_ll z x y a b; p = foot p o x y; q = on_circum q a x p, on_circum q b y p ?
%            eqangle q c c p q z z p
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2012_g8,conjecture,
    ! [O,A,B,C,Z,Y,X,P,Q] :
      ( ( (circumcenter(O,A,B,C))
        & collinear(Z,A,B)
        & collinear(Y,A,C)
        & collinear(X,B,C)
        & collinear(Y,P,X)
        & collinear(Z,X,Y)
        & (concyclic(X,A,P,Q))
        & (concyclic(Y,B,P,Q))
        & not_collinear4(A,B,X,Y)
        & not_parallel(X,Y,A,B)
        & perpendicular(O,P,X,Y)
        & not_collinear(A,B,C)
        & not_collinear(A,P,X)
        & not_collinear(B,P,Y)
        & not_collinear(O,X,Y)
        & not_collinear(A,B,O)
        & not_collinear(A,B,P)
        & not_collinear(A,B,Q)
        & not_collinear(A,B,X)
        & not_collinear(A,B,Y)
        & not_collinear(A,C,O)
        & not_collinear(A,C,P)
        & not_collinear(A,C,Q)
        & not_collinear(A,C,X)
        & not_collinear(A,C,Z)
        & not_collinear(A,O,P)
        & not_collinear(A,O,Q)
        & not_collinear(A,O,X)
        & not_collinear(A,O,Y)
        & not_collinear(A,O,Z)
        & not_collinear(A,P,Q)
        & not_collinear(A,P,Y)
        & not_collinear(A,P,Z)
        & not_collinear(A,Q,X)
        & not_collinear(A,Q,Y)
        & not_collinear(A,Q,Z)
        & not_collinear(A,X,Y)
        & not_collinear(A,X,Z)
        & not_collinear(A,Y,Z)
        & not_collinear(B,C,O)
        & not_collinear(B,C,P)
        & not_collinear(B,C,Q)
        & not_collinear(B,C,Y)
        & not_collinear(B,C,Z)
        & not_collinear(B,O,P)
        & not_collinear(B,O,Q)
        & not_collinear(B,O,X)
        & not_collinear(B,O,Y)
        & not_collinear(B,O,Z)
        & not_collinear(B,P,Q)
        & not_collinear(B,P,X)
        & not_collinear(B,P,Z)
        & not_collinear(B,Q,X)
        & not_collinear(B,Q,Y)
        & not_collinear(B,Q,Z)
        & not_collinear(B,X,Y)
        & not_collinear(B,X,Z)
        & not_collinear(B,Y,Z)
        & not_collinear(C,O,P)
        & not_collinear(C,O,Q)
        & not_collinear(C,O,X)
        & not_collinear(C,O,Y)
        & not_collinear(C,O,Z)
        & not_collinear(C,P,Q)
        & not_collinear(C,P,X)
        & not_collinear(C,P,Y)
        & not_collinear(C,P,Z)
        & not_collinear(C,Q,X)
        & not_collinear(C,Q,Y)
        & not_collinear(C,Q,Z)
        & not_collinear(C,X,Y)
        & not_collinear(C,X,Z)
        & not_collinear(C,Y,Z)
        & not_collinear(O,P,Q)
        & not_collinear(O,P,X)
        & not_collinear(O,P,Y)
        & not_collinear(O,P,Z)
        & not_collinear(O,Q,X)
        & not_collinear(O,Q,Y)
        & not_collinear(O,Q,Z)
        & not_collinear(O,X,Z)
        & not_collinear(O,Y,Z)
        & not_collinear(P,Q,X)
        & not_collinear(P,Q,Y)
        & not_collinear(P,Q,Z)
        & not_collinear(Q,X,Y)
        & not_collinear(Q,X,Z)
        & not_collinear(Q,Y,Z)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(P,X)
        & not_equal(X,Y)
        & not_equal(A,O)
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(A,X)
        & not_equal(A,Y)
        & not_equal(A,Z)
        & not_equal(B,O)
        & not_equal(B,P)
        & not_equal(B,Q)
        & not_equal(B,X)
        & not_equal(B,Y)
        & not_equal(B,Z)
        & not_equal(C,O)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(C,X)
        & not_equal(C,Y)
        & not_equal(C,Z)
        & not_equal(O,P)
        & not_equal(O,Q)
        & not_equal(O,X)
        & not_equal(O,Y)
        & not_equal(O,Z)
        & not_equal(P,Q)
        & not_equal(P,Y)
        & not_equal(P,Z)
        & not_equal(Q,X)
        & not_equal(Q,Y)
        & not_equal(Q,Z)
        & not_equal(X,Z)
        & not_equal(Y,Z) )
     => ( fullAngle(C,P,C,Q) = fullAngle(P,Z,Q,Z) ) ) ).
