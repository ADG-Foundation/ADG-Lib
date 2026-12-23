%------------------------------------------------------------------------------
% File     : imo_sl_2012_g4 (original name: imo_sl_2012_g4_variant, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2012, G4 (variant)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $Y$, $A$, $D$ are collinear; $X$, $A$, $O$ are
%            collinear; $D$, $B$, $C$ are collinear; $M$, $D$, $E$ are collinear; $EM = DM$;
%            $\angle[AB,AD] = \angle[AD,AC]$; $M$ is the midpoint of $BC$; $BC \perp DX$; $BC \perp EY$.
%            Non-degeneracy: $AD$ is not perpendicular to $BC$, $AO$ is not perpendicular to $BC$, $A$, $B$,
%            $C$ are not collinear, \ldots (110 in all). Then $Y$, $B$, $C$, $X$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2012_g4_variant
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  120 (  10 main;  110 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, fullAngle = ..., midpoint,
%                                      not_perpendicular, perpendicular, not_collinear, not_equal, concyclic
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; d = angle_bisector d c a b,
%            on_line d b c; m = midpoint m b c; e = mirror e d m; x = intersection_lt x a o d b c; y =
%            intersection_lt y a d e b c ? cyclic b x c y
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2012_g4,conjecture,
    ! [O,A,B,C,Y,D,X,M,E] :
      ( ( (circumcenter(O,A,B,C))
        & collinear(Y,A,D)
        & collinear(X,A,O)
        & collinear(D,B,C)
        & collinear(M,D,E)
        & congruent(E,M,D,M)
        & fullAngle(A,B,A,D) = fullAngle(A,D,A,C)
        & midpoint(M,B,C)
        & not_perpendicular(A,D,B,C)
        & not_perpendicular(A,O,B,C)
        & perpendicular(B,C,D,X)
        & perpendicular(B,C,E,Y)
        & not_collinear(A,B,C)
        & not_collinear(A,D,E)
        & not_collinear(A,D,O)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,M)
        & not_collinear(A,B,O)
        & not_collinear(A,B,X)
        & not_collinear(A,B,Y)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,M)
        & not_collinear(A,C,O)
        & not_collinear(A,C,X)
        & not_collinear(A,C,Y)
        & not_collinear(A,D,M)
        & not_collinear(A,D,X)
        & not_collinear(A,E,M)
        & not_collinear(A,E,O)
        & not_collinear(A,E,X)
        & not_collinear(A,E,Y)
        & not_collinear(A,M,O)
        & not_collinear(A,M,X)
        & not_collinear(A,M,Y)
        & not_collinear(A,O,Y)
        & not_collinear(A,X,Y)
        & not_collinear(B,C,O)
        & not_collinear(B,C,X)
        & not_collinear(B,C,Y)
        & not_collinear(B,D,O)
        & not_collinear(B,D,X)
        & not_collinear(B,D,Y)
        & not_collinear(B,E,O)
        & not_collinear(B,E,X)
        & not_collinear(B,E,Y)
        & not_collinear(B,M,O)
        & not_collinear(B,M,X)
        & not_collinear(B,M,Y)
        & not_collinear(B,O,X)
        & not_collinear(B,O,Y)
        & not_collinear(B,X,Y)
        & not_collinear(C,D,O)
        & not_collinear(C,D,X)
        & not_collinear(C,D,Y)
        & not_collinear(C,E,O)
        & not_collinear(C,E,X)
        & not_collinear(C,E,Y)
        & not_collinear(C,M,O)
        & not_collinear(C,M,X)
        & not_collinear(C,M,Y)
        & not_collinear(C,O,X)
        & not_collinear(C,O,Y)
        & not_collinear(C,X,Y)
        & not_collinear(D,E,O)
        & not_collinear(D,E,X)
        & not_collinear(D,E,Y)
        & not_collinear(D,M,O)
        & not_collinear(D,M,X)
        & not_collinear(D,M,Y)
        & not_collinear(D,O,X)
        & not_collinear(D,O,Y)
        & not_collinear(D,X,Y)
        & not_collinear(E,M,O)
        & not_collinear(E,M,X)
        & not_collinear(E,M,Y)
        & not_collinear(E,O,X)
        & not_collinear(E,O,Y)
        & not_collinear(E,X,Y)
        & not_collinear(M,O,X)
        & not_collinear(M,O,Y)
        & not_collinear(M,X,Y)
        & not_collinear(O,X,Y)
        & not_equal(A,D)
        & not_equal(A,O)
        & not_equal(B,C)
        & not_equal(D,E)
        & (not_equal(D,M))
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(A,M)
        & not_equal(A,X)
        & not_equal(A,Y)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,M)
        & not_equal(B,O)
        & not_equal(B,X)
        & not_equal(B,Y)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,M)
        & not_equal(C,O)
        & not_equal(C,X)
        & not_equal(C,Y)
        & not_equal(D,O)
        & not_equal(D,X)
        & not_equal(D,Y)
        & not_equal(E,M)
        & not_equal(E,O)
        & not_equal(E,X)
        & not_equal(E,Y)
        & not_equal(M,O)
        & not_equal(M,X)
        & not_equal(M,Y)
        & not_equal(O,X)
        & not_equal(O,Y)
        & not_equal(X,Y) )
     => ( (concyclic(Y,B,C,X)) ) ) ).
