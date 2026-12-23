%------------------------------------------------------------------------------
% File     : imo_sl_2018_g6 (original name: imo_sl_2018_g6, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2018, G6
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$, $A$, $B$ are collinear; $F$, $A$, $D$ are collinear; $F$, $B$, $C$ are
%            collinear; $E$, $C$, $D$ are collinear; $X$, $A$, $C$, $E$ are concyclic; $X$, $B$, $D$, $F$ are
%            concyclic; $\frac{AB}{AD} = \frac{BC}{CD}$. Non-degeneracy: $A$, $B$, $C$, $D$ are not all
%            collinear, $AB \nparallel CD$, $AD \nparallel BC$, \ldots (55 in all). Order and orientation:
%            $EAC$ and $AXC$ have the same orientation. Then $\angle[AX,BX] = \angle[DX,CX]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2018_g6
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   63 (   7 main;   55 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, concyclic, ratio = ..., not_collinear4, not_parallel,
%                                      not_collinear, not_equal, fullAngle = ..., sameOrientation
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; d = eqratio6 d a c b a b c; e = intersection_ll e a b
%            c d; f = intersection_ll f b c d a; x = on_circum x a e c, on_circum x b f d ? eqangle a x x b d
%            x x c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 added sameOrientation(E,A,C,A,X,C): chooses the configuration of the figure
%            for which the conjecture holds; found by a numerical search, not read off the source; without it
%            the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2018_g6,conjecture,
    ! [E,A,B,F,D,C,X] :
      ( ( collinear(E,A,B)
        & collinear(F,A,D)
        & collinear(F,B,C)
        & collinear(E,C,D)
        & (concyclic(X,A,C,E))
        & (concyclic(X,B,D,F))
        & ratio(length(A,B),length(A,D)) = ratio(length(B,C),length(C,D))
        & not_collinear4(A,B,C,D)
        & not_parallel(A,B,C,D)
        & not_parallel(A,D,B,C)
        & not_collinear(A,C,E)
        & not_collinear(B,D,F)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,F)
        & not_collinear(A,B,X)
        & not_collinear(A,C,D)
        & not_collinear(A,C,F)
        & not_collinear(A,C,X)
        & not_collinear(A,D,E)
        & not_collinear(A,D,X)
        & not_collinear(A,E,F)
        & not_collinear(A,E,X)
        & not_collinear(A,F,X)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,X)
        & not_collinear(B,D,E)
        & not_collinear(B,D,X)
        & not_collinear(B,E,F)
        & not_collinear(B,E,X)
        & not_collinear(B,F,X)
        & not_collinear(C,D,F)
        & not_collinear(C,D,X)
        & not_collinear(C,E,F)
        & not_collinear(C,E,X)
        & not_collinear(C,F,X)
        & not_collinear(D,E,F)
        & not_collinear(D,E,X)
        & not_collinear(D,F,X)
        & not_collinear(E,F,X)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,X)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,X)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,X)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,X)
        & not_equal(E,F)
        & not_equal(E,X)
        & not_equal(F,X)
        & sameOrientation(E,A,C,A,X,C) )
     => ( fullAngle(A,X,B,X) = fullAngle(D,X,C,X) ) ) ).
