%------------------------------------------------------------------------------
% File     : imo_2000_p6_faithful.p (original name: IMO 2000 Problem 6) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2000, Problem 6, official statement
% Version  : ADGlib_IMO.ax only (the dedicated lemma set of the faithful IMO formulations, 2026-12-03).
% English  : A1A2A3 is an acute-angled triangle. The foot of the altitude from Ai is Ki and the incircle
%            touches the side opposite Ai at Li. The line K1K2 is reflected in the line L1L2. Similarly, the
%            line K2K3 is reflected in L2L3 and K3K1 is reflected in L3L1. Show that the three new lines form
%            a triangle with vertices on the incircle.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
%          : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2000_p6
%          : [IMO] IMO 2000 Problem 6, official statement
%
% Status   : Unknown
% Syntax   : Number of points        :   19
%            Number of premises      :   34 (  18 main;   10 non-degeneracy;    6 order/orientation)
%            Predicates used         : not_collinear, foot, midpoint, between, fullAngle = ..., sameOrientation,
%                                      congruent, not_equal, collinear
%
% Comments : Source: Newclid.
%          : IMO problem of AlphaGeometry/Newclid, formalized by hand from the official statement, 2026-11-12;
%            only the official hypotheses, no diagram-derived facts (cf. the Newclid version in Unknown/IMO_newclid/).
%          : Note: I is the incentre: two internal bisectors and I inside the triangle (the sameOrientation
%            facts exclude the excentres).
%          : Note: The reflection X of a point K in the line L1L2 is given by the foot N of K on L1L2, the midpoint
%            of KX (2026-12-21; before: the point X other than K with L1X = L1K and L2X = L2K, which excluded
%            the isosceles triangles, where some K is on the line and is its own reflection).
%          : Note: One vertex of the new triangle (the intersection of the reflections of K1K2 and K2K3); the
%            other two follow by symmetry.
%          : Note: 'Acute' is stated by the feet of the altitudes: K1, K2, K3 are strictly inside the sides, i.e.
%            between the vertices (2026-12-21; before: not stated).
%          : Note: The not_equal premises A2 != A3, A3 != A1, A1 != A2, A1 != I, A2 != I (lines of the encoding,
%            added 2026-12-19) are derived: Larus/geo proves each from the official premises.
%          : Note: L1 != L2 and L2 != L3 (added 2026-12-21, for the lines of the reflections) hold as the feet are on
%            two different sides of the triangle and none is a vertex.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_2000_p6_faithful,conjecture,
    ! [A1,A2,A3,I,K1,K2,K3,L1,L2,L3,N1,N2,N3,N4,X1,X2,Y2,Y3,Z] :
      ( ( not_collinear(A1,A2,A3)
        & foot(K1,A1,A2,A3)
        & foot(K2,A2,A3,A1)
        & foot(K3,A3,A1,A2)
        & between(A2,K1,A3)
        & between(A3,K2,A1)
        & between(A1,K3,A2)
        & fullAngle(A1,A2,A1,I) = fullAngle(A1,I,A1,A3)
        & fullAngle(A2,A3,A2,I) = fullAngle(A2,I,A2,A1)
        & sameOrientation(A1,A2,I,A1,A2,A3)
        & sameOrientation(A2,A3,I,A2,A3,A1)
        & sameOrientation(A3,A1,I,A3,A1,A2)
        & foot(L1,I,A2,A3)
        & foot(L2,I,A3,A1)
        & foot(L3,I,A1,A2)
        & foot(N1,K1,L1,L2)
        & midpoint(N1,K1,X1)
        & foot(N2,K2,L1,L2)
        & midpoint(N2,K2,X2)
        & foot(N3,K2,L2,L3)
        & midpoint(N3,K2,Y2)
        & foot(N4,K3,L2,L3)
        & midpoint(N4,K3,Y3)
        & collinear(Z,X1,X2)
        & collinear(Z,Y2,Y3)
        & not_equal(L1,L2)
        & not_equal(L2,L3)
        & not_equal(X1,X2)
        & not_equal(Y2,Y3)
        & not_equal(A2,A3)
        & not_equal(A3,A1)
        & not_equal(A1,A2)
        & not_equal(A1,I)
        & not_equal(A2,I) )
     => ( congruent(I,Z,I,L1) ) ) ).
