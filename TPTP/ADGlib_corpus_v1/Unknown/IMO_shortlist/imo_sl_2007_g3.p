%------------------------------------------------------------------------------
% File     : imo_sl_2007_g3 (original name: imo_sl_2007_g3, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2007, G3
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $P$, $A$, $C$ are collinear; $P$, $B$, $D$ are collinear;
%            $\angle[AQ,DQ] = \angle[CQ,BQ]$; $AD \parallel BC$. Non-degeneracy: $A$, $B$, $C$, $D$ are not
%            all collinear, $AC \nparallel BD$, $A$, $C$, $D$ are not collinear, \ldots (35 in all). Then
%            $\angle[AD,AQ] = \angle[BQ,PQ]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2007_g3
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   39 (   4 main;   35 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, fullAngle = ..., not_collinear4, not_parallel, parallel,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a q d = triangle a q d; c = free c; b = on_pline b c a d, on_aline b q c d q
%            a; p = intersection_ll p a c b d ? eqangle b q q p d a a q
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2007_g3,conjecture,
    ! [P,A,C,B,D,Q] :
      ( ( collinear(P,A,C)
        & collinear(P,B,D)
        & fullAngle(A,Q,D,Q) = fullAngle(C,Q,B,Q)
        & not_collinear4(A,B,C,D)
        & not_parallel(A,C,B,D)
        & parallel(A,D,B,C)
        & not_collinear(A,C,D)
        & not_collinear(A,D,Q)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,P)
        & not_collinear(A,B,Q)
        & not_collinear(A,C,Q)
        & not_collinear(A,D,P)
        & not_collinear(A,P,Q)
        & not_collinear(B,C,D)
        & not_collinear(B,C,P)
        & not_collinear(B,C,Q)
        & not_collinear(B,D,Q)
        & not_collinear(B,P,Q)
        & not_collinear(C,D,P)
        & not_collinear(C,D,Q)
        & not_collinear(C,P,Q)
        & not_collinear(D,P,Q)
        & not_equal(A,C)
        & not_equal(B,D)
        & (not_equal(A,D))
        & not_equal(A,B)
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(B,C)
        & not_equal(B,P)
        & not_equal(B,Q)
        & not_equal(C,D)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(D,P)
        & not_equal(D,Q)
        & not_equal(P,Q) )
     => ( fullAngle(A,D,A,Q) = fullAngle(B,Q,P,Q) ) ) ).
