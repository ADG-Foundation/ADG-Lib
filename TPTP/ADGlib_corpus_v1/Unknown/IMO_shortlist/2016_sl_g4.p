%------------------------------------------------------------------------------
% File     : 2016_sl_g4 (original name: imo_sl_2016_g4_variant, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2016, G4 (variant)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$, $A$, $C$ are collinear; $I$, $A$, $E$ are collinear; $I$, $B$, $D$ are
%            collinear; $AC = AB$; $AI = AZ$; $CI = CZ$; $\angle[AB,AI] = \angle[AI,AC]$;
%            $\angle[AB,BI] = \angle[BI,BC]$; $\angle[AC,CI] = \angle[CI,BC]$; $AC \perp DE$; $AC \perp IZ$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $C$, $I$ are not collinear, $A$, $B$, $D$
%            are not collinear, \ldots (53 in all). Order and orientation: $ACI$ and $AIB$ have the same
%            orientation. Then $Z$, $B$, $D$, $E$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2016_g4_variant
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   65 (  11 main;   53 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., perpendicular, not_collinear,
%                                      not_equal, concyclic, sameOrientation
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of IMO shortlist problems that were part of
%            the new_benchmark_50 from the original Newclid codebase, but with the JGEX formulations made by
%            the Newclid team.
%          : Newclid statement: a b c = iso_triangle a b c; i = incenter i a b c; d = on_line d b i, on_line d
%            a c; e = on_tline e d a c, on_line e a i; z = reflect z i a c ? cyclic z b d e
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 added sameOrientation(A,C,I,A,I,B): I is the incentre, not an excentre;
%            without it the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_2016_sl_g4,conjecture,
    ! [D,A,C,I,E,B,Z] :
      ( ( collinear(D,A,C)
        & collinear(I,A,E)
        & collinear(I,B,D)
        & congruent(A,C,A,B)
        & congruent(A,I,A,Z)
        & congruent(C,I,C,Z)
        & fullAngle(A,B,A,I) = fullAngle(A,I,A,C)
        & fullAngle(A,B,B,I) = fullAngle(B,I,B,C)
        & fullAngle(A,C,C,I) = fullAngle(C,I,B,C)
        & perpendicular(A,C,D,E)
        & perpendicular(A,C,I,Z)
        & not_collinear(A,B,C)
        & not_collinear(A,C,I)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,I)
        & not_collinear(A,B,Z)
        & not_collinear(A,C,E)
        & not_collinear(A,C,Z)
        & not_collinear(A,D,E)
        & not_collinear(A,D,I)
        & not_collinear(A,D,Z)
        & not_collinear(A,E,Z)
        & not_collinear(A,I,Z)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,I)
        & not_collinear(B,C,Z)
        & not_collinear(B,D,E)
        & not_collinear(B,D,Z)
        & not_collinear(B,E,I)
        & not_collinear(B,E,Z)
        & not_collinear(B,I,Z)
        & not_collinear(C,D,E)
        & not_collinear(C,D,I)
        & not_collinear(C,D,Z)
        & not_collinear(C,E,I)
        & not_collinear(C,E,Z)
        & not_collinear(C,I,Z)
        & not_collinear(D,E,I)
        & not_collinear(D,E,Z)
        & not_collinear(D,I,Z)
        & not_collinear(E,I,Z)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(B,D)
        & (not_equal(A,I))
        & (not_equal(B,I))
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,Z)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(B,Z)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,I)
        & not_equal(C,Z)
        & not_equal(D,E)
        & not_equal(D,I)
        & not_equal(D,Z)
        & not_equal(E,I)
        & not_equal(E,Z)
        & not_equal(I,Z)
        & sameOrientation(A,C,I,A,I,B) )
     => ( (concyclic(Z,B,D,E)) ) ) ).
