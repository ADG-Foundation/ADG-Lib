%------------------------------------------------------------------------------
% File     : gclc_thm_0900_IsoscelesRightTriangle (original name: thm_0900_IsoscelesRightTriangle.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Isosceles Right Triangle Problem
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_area_method.ax).
% English  : Assume that $BC \perp AC$; $CB = CA$; $B1C \perp AC$; $CB1 = CA$; $E$, $A$, $C$ are collinear;
%            $DE \parallel AB$; $DC \perp AC$; $LC \perp BE$; $L$, $A$, $B$ are collinear; $KD \perp BE$; $K$,
%            $A$, $B$ are collinear. Non-degeneracy: $C$, $A$, $L$ are not collinear, $C$, $B$, $L$ are not
%            collinear, $A$, $B$, $E$ are not collinear, \ldots (19 in all). Then $L$ is the midpoint of $KA$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0900_IsoscelesRightTriangle.gcl
%
% Status   : Theorem
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.8 s / 1.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    8
%            Number of premises      :   30 (  11 main;   19 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, parallel, not_collinear, not_equal,
%                                      midpoint
%
% Comments : Source: GCLC.
%          : GCLC constructions: point C 20 20; point A 90 20; circle k C A; line ac A C; perp bc C ac;
%            intersec2 B B1 bc k; online E A C; line ab A B; line be B E; parallel ed E ab; intersec D ed bc;
%            perp cl C be; perp dk D be; intersec L cl ab; intersec K dk ab
%          : Translated automatically.
%          : 2026-11-26 proved in parts: all 59 steps of Newclid's proof proved by Vampire (current library,
%            48-core server); premises: ground cut with the needed axioms 86 -> 40; the cut _needed_axioms variant
%            proved as a whole in 134.641 s; the cut main file not proved with the full library (casc, 1000 s);
%            moved from Unknown/gclc.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 40 -> 29.
fof(gclc_thm_0900_isoscelesrighttriangle,conjecture,
    ! [B,C,A,B1,E,D,L,K] :
      ( ( perpendicular(B,C,A,C)
        & congruent(C,B,C,A)
        & perpendicular(B1,C,A,C)
        & congruent(C,B1,C,A)
        & collinear(E,A,C)
        & parallel(D,E,A,B)
        & perpendicular(D,C,A,C)
        & perpendicular(L,C,B,E)
        & collinear(L,A,B)
        & perpendicular(K,D,B,E)
        & collinear(K,A,B)
        & not_collinear(C,A,L)
        & not_collinear(C,B,L)
        & not_collinear(A,B,E)
        & not_collinear(B,E,D)
        & not_equal(A,C)
        & not_equal(A,B)
        & not_equal(C,B)
        & not_equal(C,B1)
        & not_equal(C,E)
        & not_equal(C,D)
        & not_equal(C,L)
        & not_equal(A,K)
        & not_equal(B,B1)
        & not_equal(B,K)
        & not_equal(B1,D)
        & not_equal(E,D)
        & not_equal(D,K)
        & not_equal(L,K)
        & not_equal(B,E) )
     => ( midpoint(L,K,A) ) ) ).
