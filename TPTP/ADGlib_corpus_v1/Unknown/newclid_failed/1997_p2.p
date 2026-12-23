%------------------------------------------------------------------------------
% File     : 1997_p2 (original name: 1997_p2, usamo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : USAMO 1997, Problem 2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AE = CE$; $BF = AF$; $CD = BD$; $AZ \perp EF$; $BZ \perp DF$. Non-degeneracy: $A$,
%            $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear, $A$, $B$, $E$ are not collinear,
%            \ldots (56 in all). Then $CZ \perp DE$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/usamo.txt, entry 1997_p2
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   61 (   5 main;   56 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, perpendicular, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset usamo.txt: Collection of problems from the USAMO that were used to build
%            different benchmarks for Newclid.
%          : Newclid statement: a b c = triangle a b c; d = on_bline d b c; e = on_bline e c a; f = on_bline f
%            a b; z = on_tline z a e f, on_tline z b f d ? perp z c d e
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_1997_p2,conjecture,
    ! [A,E,C,B,F,D,Z] :
      ( ( congruent(A,E,C,E)
        & congruent(B,F,A,F)
        & congruent(C,D,B,D)
        & perpendicular(A,Z,E,F)
        & perpendicular(B,Z,D,F)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,B,Z)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,C,Z)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,D,Z)
        & not_collinear(A,E,F)
        & not_collinear(A,E,Z)
        & not_collinear(A,F,Z)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,C,Z)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,Z)
        & not_collinear(B,E,F)
        & not_collinear(B,E,Z)
        & not_collinear(B,F,Z)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,Z)
        & not_collinear(C,E,F)
        & not_collinear(C,E,Z)
        & not_collinear(C,F,Z)
        & not_collinear(D,E,F)
        & not_collinear(D,E,Z)
        & not_collinear(D,F,Z)
        & not_collinear(E,F,Z)
        & (not_equal(A,B))
        & (not_equal(A,C))
        & (not_equal(B,C))
        & (not_equal(D,F))
        & (not_equal(E,F))
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,Z)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,Z)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,Z)
        & not_equal(D,E)
        & not_equal(D,Z)
        & not_equal(E,Z)
        & not_equal(F,Z) )
     => ( perpendicular(C,Z,D,E) ) ) ).
