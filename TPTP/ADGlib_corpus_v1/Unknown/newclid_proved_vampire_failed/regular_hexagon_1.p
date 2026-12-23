%------------------------------------------------------------------------------
% File     : regular_hexagon_1 (original name: regular_hexagon, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Regular hexagon (part 1 of 2)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB = AO$; $AB = BC$; $BC = CD$; $BO = AO$; $CO = AO$; $DE = CD$; $DE = EF$; $D$,
%            $A$, $B$, $C$ are concyclic; $E$, $B$, $C$, $D$ are concyclic; $F$, $C$, $D$, $E$ are concyclic.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $B$, $C$, $D$ are not collinear, $C$, $D$, $E$
%            are not collinear, \ldots (53 in all). Order and orientation: $ABC$ and $ABC$ have the same
%            orientation; \ldots (8 in all). Then $\angle[AF,AB] = \angle[BA,BC]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry regular_hexagon
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   71 (  10 main;   53 non-degeneracy;    8 order/orientation)
%            Predicates used         : congruent, concyclic, sameOrientation, not_collinear, not_equal, fullAngle
%                                      = ...
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: o a = segment o a; b = eqdistance b a o a, eqdistance b o o a; c = on_circle c
%            o a, eqdistance c b a b; d = on_circum d a b c, eqdistance d c b c; e = on_circum e b c d,
%            eqdistance e d c d; f = on_circum f e d c, eqdistance f e e d ? cong a b f a; aconst f a a b
%            1pi/3
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Part: 1 of 2: the goal of regular_hexagon (a conjunction of 2 atoms) split into single atoms
%          : Fixed: 2026-12-21 goal changed (before: fullAngle(A,F,A,B) = deg_60): the value 60 degrees
%            depends on the orientation of the hexagon, which the premises cannot fix (it is 120 degrees for
%            the other one); the goal states the equality of two angles of the hexagon instead.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(regular_hexagon_1,conjecture,
    ! [A,B,O,C,D,E,F] :
      ( ( congruent(A,B,A,O)
        & congruent(A,B,B,C)
        & congruent(B,C,C,D)
        & congruent(B,O,A,O)
        & congruent(C,O,A,O)
        & congruent(D,E,C,D)
        & congruent(D,E,E,F)
        & (concyclic(D,A,B,C))
        & (concyclic(E,B,C,D))
        & (concyclic(F,C,D,E))
        & sameOrientation(A,B,C,A,B,C)
        & sameOrientation(A,B,O,A,B,O)
        & sameOrientation(A,B,C,A,C,O)
        & sameOrientation(A,C,O,A,C,O)
        & sameOrientation(A,B,O,B,C,O)
        & sameOrientation(B,C,D,B,C,D)
        & sameOrientation(C,D,E,C,D,E)
        & sameOrientation(D,E,F,D,E,F)
        & not_collinear(A,B,C)
        & not_collinear(B,C,D)
        & not_collinear(C,D,E)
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
        & not_collinear(A,E,F)
        & not_collinear(A,E,O)
        & not_collinear(A,F,O)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,C,O)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,O)
        & not_collinear(B,E,F)
        & not_collinear(B,F,O)
        & not_collinear(C,D,F)
        & not_collinear(C,D,O)
        & not_collinear(C,E,F)
        & not_collinear(C,E,O)
        & not_collinear(D,E,F)
        & not_collinear(D,E,O)
        & not_collinear(D,F,O)
        & not_collinear(E,F,O)
        & (not_equal(A,B))
        & (not_equal(A,O))
        & (not_equal(B,C))
        & (not_equal(C,D))
        & (not_equal(D,E))
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,O)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,O)
        & not_equal(D,F)
        & not_equal(D,O)
        & not_equal(E,F)
        & not_equal(E,O)
        & not_equal(F,O) )
     => ( fullAngle(A,F,A,B) = fullAngle(B,A,B,C) ) ) ).
