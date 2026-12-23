%------------------------------------------------------------------------------
% File     : imo_sl_2008_g3 (original name: imo_sl_2008_g3, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2008, G3
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $Q$, $E$, $P$ are collinear; $Q$, $A$, $D$, $P$ are concyclic; $Q$, $B$, $C$, $P$ are
%            concyclic; $\angle[AE,AP] = \angle[DQ,DE]$; $\angle[BE,BP] = \angle[CQ,CE]$. Non-degeneracy: $A$,
%            $E$, $P$ are not collinear, $A$, $P$, $Q$ are not collinear, $B$, $E$, $P$ are not collinear,
%            \ldots (55 in all). Order and orientation: the angle $PEQ$ is obtuse. Then $D$, $A$, $B$, $C$ are
%            concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2008_g3
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   61 (   5 main;   55 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, concyclic, fullAngle = ..., obtuse, not_collinear,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: e p q = between e p q; a = free a; d = on_circum d a p q, eqangle3 d e q a p
%            e; b = free b; c = on_circum c b p q, eqangle3 c e q b p e ? cyclic a b c d
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2008_g3,conjecture,
    ! [Q,E,P,A,D,B,C] :
      ( ( collinear(Q,E,P)
        & (concyclic(Q,A,D,P))
        & (concyclic(Q,B,C,P))
        & fullAngle(A,E,A,P) = fullAngle(D,Q,D,E)
        & fullAngle(B,E,B,P) = fullAngle(C,Q,C,E)
        & obtuse(P,E,Q)
        & not_collinear(A,E,P)
        & not_collinear(A,P,Q)
        & not_collinear(B,E,P)
        & not_collinear(B,P,Q)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,P)
        & not_collinear(A,B,Q)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,P)
        & not_collinear(A,C,Q)
        & not_collinear(A,D,E)
        & not_collinear(A,D,P)
        & not_collinear(A,D,Q)
        & not_collinear(A,E,Q)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,P)
        & not_collinear(B,C,Q)
        & not_collinear(B,D,E)
        & not_collinear(B,D,P)
        & not_collinear(B,D,Q)
        & not_collinear(B,E,Q)
        & not_collinear(C,D,E)
        & not_collinear(C,D,P)
        & not_collinear(C,D,Q)
        & not_collinear(C,E,P)
        & not_collinear(C,E,Q)
        & not_collinear(C,P,Q)
        & not_collinear(D,E,P)
        & not_collinear(D,E,Q)
        & not_collinear(D,P,Q)
        & not_equal(E,P)
        & (not_equal(A,P))
        & (not_equal(B,P))
        & (not_equal(E,Q))
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,Q)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,Q)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(D,E)
        & not_equal(D,P)
        & not_equal(D,Q)
        & not_equal(P,Q) )
     => ( (concyclic(D,A,B,C)) ) ) ).
