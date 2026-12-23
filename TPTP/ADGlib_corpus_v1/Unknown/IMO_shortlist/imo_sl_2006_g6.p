%------------------------------------------------------------------------------
% File     : imo_sl_2006_g6 (original name: imo_sl_2006_g6, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2006, G6
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $X$, $A$, $O1$ are collinear; $X$, $B$, $O2$ are collinear; $EI = DI$; $EI = FI$;
%            $EO = AO$; $EO = BO$; $\angle[IO,OO1] = \angle[OO2,IO]$; $\angle[IO1,OO1] = \angle[O1O2,IO1]$;
%            $\angle[IO2,OO2] = \angle[O1O2,IO2]$; $O1O2 \parallel AO$; $O1O2 \parallel BO$; $D$ is the foot
%            of the perpendicular from $I$ to $O1O2$; $E$ is the foot of the perpendicular from $I$ to $OO1$;
%            $F$ is the foot of the perpendicular from $I$ to $OO2$. Non-degeneracy: $A$, $B$, $O1$, $O2$ are
%            not all collinear, $AO1 \nparallel BO2$, $O$, $O1$, $O2$ are not collinear, \ldots (157 in all).
%            Then $X$, $E$, $F$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2006_g6
%
% Status   : Unknown
% Syntax   : Number of points        :   10
%            Number of premises      :  171 (  14 main;  157 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., not_collinear4, not_parallel,
%                                      parallel, foot, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: o1 o2 o = triangle o1 o2 o; d e f i = excenter2 d e f i o o2 o1; a = on_circle
%            a o e, on_pline a o o1 o2; b = on_circle b o e, on_pline b o o1 o2; x = intersection_ll x a o1 b
%            o2 ? coll x e f
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2006_g6,conjecture,
    ! [X,A,O1,B,O2,E,I,D,F,O] :
      ( ( collinear(X,A,O1)
        & collinear(X,B,O2)
        & congruent(E,I,D,I)
        & congruent(E,I,F,I)
        & congruent(E,O,A,O)
        & congruent(E,O,B,O)
        & fullAngle(I,O,O,O1) = fullAngle(O,O2,I,O)
        & fullAngle(I,O1,O,O1) = fullAngle(O1,O2,I,O1)
        & fullAngle(I,O2,O,O2) = fullAngle(O1,O2,I,O2)
        & not_collinear4(A,B,O1,O2)
        & not_parallel(A,O1,B,O2)
        & parallel(O1,O2,A,O)
        & parallel(O1,O2,B,O)
        & foot(D,I,O1,O2)
        & foot(E,I,O,O1)
        & foot(F,I,O,O2)
        & not_collinear(O,O1,O2)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,B,I)
        & not_collinear(A,B,X)
        & not_collinear(A,B,O1)
        & not_collinear(A,B,O2)
        & not_collinear(A,D,E)
        & not_collinear(A,D,I)
        & not_collinear(A,D,O)
        & not_collinear(A,D,X)
        & not_collinear(A,D,O1)
        & not_collinear(A,D,O2)
        & not_collinear(A,E,F)
        & not_collinear(A,E,I)
        & not_collinear(A,E,O)
        & not_collinear(A,E,X)
        & not_collinear(A,E,O1)
        & not_collinear(A,E,O2)
        & not_collinear(A,F,I)
        & not_collinear(A,F,O)
        & not_collinear(A,F,X)
        & not_collinear(A,F,O1)
        & not_collinear(A,F,O2)
        & not_collinear(A,I,O)
        & not_collinear(A,I,X)
        & not_collinear(A,I,O1)
        & not_collinear(A,I,O2)
        & not_collinear(A,O,X)
        & not_collinear(A,O,O1)
        & not_collinear(A,O,O2)
        & not_collinear(A,X,O2)
        & not_collinear(A,O1,O2)
        & not_collinear(B,D,F)
        & not_collinear(B,D,I)
        & not_collinear(B,D,O)
        & not_collinear(B,D,X)
        & not_collinear(B,D,O1)
        & not_collinear(B,D,O2)
        & not_collinear(B,E,F)
        & not_collinear(B,E,I)
        & not_collinear(B,E,O)
        & not_collinear(B,E,X)
        & not_collinear(B,E,O1)
        & not_collinear(B,E,O2)
        & not_collinear(B,F,I)
        & not_collinear(B,F,O)
        & not_collinear(B,F,X)
        & not_collinear(B,F,O1)
        & not_collinear(B,F,O2)
        & not_collinear(B,I,O)
        & not_collinear(B,I,X)
        & not_collinear(B,I,O1)
        & not_collinear(B,I,O2)
        & not_collinear(B,O,X)
        & not_collinear(B,O,O1)
        & not_collinear(B,O,O2)
        & not_collinear(B,X,O1)
        & not_collinear(B,O1,O2)
        & not_collinear(D,E,F)
        & not_collinear(D,E,I)
        & not_collinear(D,E,O)
        & not_collinear(D,E,X)
        & not_collinear(D,E,O1)
        & not_collinear(D,E,O2)
        & not_collinear(D,F,I)
        & not_collinear(D,F,O)
        & not_collinear(D,F,X)
        & not_collinear(D,F,O1)
        & not_collinear(D,F,O2)
        & not_collinear(D,I,O)
        & not_collinear(D,I,O1)
        & not_collinear(D,I,O2)
        & not_collinear(D,O,X)
        & not_collinear(D,O,O1)
        & not_collinear(D,O,O2)
        & not_collinear(D,X,O1)
        & not_collinear(D,X,O2)
        & not_collinear(E,F,I)
        & not_collinear(E,F,O)
        & not_collinear(E,F,O1)
        & not_collinear(E,F,O2)
        & not_collinear(E,I,O)
        & not_collinear(E,I,X)
        & not_collinear(E,I,O1)
        & not_collinear(E,I,O2)
        & not_collinear(E,O,X)
        & not_collinear(E,O,O2)
        & not_collinear(E,X,O1)
        & not_collinear(E,X,O2)
        & not_collinear(E,O1,O2)
        & not_collinear(F,I,O)
        & not_collinear(F,I,X)
        & not_collinear(F,I,O1)
        & not_collinear(F,I,O2)
        & not_collinear(F,O,X)
        & not_collinear(F,O,O1)
        & not_collinear(F,X,O1)
        & not_collinear(F,X,O2)
        & not_collinear(F,O1,O2)
        & not_collinear(I,O,X)
        & not_collinear(I,O,O1)
        & not_collinear(I,O,O2)
        & not_collinear(I,X,O1)
        & not_collinear(I,X,O2)
        & not_collinear(I,O1,O2)
        & not_collinear(O,X,O1)
        & not_collinear(O,X,O2)
        & not_collinear(X,O1,O2)
        & not_equal(A,O1)
        & not_equal(B,O2)
        & not_equal(D,O1)
        & not_equal(E,O)
        & not_equal(F,O)
        & (not_equal(O1,O2))
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,I)
        & not_equal(A,O)
        & not_equal(A,X)
        & not_equal(A,O2)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,I)
        & not_equal(B,O)
        & not_equal(B,X)
        & not_equal(B,O1)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,I)
        & not_equal(D,O)
        & not_equal(D,X)
        & not_equal(D,O2)
        & not_equal(E,F)
        & not_equal(E,I)
        & not_equal(E,X)
        & not_equal(E,O1)
        & not_equal(E,O2)
        & not_equal(F,I)
        & not_equal(F,X)
        & not_equal(F,O1)
        & not_equal(F,O2)
        & not_equal(I,O)
        & not_equal(I,X)
        & not_equal(I,O1)
        & not_equal(I,O2)
        & not_equal(O,X)
        & not_equal(O,O1)
        & not_equal(O,O2)
        & not_equal(X,O1)
        & not_equal(X,O2) )
     => ( collinear(X,E,F) ) ) ).
