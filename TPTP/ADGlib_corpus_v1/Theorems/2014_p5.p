%------------------------------------------------------------------------------
% File     : 2014_p5 (original name: 2014_p5, usamo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : USAMO 2014, Problem 5
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ACH$; $O2$ is the circumcenter of $ABC$; $X$ is the
%            circumcenter of $ABP$; $OP = AO$; $\angle[AB,AP] = \angle[AP,AC]$; $AB \perp CH$; $AH \perp BC$;
%            $AP \perp CY$; $AY \perp CP$. Non-degeneracy: $A$, $B$, $P$ are not collinear, $A$, $C$, $H$ are
%            not collinear, $B$, $C$, $Y$ are not collinear, \ldots (13 in all). Order and orientation: $AOO2$
%            and $O2YX$ have the same orientation. Then $XY = AO2$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/usamo.txt, entry 2014_p5
%
% Status   : Theorem
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 5.1 s / 5.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    9
%            Number of premises      :   23 (   9 main;   13 non-degeneracy;    1 order/orientation)
%            Predicates used         : circumcenter, congruent, fullAngle = ..., perpendicular, sameOrientation,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset usamo.txt: Collection of problems from the USAMO that were used to build
%            different benchmarks for Newclid.
%          : Newclid statement: a b c = triangle a b c; h = orthocenter h a b c; o = circle o a h c; p =
%            on_circle p o a, angle_bisector p b a c; x = circle x a p b; y = orthocenter y a p c; o2 = circle
%            o2 a b c ? cong o2 a x y
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 139 -> 22.
fof(c_2014_p5,conjecture,
    ! [O,A,C,H,O2,B,X,P,Y] :
      ( ( circumcenter(O,A,C,H)
        & circumcenter(O2,A,B,C)
        & circumcenter(X,A,B,P)
        & congruent(O,P,A,O)
        & fullAngle(A,B,A,P) = fullAngle(A,P,A,C)
        & perpendicular(A,B,C,H)
        & perpendicular(A,H,B,C)
        & perpendicular(A,P,C,Y)
        & perpendicular(A,Y,C,P)
        & sameOrientation(A,O,O2,O2,Y,X)
        & not_collinear(A,B,P)
        & not_collinear(A,C,H)
        & not_collinear(B,C,Y)
        & not_collinear(O,X,O2)
        & not_equal(A,B)
        & not_equal(A,H)
        & not_equal(A,P)
        & not_equal(A,Y)
        & not_equal(B,C)
        & not_equal(C,H)
        & not_equal(C,P)
        & not_equal(C,Y)
        & not_equal(A,C) )
     => ( congruent(X,Y,A,O2) ) ) ).
