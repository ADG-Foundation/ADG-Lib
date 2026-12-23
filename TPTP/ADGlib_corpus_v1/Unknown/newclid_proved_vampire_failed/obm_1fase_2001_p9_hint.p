%------------------------------------------------------------------------------
% File     : obm_1fase_2001_p9_hint (original name: obm_1fase_2001_p9_hint, new_problems.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : OBM 2001 (Brazil), first phase, Problem 9 (hint)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,BC] = 108^\circ$; $\angle[BC,CD] = 108^\circ$;
%            $\angle[CD,DE] = 108^\circ$; $O$ is the circumcenter of $ABC$; $AB = AF$; $AB = BC$; $BC = CD$;
%            $BF = AB$; $DE = CD$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not
%            collinear, $A$, $B$, $E$ are not collinear, \ldots (55 in all). Order and orientation: $ABC$ and
%            $BCD$ have the same orientation; \ldots (3 in all). Then $AB = AE$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/new_problems.txt, entry obm_1fase_2001_p9_hint
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   67 (   9 main;   55 non-degeneracy;    3 order/orientation)
%            Predicates used         : fullAngle = ..., circumcenter, congruent, sameOrientation, not_collinear,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset new_problems.txt: Collection of problems that could not be tested on the original
%            AG1, but that could be addressed by the original development of Newclid.
%          : Newclid statement: a b = segment a b; c = s_angle a b c 108o, eqdistance c b b a; d = s_angle b c
%            d 108o, eqdistance d c c b; e = s_angle c d e 108o, eqdistance e d d c; f = eqdistance f a a b,
%            eqdistance f b a b; o = circle o a b c ? cong a b a e
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 added sameOrientation(A,B,C,A,B,E): chooses the configuration of the figure
%            for which the conjecture holds; found by a numerical search, not read off the source; without it
%            the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(obm_1fase_2001_p9_hint,conjecture,
    ! [A,B,C,D,E,O,F] :
      ( ( fullAngle(A,B,B,C) = deg_108
        & fullAngle(B,C,C,D) = deg_108
        & fullAngle(C,D,D,E) = deg_108
        & (circumcenter(O,A,B,C))
        & congruent(A,B,A,F)
        & congruent(A,B,B,C)
        & congruent(B,C,C,D)
        & congruent(B,F,A,B)
        & congruent(D,E,C,D)
        & sameOrientation(A,B,C,B,C,D)
        & sameOrientation(B,C,D,C,D,E)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,B,O)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,C,O)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,D,O)
        & not_collinear(A,E,F)
        & not_collinear(A,E,O)
        & not_collinear(A,F,O)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,C,O)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,O)
        & not_collinear(B,E,F)
        & not_collinear(B,E,O)
        & not_collinear(B,F,O)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,O)
        & not_collinear(C,E,F)
        & not_collinear(C,E,O)
        & not_collinear(C,F,O)
        & not_collinear(D,E,F)
        & not_collinear(D,E,O)
        & not_collinear(E,F,O)
        & (not_equal(A,B))
        & (not_equal(B,C))
        & (not_equal(C,D))
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,O)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,O)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,O)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,O)
        & not_equal(E,F)
        & not_equal(E,O)
        & not_equal(F,O)
        & sameOrientation(A,B,C,A,B,E) )
     => ( congruent(A,B,A,E) ) ) ).
