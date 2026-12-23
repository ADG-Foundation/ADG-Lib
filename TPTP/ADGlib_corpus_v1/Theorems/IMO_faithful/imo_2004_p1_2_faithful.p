%------------------------------------------------------------------------------
% File     : imo_2004_p1_2_faithful.p (original name: IMO 2004, Problem 1 (part 2 of 2)) : TPTP-ADGlib (2026-11-29).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2004, Problem 1 (part 2 of 2), official statement
% Version  : ADGlib.ax and ADGlib_definitions.ax (the current library).
% English  : Let ABC be an acute-angled triangle with AB $\neq$ AC. The circle with diameter BC intersects
%            the sides AB and AC at M and N respectively. Denote by O the midpoint of the side BC. The
%            bisectors of the angles $\angle BAC$ and $\angle MON$ intersect at R. Prove that the
%            circumcircles of the triangles BMR and CNR have a common point lying on the side BC.
%
% Refs     : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [IMO] IMO 2004, Problem 1 (part 2 of 2), official statement
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo, default strategy), 100 s, one core: 1.9 s (laptop); complete proof 349
%            steps, condensed 27; Rocq accepts the plain Larus export (2026-12-22).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.2 s / 2.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 137.5 s (all measured on the formulation before the change of 2026-12-22).
% Syntax   : Number of points        :    8
%            Predicates used         : not_collinear, midpoint, congruent, between, fullAngle, sameOrientation, collinear, concyclic, not_equal
%
% Comments : Formalized by hand from the official statement, 2026-11-29; only the official
%            hypotheses, no diagram-derived facts.
%          : Note: 'Acute' is not stated (no predicate). 'AB $\neq$ AC' is stated as not_perpendicular(A,O,B,C):
%            A is not on the perpendicular bisector of BC (it makes the two bisectors different lines).
%          : Note: Internal bisectors: equal full angles, and the two triangles at the vertex have the same
%            orientation.
%          : Note: K is the point where the line AR meets BC; the common point is K: K lies on the circle
%            BMR (file _1), and on the circle CNR and on the side BC (file _2).
%          : Changed: 2026-12-22, K was the second point of the circle BMR on the line BC (K != B), which
%            assumed that this circle is not tangent to BC at B; now K is defined by AR and BC, with no
%            extra assumption.
%          : Moved: 2026-12-07 from Unknown/IMO_faithful to Theorems/IMO_faithful: all parts of the problem are
%            proved with ADGlib_IMO.ax, the lemma set of the IMO formulations at that time (now merged into
%            ADGlib.ax).
%          : Note: The not_equal premises A != B, A != R, A != C, O != M, O != R, O != N (lines of the encoding,
%            added 2026-12-19) are derived: Larus/geo proves each from the official premises.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').


% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 15 -> 14.
fof(imo_2004_p1_2_faithful,conjecture,
    ! [A,B,C,O,M,N,R,K] :
      ( ( not_collinear(A,B,C)
        & midpoint(O,B,C)
        & not_perpendicular(A,O,B,C)
        & congruent(O,M,O,B)
        & between(A,M,B)
        & congruent(O,N,O,B)
        & between(A,N,C)
        & fullAngle(A,B,A,R) = fullAngle(A,R,A,C)
        & sameOrientation(A,B,R,A,R,C)
        & fullAngle(O,M,O,R) = fullAngle(O,R,O,N)
        & sameOrientation(O,M,R,O,R,N)
        & collinear(K,B,C)
        & collinear(K,A,R)
        & not_equal(A,B)
        & not_equal(A,R)
        & not_equal(A,C)
        & not_equal(O,M)
        & not_equal(O,R)
        & not_equal(O,N) )
     => ( concyclic(K,C,N,R) & between(B,K,C) ) ) ).
