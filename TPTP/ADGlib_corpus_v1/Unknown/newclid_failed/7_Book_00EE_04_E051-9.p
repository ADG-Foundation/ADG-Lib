%------------------------------------------------------------------------------
% File     : 7_Book_00EE_04_E051-9 (original name: 7_Book/00EE/04/E051-9.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/04/E051-9
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AC] = 150^\circ$; $C$ is the midpoint of $DB$; $E$ is the foot of the
%            perpendicular from $D$ to $AB$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$
%            are not collinear, $A$, $C$, $D$ are not collinear, \ldots (18 in all). Then $DE = AC$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/04/E051-9.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    5
%            Number of premises      :   21 (   3 main;   18 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., midpoint, foot, not_collinear, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E; LINE A B; S_ANGLE B A C 30; LINE B C; REFLECTION D B C;
%            FOOT E D A B; LINE D A
%          : JGEX goal: SHOW: EQDISTANCE D E A C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_04_e051_9,conjecture,
    ! [A,B,C,D,E] :
      ( ( fullAngle(A,B,A,C) = deg_150
        & midpoint(C,D,B)
        & foot(E,D,A,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,D,E)
        & not_collinear(B,C,E)
        & not_collinear(B,D,E)
        & not_collinear(C,D,E)
        & not_equal(E,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(D,E) )
     => ( congruent(D,E,A,C) ) ) ).
