%------------------------------------------------------------------------------
% File     : gclc_thm_0080_AltitudeDual (original name: thm_0080_AltitudeDual.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Dual Altitude Theorem
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DO \perp OA$; $D$, $B$, $C$ are collinear; $EO \perp OB$; $E$, $C$, $A$ are
%            collinear; $FO \perp OC$; $F$, $A$, $B$ are collinear. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $O$ are not collinear, $A$, $B$, $D$ are not collinear, \ldots (52 in all).
%            Then $D$, $E$, $F$ are collinear.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0080_AltitudeDual.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   58 (   6 main;   52 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, collinear, not_collinear, not_equal
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 20; point B 80 20; point C 40 60; point O 75 45; line bc B C;
%            line ca C A; line ab A B; line oa O A; perp od O oa; intersec D od bc; line ob O B; perp oe O ob;
%            intersec E oe ca; line oc O C; perp of O oc; intersec F of ab; line def D E
%          : Translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0080_altitudedual,conjecture,
    ! [D,O,A,B,C,E,F] :
      ( ( perpendicular(D,O,O,A)
        & collinear(D,B,C)
        & perpendicular(E,O,O,B)
        & collinear(E,C,A)
        & perpendicular(F,O,O,C)
        & collinear(F,A,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,O)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,C,O)
        & not_collinear(A,C,D)
        & not_collinear(A,C,F)
        & not_collinear(A,O,D)
        & not_collinear(A,O,E)
        & not_collinear(A,O,F)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,E,F)
        & not_collinear(B,C,O)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,O,D)
        & not_collinear(B,O,E)
        & not_collinear(B,O,F)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,E,F)
        & not_collinear(C,O,D)
        & not_collinear(C,O,E)
        & not_collinear(C,O,F)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,E,F)
        & not_collinear(O,D,E)
        & not_collinear(O,D,F)
        & not_collinear(O,E,F)
        & not_equal(B,C)
        & not_equal(C,A)
        & not_equal(A,B)
        & not_equal(A,O)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(B,O)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,O)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(O,D)
        & not_equal(O,E)
        & not_equal(O,F)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(E,F) )
     => ( collinear(D,E,F) ) ) ).
