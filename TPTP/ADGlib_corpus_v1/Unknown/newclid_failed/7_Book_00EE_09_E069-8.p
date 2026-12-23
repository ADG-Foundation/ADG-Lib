%------------------------------------------------------------------------------
% File     : 7_Book_00EE_09_E069-8 (original name: 7_Book/00EE/09/E069-8.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/09/E069-8
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \parallel CD$; $AD \parallel BC$; $AB = CD$; $AD = BC$;
%            $\angle[DA,DE] = \angle[BE,BA]$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$
%            are not collinear, $A$, $B$, $E$ are not collinear, \ldots (20 in all). Then
%            $\angle[DA,AE] = \angle[EC,CD]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/09/E069-8.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    5
%            Number of premises      :   25 (   5 main;   20 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, congruent, fullAngle = ..., not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E; PARALLELOGRAM A B C D; EQANGLE A D E E B A
%          : JGEX goal: SHOW: EQANGLE D A A E E C C D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_09_e069_8,conjecture,
    ! [A,B,C,D,E] :
      ( ( parallel(A,B,C,D)
        & parallel(A,D,B,C)
        & congruent(A,B,C,D)
        & congruent(A,D,B,C)
        & fullAngle(D,A,D,E) = fullAngle(B,E,B,A)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,D,E)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,D,E)
        & not_collinear(C,D,E)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(D,E) )
     => ( fullAngle(D,A,A,E) = fullAngle(E,C,C,D) ) ) ).
