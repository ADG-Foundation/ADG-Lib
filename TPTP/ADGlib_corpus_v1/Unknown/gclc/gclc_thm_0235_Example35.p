%------------------------------------------------------------------------------
% File     : gclc_thm_0235_Example35 (original name: thm_0235_Example35.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 35 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_area_method.ax).
% English  : Assume that $AC = AB$; $CA = CB$; $AC1 = AB$; $C1A = C1B$; $OA = OB$; $OA = OC$; $OP = OA$; $I$,
%            $P$, $O$ are collinear; $I$, $D$, $E$ are collinear; $D$ is the foot of the perpendicular from
%            $P$ to $CB$; $E$ is the foot of the perpendicular from $P$ to $AC$. Non-degeneracy: $A$, $B$, $C$
%            are not collinear, $A$, $B$, $C1$ are not collinear, $A$, $B$, $O$ are not collinear, \ldots (115
%            in all). Then $I$ is the midpoint of $OP$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0235_Example35.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  126 (  11 main;  115 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, foot, not_collinear, not_equal, midpoint
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 30 30; point B 100 30; circle k1 A B; med mc A B;
%            intersec2 C C1 k1 mc; med mb A C; intersec O mc mb; circle k O A; oncircle P O A; line cb C B;
%            line ac A C; foot D P cb; foot E P ac; line de D E; line po P O; intersec I po de
%          : Translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0235_example35,conjecture,
    ! [A,C,B,C1,O,P,I,D,E] :
      ( ( congruent(A,C,A,B)
        & congruent(C,A,C,B)
        & congruent(A,C1,A,B)
        & congruent(C1,A,C1,B)
        & congruent(O,A,O,B)
        & congruent(O,A,O,C)
        & congruent(O,P,O,A)
        & collinear(I,P,O)
        & collinear(I,D,E)
        & foot(D,P,C,B)
        & foot(E,P,A,C)
        & not_collinear(A,B,C)
        & not_collinear(A,B,C1)
        & not_collinear(A,B,O)
        & not_collinear(A,B,P)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,I)
        & not_collinear(A,C,C1)
        & not_collinear(A,C,O)
        & not_collinear(A,C,P)
        & not_collinear(A,C,D)
        & not_collinear(A,C,I)
        & not_collinear(A,C1,O)
        & not_collinear(A,C1,P)
        & not_collinear(A,C1,D)
        & not_collinear(A,C1,E)
        & not_collinear(A,C1,I)
        & not_collinear(A,O,P)
        & not_collinear(A,O,D)
        & not_collinear(A,O,E)
        & not_collinear(A,O,I)
        & not_collinear(A,P,D)
        & not_collinear(A,P,E)
        & not_collinear(A,P,I)
        & not_collinear(A,D,E)
        & not_collinear(A,D,I)
        & not_collinear(A,E,I)
        & not_collinear(B,C,C1)
        & not_collinear(B,C,O)
        & not_collinear(B,C,P)
        & not_collinear(B,C,E)
        & not_collinear(B,C,I)
        & not_collinear(B,C1,O)
        & not_collinear(B,C1,P)
        & not_collinear(B,C1,D)
        & not_collinear(B,C1,E)
        & not_collinear(B,C1,I)
        & not_collinear(B,O,P)
        & not_collinear(B,O,D)
        & not_collinear(B,O,E)
        & not_collinear(B,O,I)
        & not_collinear(B,P,D)
        & not_collinear(B,P,E)
        & not_collinear(B,P,I)
        & not_collinear(B,D,E)
        & not_collinear(B,D,I)
        & not_collinear(B,E,I)
        & not_collinear(C,C1,P)
        & not_collinear(C,C1,D)
        & not_collinear(C,C1,E)
        & not_collinear(C,C1,I)
        & not_collinear(C,O,P)
        & not_collinear(C,O,D)
        & not_collinear(C,O,E)
        & not_collinear(C,O,I)
        & not_collinear(C,P,D)
        & not_collinear(C,P,E)
        & not_collinear(C,P,I)
        & not_collinear(C,D,E)
        & not_collinear(C,D,I)
        & not_collinear(C,E,I)
        & not_collinear(C1,O,P)
        & not_collinear(C1,O,D)
        & not_collinear(C1,O,E)
        & not_collinear(C1,O,I)
        & not_collinear(C1,P,D)
        & not_collinear(C1,P,E)
        & not_collinear(C1,P,I)
        & not_collinear(C1,D,E)
        & not_collinear(C1,D,I)
        & not_collinear(C1,E,I)
        & not_collinear(O,P,D)
        & not_collinear(O,P,E)
        & not_collinear(O,D,E)
        & not_collinear(O,D,I)
        & not_collinear(O,E,I)
        & not_collinear(P,D,E)
        & not_collinear(P,D,I)
        & not_collinear(P,E,I)
        & not_equal(C,B)
        & not_equal(A,C)
        & not_equal(P,O)
        & not_equal(D,E)
        & not_equal(A,B)
        & not_equal(A,C1)
        & not_equal(A,O)
        & not_equal(A,P)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,I)
        & not_equal(B,C1)
        & not_equal(B,O)
        & not_equal(B,P)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,I)
        & not_equal(C,C1)
        & not_equal(C,O)
        & not_equal(C,P)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,I)
        & not_equal(C1,O)
        & not_equal(C1,P)
        & not_equal(C1,D)
        & not_equal(C1,E)
        & not_equal(C1,I)
        & not_equal(O,D)
        & not_equal(O,E)
        & not_equal(O,I)
        & not_equal(P,D)
        & not_equal(P,E)
        & not_equal(P,I)
        & not_equal(D,I)
        & not_equal(E,I) )
     => ( midpoint(I,O,P) ) ) ).
