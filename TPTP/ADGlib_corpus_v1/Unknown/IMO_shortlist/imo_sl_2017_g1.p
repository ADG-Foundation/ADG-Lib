%------------------------------------------------------------------------------
% File     : imo_sl_2017_g1 (original name: imo_sl_2017_g1, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2017, G1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $X$, $A$, $C$ are collinear; $X$, $B$, $D$ are collinear; $AB = BC$; $BC = CD$;
%            $\angle[AB,AE] = \angle[CD,BC]$; $\angle[AB,BC] = \angle[CD,DE]$. Non-degeneracy: $A$, $B$, $C$,
%            $D$ are not all collinear, $AC \nparallel BD$, $A$, $B$, $C$ are not collinear, \ldots (35 in
%            all). Then $BC \perp EX$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2017_g1
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   41 (   6 main;   35 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., not_collinear4, not_parallel,
%                                      not_collinear, not_equal, perpendicular
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: b a c = iso_triangle b a c; d = eqdistance d c b c; e = on_aline e a b b c d,
%            on_aline e d c c b a; x = intersection_ll x a c b d ? perp e x b c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2017_g1,conjecture,
    ! [X,A,C,B,D,E] :
      ( ( collinear(X,A,C)
        & collinear(X,B,D)
        & congruent(A,B,B,C)
        & congruent(B,C,C,D)
        & fullAngle(A,B,A,E) = fullAngle(C,D,B,C)
        & fullAngle(A,B,B,C) = fullAngle(C,D,D,E)
        & not_collinear4(A,B,C,D)
        & not_parallel(A,C,B,D)
        & not_collinear(A,B,C)
        & not_collinear(B,C,D)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,X)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,D,E)
        & not_collinear(A,D,X)
        & not_collinear(A,E,X)
        & not_collinear(B,C,E)
        & not_collinear(B,C,X)
        & not_collinear(B,D,E)
        & not_collinear(B,E,X)
        & not_collinear(C,D,E)
        & not_collinear(C,D,X)
        & not_collinear(C,E,X)
        & not_collinear(D,E,X)
        & not_equal(A,C)
        & not_equal(B,D)
        & (not_equal(B,C))
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,X)
        & not_equal(B,E)
        & not_equal(B,X)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,X)
        & not_equal(D,E)
        & not_equal(D,X)
        & not_equal(E,X) )
     => ( perpendicular(B,C,E,X) ) ) ).
