%------------------------------------------------------------------------------
% File     : regular_pentagon_1 (original name: regular_pentagon, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Regular pentagon (part 1 of 2)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,BC] = 108^\circ$; $AB = BC$; $BC = CD$; $DE = CD$; $D$, $A$, $B$, $C$ are
%            concyclic; $E$, $B$, $C$, $D$ are concyclic. Non-degeneracy: $A$, $B$, $C$ are not collinear,
%            $B$, $C$, $D$ are not collinear, $A$, $B$, $D$ are not collinear, \ldots (20 in all). Order and
%            orientation: $ABC$ and $ABC$ have the same orientation; \ldots (4 in all). Then
%            $\angle[AE,AB] = 108^\circ$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry regular_pentagon
%
% Status   : Unknown
% Syntax   : Number of points        :    5
%            Number of premises      :   30 (   6 main;   20 non-degeneracy;    4 order/orientation)
%            Predicates used         : fullAngle = ..., congruent, concyclic, sameOrientation, not_collinear,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: a b = segment a b; c = s_angle a b c 108o, eqdistance c b a b; d = on_circum d
%            a b c, eqdistance d c b c; e = on_circum e b c d, eqdistance e d c d ? cong e a a b; aconst a e b
%            a 3pi/5
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Part: 1 of 2: the goal of regular_pentagon (a conjunction of 2 atoms) split into single atoms
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(regular_pentagon_1,conjecture,
    ! [A,B,C,D,E] :
      ( ( fullAngle(A,B,B,C) = deg_108
        & congruent(A,B,B,C)
        & congruent(B,C,C,D)
        & congruent(D,E,C,D)
        & (concyclic(D,A,B,C))
        & (concyclic(E,B,C,D))
        & sameOrientation(A,B,C,A,B,C)
        & sameOrientation(A,C,E,B,C,E)
        & sameOrientation(B,C,D,B,C,D)
        & sameOrientation(C,D,E,C,D,E)
        & not_collinear(A,B,C)
        & not_collinear(B,C,D)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,D,E)
        & not_collinear(B,C,E)
        & not_collinear(B,D,E)
        & not_collinear(C,D,E)
        & (not_equal(A,B))
        & (not_equal(B,C))
        & (not_equal(C,D))
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,E)
        & not_equal(D,E) )
     => ( fullAngle(A,E,A,B) = deg_108 ) ) ).
