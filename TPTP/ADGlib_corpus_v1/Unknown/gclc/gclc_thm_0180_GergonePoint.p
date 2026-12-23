%------------------------------------------------------------------------------
% File     : gclc_thm_0180_GergonePoint (original name: thm_0180_GergonePoint.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Gergonne point
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AI] = \angle[AI,AC]$; $\angle[BC,BI] = \angle[BI,BA]$; $G$, $A$, $D$ are
%            collinear; $G$, $B$, $E$ are collinear; $D$ is the foot of the perpendicular from $I$ to $BC$;
%            $E$ is the foot of the perpendicular from $I$ to $AC$; $F$ is the foot of the perpendicular from
%            $I$ to $AB$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $I$ are not collinear,
%            $A$, $B$, $D$ are not collinear, \ldots (78 in all). Order and orientation: $ABI$ and $AIC$ have
%            the same orientation; \ldots (2 in all). Then $C$, $F$, $G$ are collinear.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0180_GergonePoint.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   87 (   7 main;   78 non-degeneracy;    2 order/orientation)
%            Predicates used         : fullAngle = ..., collinear, foot, not_collinear, not_equal,
%                                      sameOrientation
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 20; point B 80 20; point C 70 70; bis ba B A C; bis bb C B A;
%            bis bc A C B; line a B C; line b A C; line c A B; intersec I ba bb; foot D I a; foot E I b;
%            foot F I c; line ad A D; line be B E; line cf C F; intersec G ad be
%          : Translated automatically.
%          : Added: 2026-11-14 GCLC's bis is the internal angle bisector; the full-angle equation alone also
%            fits the external one. sameOrientation(B,A,X,B,X,C) selects the internal bisector of angle ABC
%            for a point X on it, and points on one bisector are collinear (, 2026-11-14).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0180_gergonepoint,conjecture,
    ! [A,B,I,C,G,D,E,F] :
      ( ( fullAngle(A,B,A,I) = fullAngle(A,I,A,C)
        & fullAngle(B,C,B,I) = fullAngle(B,I,B,A)
        & collinear(G,A,D)
        & collinear(G,B,E)
        & foot(D,I,B,C)
        & foot(E,I,A,C)
        & foot(F,I,A,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,I)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,G)
        & not_collinear(A,C,I)
        & not_collinear(A,C,D)
        & not_collinear(A,C,F)
        & not_collinear(A,C,G)
        & not_collinear(A,I,D)
        & not_collinear(A,I,E)
        & not_collinear(A,I,F)
        & not_collinear(A,I,G)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,E,F)
        & not_collinear(A,E,G)
        & not_collinear(A,F,G)
        & not_collinear(B,C,I)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,C,G)
        & not_collinear(B,I,D)
        & not_collinear(B,I,E)
        & not_collinear(B,I,F)
        & not_collinear(B,I,G)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,E,F)
        & not_collinear(B,F,G)
        & not_collinear(C,I,D)
        & not_collinear(C,I,E)
        & not_collinear(C,I,F)
        & not_collinear(C,I,G)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_collinear(I,D,E)
        & not_collinear(I,D,F)
        & not_collinear(I,D,G)
        & not_collinear(I,E,F)
        & not_collinear(I,E,G)
        & not_collinear(I,F,G)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_collinear(D,F,G)
        & not_collinear(E,F,G)
        & not_equal(B,C)
        & not_equal(A,C)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,E)
        & not_equal(A,I)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(B,I)
        & not_equal(B,D)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(C,I)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(I,D)
        & not_equal(I,E)
        & not_equal(I,F)
        & not_equal(I,G)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(F,G) 
        & sameOrientation(A,B,I,A,I,C)
        & sameOrientation(B,C,I,B,I,A))
     => ( collinear(C,F,G) ) ) ).
