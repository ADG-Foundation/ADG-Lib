%------------------------------------------------------------------------------
% File     : worlds_hardest_easy_geometry_problem1 (original name: worlds_hardest_easy_geometry_problem1, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Worlds hardest easy geometry problem1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AO] = 70^\circ$; $\angle[AB,BO] = 120^\circ$; $\angle[AO,AC] = 10^\circ$;
%            $\angle[BO,BC] = 160^\circ$; $D$, $A$, $C$ are collinear; $O$, $A$, $E$ are collinear; $E$, $B$,
%            $C$ are collinear; $O$, $B$, $D$ are collinear. Non-degeneracy: $A$, $B$, $C$ are not collinear,
%            $A$, $B$, $D$ are not collinear, $A$, $B$, $E$ are not collinear, \ldots (31 in all). Then
%            $\angle[DE,AE] = 20^\circ$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry
%            worlds_hardest_easy_geometry_problem1
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   39 (   8 main;   31 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., collinear, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: a b = segment a b; o = s_angle b a o 70o, s_angle a b o 120o; c = s_angle o a
%            c 10o, s_angle o b c 160o; d = on_line d o b, on_line d c a; e = on_line e o a, on_line e c b ?
%            aconst d e a e 1pi/9
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 included d10_plus_d10, d10_plus_d20 from ADGlib_unused_euclidean_2D.ax: they
%            relate deg_10 and deg_20 to deg_30; without them the constants are independent, and the
%            conjecture is not provable (it is false in a model of the four included files).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').
include('Axioms/ADGlib_unused_euclidean_2D.ax',[d10_plus_d10,d10_plus_d20]).

fof(worlds_hardest_easy_geometry_problem1,conjecture,
    ! [A,B,O,C,D,E] :
      ( ( fullAngle(A,B,A,O) = deg_70
        & fullAngle(A,B,B,O) = deg_120
        & fullAngle(A,O,A,C) = deg_10
        & fullAngle(B,O,B,C) = deg_160
        & collinear(D,A,C)
        & collinear(O,A,E)
        & collinear(E,B,C)
        & collinear(O,B,D)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,O)
        & not_collinear(A,C,E)
        & not_collinear(A,C,O)
        & not_collinear(A,D,E)
        & not_collinear(A,D,O)
        & not_collinear(B,C,D)
        & not_collinear(B,C,O)
        & not_collinear(B,D,E)
        & not_collinear(B,E,O)
        & not_collinear(C,D,E)
        & not_collinear(C,D,O)
        & not_collinear(C,E,O)
        & not_collinear(D,E,O)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & (not_equal(A,B))
        & (not_equal(A,O))
        & (not_equal(B,O))
        & not_equal(A,D)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,O)
        & not_equal(D,E)
        & not_equal(D,O)
        & not_equal(E,O) )
     => ( fullAngle(D,E,A,E) = deg_20 ) ) ).
