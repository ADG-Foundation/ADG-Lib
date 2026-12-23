%------------------------------------------------------------------------------
% File     : imo_2022_p4_faithful.p (original name: IMO 2022 Problem 4) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2022, Problem 4, official statement
% Version  : ADGlib.ax and ADGlib_definitions.ax (the current library).
% English  : Let ABCDE be a convex pentagon such that BC = DE. Assume that there is a point T inside ABCDE
%            with TB = TD, TC = TE and $\angle$ABT = $\angle$TEA. Let line AB intersect lines CD and CT at
%            points P and Q, respectively. Assume that the points P, B, A, Q occur on their line in that
%            order. Let line AE intersect lines CD and DT at points R and S, respectively. Assume that the
%            points R, E, A, S occur on their line in that order. Prove that the points P, S, Q, R lie on a
%            circle.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
%          : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2022_p4
%          : [IMO] IMO 2022 Problem 4, official statement
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo, default strategy), 100 s, one core: 23.6 s; complete proof 443 steps,
%            condensed 23; Rocq 9.3.0 accepts both Larus exports (2026-12-12).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 25.7 s / 43.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   10
%            Number of premises      :   29 (  12 main;    4 non-degeneracy;   13 order/orientation)
%            Predicates used         : sameOrientation, congruent, fullAngle = ..., collinear, between,
%                                      concyclic, not_equal
%
% Comments : Source: Newclid.
%          : IMO problem of AlphaGeometry/Newclid, formalized by hand from the official statement, 2026-11-12;
%            only the official hypotheses, no diagram-derived facts (cf. the Newclid version in Unknown/IMO_newclid/).
%          : Note: Convex pentagon: all consecutive triples have the orientation of ABC (convexity with the
%            order of vertices); T inside: T on the inner side of each edge.
%          : Note: $\angle$ABT = $\angle$TEA as the directed full angle from BA to BT equal to that from ET to EA (same
%            orientation of the convex pentagon).
%          : Moved: 2026-12-12 from Unknown/IMO_faithful to Theorems/IMO_faithful: the whole problem is
%            proved (see the Proved line).
%          : Note: The not_equal premises B != A, B != T, E != T, E != A (lines of the encoding, added 2026-12-19)
%            are derived: Larus/geo proves each from the official premises.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_2022_p4_faithful,conjecture,
    ! [A,B,C,D,E,T,P,Q,R,S] :
      ( ( sameOrientation(A,B,C,B,C,D)
        & sameOrientation(A,B,C,C,D,E)
        & sameOrientation(A,B,C,D,E,A)
        & sameOrientation(A,B,C,E,A,B)
        & sameOrientation(A,B,T,A,B,C)
        & sameOrientation(B,C,T,A,B,C)
        & sameOrientation(C,D,T,A,B,C)
        & sameOrientation(D,E,T,A,B,C)
        & sameOrientation(E,A,T,A,B,C)
        & congruent(B,C,D,E)
        & congruent(T,B,T,D)
        & congruent(T,C,T,E)
        & fullAngle(B,A,B,T) = fullAngle(E,T,E,A)
        & collinear(P,A,B)
        & collinear(P,C,D)
        & collinear(Q,A,B)
        & collinear(Q,C,T)
        & between(P,B,A)
        & between(B,A,Q)
        & collinear(R,A,E)
        & collinear(R,C,D)
        & collinear(S,A,E)
        & collinear(S,D,T)
        & between(R,E,A)
        & between(E,A,S)
        & not_equal(B,A)
        & not_equal(B,T)
        & not_equal(E,T)
        & not_equal(E,A) )
     => ( concyclic(S,P,Q,R) ) ) ).
