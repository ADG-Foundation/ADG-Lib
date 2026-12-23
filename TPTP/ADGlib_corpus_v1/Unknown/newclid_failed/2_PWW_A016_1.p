%------------------------------------------------------------------------------
% File     : 2_PWW_A016_1 (original name: 2_PWW/A016_1.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 2_PWW/A016_1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA \perp CB$; $\angle[CA,CD] = \angle[CD,CB]$; $B$, $D$, $A$ are collinear;
%            $AB \parallel EF$; $AF \parallel BE$; $AB \perp BE$; $AB = BE$; $BE = EF$; $EF = FA$; $AE = BF$;
%            $AE \perp BF$; $D$, $G$, $C$ are collinear; $E$, $G$, $F$ are collinear; $D$, $H$, $C$ are
%            collinear; $E$, $H$, $A$ are collinear. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$,
%            $B$, $E$ are not collinear, $A$, $B$, $F$ are not collinear, \ldots (76 in all). Order and
%            orientation: $ABF$ and $AEF$ have the same orientation; \ldots (7 in all). Then
%            \texttt{congruentTrianglesDirectly(H,D,A,H,G,E)}.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/2_PWW/A016_1.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   98 (  15 main;   76 non-degeneracy;    7 order/orientation)
%            Predicates used         : perpendicular, fullAngle = ..., collinear, parallel, congruent,
%                                      not_collinear, not_equal, sameOrientation, sameAngleType,
%                                      congruentTrianglesDirectly, between
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; R_TRIANGLE C A B; ANGLE_BISECTOR D A C B;
%            ON_LINE D A B; SQUARE A B E F; INTERSECTION_LL G C D F E; LINE A E; INTERSECTION_LL H C D A E
%          : JGEX goal: SHOW: CON_TRIANGLE H D A H G E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation premises from the diagram: sameOrientation facts that Newclid's
%            proof checks numerically (sameclock), and those JGEX's GDD prover reads off its drawing in
%            triangle congruence/similarity steps; each holds in JGEX's drawing.
%          : Fixed: 2026-12-21 added between(A,H,E): the premise sameAngleType occurs in no axiom, so without
%            this premise the conjecture is not provable.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_2_pww_a016_1,conjecture,
    ! [C,A,B,D,E,F,G,H] :
      ( ( perpendicular(C,A,C,B)
        & fullAngle(C,A,C,D) = fullAngle(C,D,C,B)
        & collinear(B,D,A)
        & parallel(A,B,E,F)
        & parallel(A,F,B,E)
        & perpendicular(A,B,B,E)
        & congruent(A,B,B,E)
        & congruent(B,E,E,F)
        & congruent(E,F,F,A)
        & congruent(A,E,B,F)
        & perpendicular(A,E,B,F)
        & collinear(D,G,C)
        & collinear(E,G,F)
        & collinear(D,H,C)
        & collinear(E,H,A)
        & not_collinear(A,B,C)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,B,G)
        & not_collinear(A,B,H)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,C,G)
        & not_collinear(A,C,H)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,D,G)
        & not_collinear(A,D,H)
        & not_collinear(A,E,F)
        & not_collinear(A,E,G)
        & not_collinear(A,F,G)
        & not_collinear(A,F,H)
        & not_collinear(A,G,H)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,C,G)
        & not_collinear(B,C,H)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,D,H)
        & not_collinear(B,E,F)
        & not_collinear(B,E,G)
        & not_collinear(B,E,H)
        & not_collinear(B,F,G)
        & not_collinear(B,G,H)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_collinear(C,E,H)
        & not_collinear(C,F,G)
        & not_collinear(C,F,H)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_collinear(D,E,H)
        & not_collinear(D,F,G)
        & not_collinear(D,F,H)
        & not_collinear(E,F,H)
        & not_collinear(E,G,H)
        & not_collinear(F,G,H)
        & not_equal(D,A)
        & not_equal(G,C)
        & not_equal(G,F)
        & not_equal(H,C)
        & not_equal(H,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(B,H)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(D,H)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(E,H)
        & not_equal(F,H)
        & not_equal(G,H) 
        & sameOrientation(A,B,F,A,E,F)
        & sameOrientation(A,C,D,B,H,D)
        & sameOrientation(B,C,F,B,D,G)
        & sameAngleType(B,F,H,D,G,H)
        & sameOrientation(A,D,H,E,G,H)
        & sameOrientation(A,H,G,E,H,D)
        & between(A,H,E))
     => ( congruentTrianglesDirectly(H,D,A,H,G,E) ) ) ).
