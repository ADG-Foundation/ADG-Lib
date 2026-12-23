%------------------------------------------------------------------------------
% File     : imo_sl_2016_g4 (original name: imo_sl_2016_g4, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2016, G4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $BDE$; $D$, $A$, $C$ are collinear; $I$, $A$, $E$ are
%            collinear; $I$, $B$, $D$ are collinear; $AC = AB$; $AI = AJ$; $CI = CJ$;
%            $\angle[AB,AI] = \angle[AI,AC]$; $\angle[AB,BI] = \angle[BI,BC]$;
%            $\angle[AC,CI] = \angle[CI,BC]$; $AC \perp DE$; $AC \perp IJ$. Non-degeneracy: $A$, $B$, $C$,
%            $I$ are not all collinear, $AC \nparallel BI$, $AC$ is not perpendicular to $AI$, \ldots (84 in
%            all). Order and orientation: $BEA$ and $ECA$ have the same orientation. Then $BO = JO$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2016_g4
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   97 (  12 main;   84 non-degeneracy;    1 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, fullAngle = ..., not_collinear4,
%                                      not_parallel, not_perpendicular, perpendicular, not_collinear,
%                                      not_equal, sameOrientation
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = iso_triangle a b c; i = incenter i a b c; d = intersection_ll d b i a
%            c; e = intersection_lt e a i d a c; j = reflect j i a c; o = circle o b d e ? cong o j o b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 added sameOrientation(B,E,A,E,C,A): I is the incentre, not an excentre;
%            without it the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2016_g4,conjecture,
    ! [O,B,D,E,A,C,I,J] :
      ( ( (circumcenter(O,B,D,E))
        & collinear(D,A,C)
        & collinear(I,A,E)
        & collinear(I,B,D)
        & congruent(A,C,A,B)
        & congruent(A,I,A,J)
        & congruent(C,I,C,J)
        & fullAngle(A,B,A,I) = fullAngle(A,I,A,C)
        & fullAngle(A,B,B,I) = fullAngle(B,I,B,C)
        & fullAngle(A,C,C,I) = fullAngle(C,I,B,C)
        & not_collinear4(A,B,C,I)
        & not_parallel(A,C,B,I)
        & not_perpendicular(A,C,A,I)
        & perpendicular(A,C,D,E)
        & perpendicular(A,C,I,J)
        & not_collinear(A,B,C)
        & not_collinear(A,C,I)
        & not_collinear(A,D,I)
        & not_collinear(B,D,E)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,I)
        & not_collinear(A,B,J)
        & not_collinear(A,B,O)
        & not_collinear(A,C,E)
        & not_collinear(A,C,J)
        & not_collinear(A,C,O)
        & not_collinear(A,D,E)
        & not_collinear(A,D,J)
        & not_collinear(A,D,O)
        & not_collinear(A,E,J)
        & not_collinear(A,E,O)
        & not_collinear(A,I,J)
        & not_collinear(A,I,O)
        & not_collinear(A,J,O)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,I)
        & not_collinear(B,C,J)
        & not_collinear(B,C,O)
        & not_collinear(B,D,J)
        & not_collinear(B,D,O)
        & not_collinear(B,E,I)
        & not_collinear(B,E,J)
        & not_collinear(B,E,O)
        & not_collinear(B,I,J)
        & not_collinear(B,I,O)
        & not_collinear(B,J,O)
        & not_collinear(C,D,E)
        & not_collinear(C,D,I)
        & not_collinear(C,D,J)
        & not_collinear(C,D,O)
        & not_collinear(C,E,I)
        & not_collinear(C,E,J)
        & not_collinear(C,E,O)
        & not_collinear(C,I,J)
        & not_collinear(C,I,O)
        & not_collinear(C,J,O)
        & not_collinear(D,E,I)
        & not_collinear(D,E,J)
        & not_collinear(D,E,O)
        & not_collinear(D,I,J)
        & not_collinear(D,I,O)
        & not_collinear(D,J,O)
        & not_collinear(E,I,J)
        & not_collinear(E,I,O)
        & not_collinear(E,J,O)
        & not_collinear(I,J,O)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(B,D)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,I)
        & not_equal(A,J)
        & not_equal(A,O)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(B,I)
        & not_equal(B,J)
        & not_equal(B,O)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,I)
        & not_equal(C,J)
        & not_equal(C,O)
        & not_equal(D,E)
        & not_equal(D,I)
        & not_equal(D,J)
        & not_equal(D,O)
        & not_equal(E,I)
        & not_equal(E,J)
        & not_equal(E,O)
        & not_equal(I,J)
        & not_equal(I,O)
        & not_equal(J,O)
        & sameOrientation(B,E,A,E,C,A) )
     => ( congruent(B,O,J,O) ) ) ).
