%------------------------------------------------------------------------------
% File     : gclc_thm_0352_Example152 (original name: thm_0352_Example152.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 152 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AP] = \angle[AP,AC]$; $CP \perp PA$; $\angle[BA,BQ] = \angle[BQ,BC]$;
%            $CQ \perp QB$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $P$ are not collinear,
%            $A$, $B$, $Q$ are not collinear, \ldots (20 in all). Order and orientation: $ABP$ and $APC$ have
%            the same orientation; \ldots (2 in all). Then $PQ \parallel AB$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0352_Example152.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :    5
%            Number of premises      :   26 (   4 main;   20 non-degeneracy;    2 order/orientation)
%            Predicates used         : fullAngle = ..., sameOrientation, perpendicular, not_collinear,
%                                      not_equal, parallel
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 30 30; point B 100 30; point C 50 88; bis s1 B A C; bis s2 A B C;
%            foot P C s1; foot Q C s2; line p P Q
%          : Translated automatically.
%          : Added: 2026-11-14 newly translated: extended (foot on / line perpendicular to a bisector, an
%            unused point coinciding with another one dropped, and the goal forms: cot = 0, products of signed
%            ratios, a constant times products of segments (squared distances), tangent addition as full
%            angles).
%          : Status: 2026-12-02 CounterSatisfiable with the point-only library (efdbac3; casc, 48 cores):
%            the goal holds in the GCLC drawing, but the classical proof reflects C in both bisectors (the
%            images lie on AB, and P, Q are midpoints, so PQ is a midline), i.e. needs auxiliary points,
%            which Horn lemmas over the given points cannot provide.  Kept in Unknown as such an example.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0352_example152,conjecture,
    ! [A,B,P,C,Q] :
      ( ( fullAngle(A,B,A,P) = fullAngle(A,P,A,C)
        & sameOrientation(A,B,P,A,P,C)
        & perpendicular(C,P,P,A)
        & fullAngle(B,A,B,Q) = fullAngle(B,Q,B,C)
        & sameOrientation(B,A,Q,B,Q,C)
        & perpendicular(C,Q,Q,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,P)
        & not_collinear(A,B,Q)
        & not_collinear(A,C,P)
        & not_collinear(A,C,Q)
        & not_collinear(A,P,Q)
        & not_collinear(B,C,P)
        & not_collinear(B,C,Q)
        & not_collinear(B,P,Q)
        & not_collinear(C,P,Q)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(B,C)
        & not_equal(B,P)
        & not_equal(B,Q)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(P,Q) )
     => ( parallel(P,Q,A,B) ) ) ).
