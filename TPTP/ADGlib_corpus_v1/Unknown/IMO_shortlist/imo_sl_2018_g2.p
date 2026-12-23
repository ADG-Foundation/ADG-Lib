%------------------------------------------------------------------------------
% File     : imo_sl_2018_g2 (original name: imo_sl_2018_g2, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2018, G2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $X$, $B$, $P$ are collinear; $Y$, $C$, $P$ are collinear; $AC = AB$;
%            $\angle[MX,PX] = \angle[PY,MY]$; $M$ is the midpoint of $BC$; $AP \parallel BC$. Non-degeneracy:
%            $A$, $B$, $C$ are not collinear, $M$, $P$, $X$ are not collinear, $A$, $B$, $M$ are not
%            collinear, \ldots (53 in all). Then $Y$, $A$, $P$, $X$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2018_g2
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   59 (   6 main;   53 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., midpoint, parallel, not_collinear,
%                                      not_equal, concyclic
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = iso_triangle a b c; m = midpoint m b c; p = on_pline p a b c; x =
%            on_line x p b; y = on_line y p c, eqangle3 y m p x p m ? cyclic a p x y
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2018_g2,conjecture,
    ! [X,B,P,Y,C,A,M] :
      ( ( collinear(X,B,P)
        & collinear(Y,C,P)
        & congruent(A,C,A,B)
        & fullAngle(M,X,P,X) = fullAngle(P,Y,M,Y)
        & midpoint(M,B,C)
        & parallel(A,P,B,C)
        & not_collinear(A,B,C)
        & not_collinear(M,P,X)
        & not_collinear(A,B,M)
        & not_collinear(A,B,P)
        & not_collinear(A,B,X)
        & not_collinear(A,B,Y)
        & not_collinear(A,C,M)
        & not_collinear(A,C,P)
        & not_collinear(A,C,X)
        & not_collinear(A,C,Y)
        & not_collinear(A,M,P)
        & not_collinear(A,M,X)
        & not_collinear(A,M,Y)
        & not_collinear(A,P,X)
        & not_collinear(A,P,Y)
        & not_collinear(A,X,Y)
        & not_collinear(B,C,P)
        & not_collinear(B,C,X)
        & not_collinear(B,C,Y)
        & not_collinear(B,M,P)
        & not_collinear(B,M,X)
        & not_collinear(B,M,Y)
        & not_collinear(B,P,Y)
        & not_collinear(B,X,Y)
        & not_collinear(C,M,P)
        & not_collinear(C,M,X)
        & not_collinear(C,M,Y)
        & not_collinear(C,P,X)
        & not_collinear(C,X,Y)
        & not_collinear(M,P,Y)
        & not_collinear(M,X,Y)
        & not_collinear(P,X,Y)
        & not_equal(B,P)
        & not_equal(C,P)
        & (not_equal(B,C))
        & (not_equal(M,P))
        & (not_equal(P,X))
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,M)
        & not_equal(A,P)
        & not_equal(A,X)
        & not_equal(A,Y)
        & not_equal(B,M)
        & not_equal(B,X)
        & not_equal(B,Y)
        & not_equal(C,M)
        & not_equal(C,X)
        & not_equal(C,Y)
        & not_equal(M,X)
        & not_equal(M,Y)
        & not_equal(P,Y)
        & not_equal(X,Y) )
     => ( (concyclic(Y,A,P,X)) ) ) ).
