%------------------------------------------------------------------------------
% File     : gclc_thm_0710_Butterfly (original name: thm_0710_Butterfly.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Butterfly theorem
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_area_method.ax).
% English  : Assume that $OP_2 = OP_1$; $OP_3 = OP_1$; $OP_4 = OP_1$; $M$, $P_1$, $P_3$ are collinear; $M$,
%            $P_2$, $P_4$ are collinear; $XM \perp OM$; $X$, $P_2$, $P_3$ are collinear; $YM \perp OM$; $Y$,
%            $P_1$, $P_4$ are collinear. Non-degeneracy: $P_1$, $O$, $P_2$ are not collinear, $P_1$, $O$,
%            $P_3$ are not collinear, $P_1$, $O$, $P_4$ are not collinear, \ldots (79 in all). Then $M$ is the
%            midpoint of $XY$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0710_Butterfly.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   88 (   9 main;   79 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, perpendicular, not_collinear, not_equal, midpoint
%
% Comments : Source: GCLC.
%          : GCLC constructions: point P_1 32 40; point O 62 40; circle k O P_1; oncircle P_2 O P_1;
%            oncircle P_3 O P_1; oncircle P_4 O P_1; line p1p3' P_1 P_3; line p2p4' P_2 P_4;
%            line p1p4' P_1 P_4; line p2p3' P_2 P_3; intersec M p1p3' p2p4'; line om' O M; perp l' M om';
%            intersec X l' p2p3'; intersec Y l' p1p4'
%          : Translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0710_butterfly,conjecture,
    ! [O,P_2,P_1,P_3,P_4,M,X,Y] :
      ( ( congruent(O,P_2,O,P_1)
        & congruent(O,P_3,O,P_1)
        & congruent(O,P_4,O,P_1)
        & collinear(M,P_1,P_3)
        & collinear(M,P_2,P_4)
        & perpendicular(X,M,O,M)
        & collinear(X,P_2,P_3)
        & perpendicular(Y,M,O,M)
        & collinear(Y,P_1,P_4)
        & not_collinear(P_1,O,P_2)
        & not_collinear(P_1,O,P_3)
        & not_collinear(P_1,O,P_4)
        & not_collinear(P_1,O,M)
        & not_collinear(P_1,O,X)
        & not_collinear(P_1,O,Y)
        & not_collinear(P_1,P_2,P_3)
        & not_collinear(P_1,P_2,P_4)
        & not_collinear(P_1,P_2,M)
        & not_collinear(P_1,P_2,X)
        & not_collinear(P_1,P_2,Y)
        & not_collinear(P_1,P_3,P_4)
        & not_collinear(P_1,P_3,X)
        & not_collinear(P_1,P_3,Y)
        & not_collinear(P_1,P_4,M)
        & not_collinear(P_1,P_4,X)
        & not_collinear(P_1,M,X)
        & not_collinear(P_1,M,Y)
        & not_collinear(P_1,X,Y)
        & not_collinear(O,P_2,P_3)
        & not_collinear(O,P_2,P_4)
        & not_collinear(O,P_2,M)
        & not_collinear(O,P_2,X)
        & not_collinear(O,P_2,Y)
        & not_collinear(O,P_3,P_4)
        & not_collinear(O,P_3,M)
        & not_collinear(O,P_3,X)
        & not_collinear(O,P_3,Y)
        & not_collinear(O,P_4,M)
        & not_collinear(O,P_4,X)
        & not_collinear(O,P_4,Y)
        & not_collinear(O,M,X)
        & not_collinear(O,M,Y)
        & not_collinear(O,X,Y)
        & not_collinear(P_2,P_3,P_4)
        & not_collinear(P_2,P_3,M)
        & not_collinear(P_2,P_3,Y)
        & not_collinear(P_2,P_4,X)
        & not_collinear(P_2,P_4,Y)
        & not_collinear(P_2,M,X)
        & not_collinear(P_2,M,Y)
        & not_collinear(P_2,X,Y)
        & not_collinear(P_3,P_4,M)
        & not_collinear(P_3,P_4,X)
        & not_collinear(P_3,P_4,Y)
        & not_collinear(P_3,M,X)
        & not_collinear(P_3,M,Y)
        & not_collinear(P_3,X,Y)
        & not_collinear(P_4,M,X)
        & not_collinear(P_4,M,Y)
        & not_collinear(P_4,X,Y)
        & not_equal(P_1,P_3)
        & not_equal(P_2,P_4)
        & not_equal(P_2,P_3)
        & not_equal(P_1,P_4)
        & not_equal(P_1,O)
        & not_equal(P_1,P_2)
        & not_equal(P_1,M)
        & not_equal(P_1,X)
        & not_equal(P_1,Y)
        & not_equal(O,P_2)
        & not_equal(O,P_3)
        & not_equal(O,P_4)
        & not_equal(O,M)
        & not_equal(O,X)
        & not_equal(O,Y)
        & not_equal(P_2,M)
        & not_equal(P_2,X)
        & not_equal(P_2,Y)
        & not_equal(P_3,P_4)
        & not_equal(P_3,M)
        & not_equal(P_3,X)
        & not_equal(P_3,Y)
        & not_equal(P_4,M)
        & not_equal(P_4,X)
        & not_equal(P_4,Y)
        & not_equal(M,X)
        & not_equal(M,Y)
        & not_equal(X,Y) )
     => ( midpoint(M,X,Y) ) ) ).
