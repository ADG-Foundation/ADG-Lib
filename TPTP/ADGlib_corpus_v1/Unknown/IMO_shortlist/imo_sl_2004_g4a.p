%------------------------------------------------------------------------------
% File     : imo_sl_2004_g4a (original name: imo_sl_2004_g4a, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2004, G4a
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$, $A$, $B$, $C$ are concyclic; $\angle[AB,BD] = \angle[BP,BC]$;
%            $\angle[AD,BD] = \angle[DP,CD]$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$
%            are not collinear, $A$, $B$, $P$ are not collinear, \ldots (20 in all). Then $AP = CP$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2004_g4a
%
% Status   : Unknown
% Syntax   : Number of points        :    5
%            Number of premises      :   23 (   3 main;   20 non-degeneracy;    0 order/orientation)
%            Predicates used         : concyclic, fullAngle = ..., not_collinear, not_equal, congruent
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; d = on_circum d a b c; p = on_aline p b c a b d,
%            on_aline p d c a d b ? cong a p c p
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2004_g4a,conjecture,
    ! [D,A,B,C,P] :
      ( ( (concyclic(D,A,B,C))
        & fullAngle(A,B,B,D) = fullAngle(B,P,B,C)
        & fullAngle(A,D,B,D) = fullAngle(D,P,C,D)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,P)
        & not_collinear(A,C,D)
        & not_collinear(A,C,P)
        & not_collinear(A,D,P)
        & not_collinear(B,C,D)
        & not_collinear(B,C,P)
        & not_collinear(B,D,P)
        & not_collinear(C,D,P)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,P)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,P)
        & not_equal(C,D)
        & not_equal(C,P)
        & not_equal(D,P) )
     => ( congruent(A,P,C,P) ) ) ).
