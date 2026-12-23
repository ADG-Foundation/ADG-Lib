%------------------------------------------------------------------------------
% File     : imo_2009_p2_faithful.p (original name: IMO 2009 Problem 2) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2009, Problem 2, official statement
% Version  : ADGlib.ax and ADGlib_definitions.ax (the current library).
% English  : Let ABC be a triangle with circumcentre O. The points P and Q are interior points of the sides CA
%            and AB, respectively. Let K, L and M be the midpoints of the segments BP, CQ and PQ,
%            respectively, and let $\Gamma$ be the circle passing through K, L and M. Suppose that the line PQ
%            is tangent to the circle $\Gamma$. Prove that OP = OQ.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
%          : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2009_p2
%          : [IMO] IMO 2009 Problem 2, official statement
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo, default strategy), 100 s, one core: 15.9 s; complete proof 157 steps,
%            condensed 14; Rocq 9.3.0 accepts both Larus exports (2026-12-12).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 11.7 s / 11.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   10
%            Number of premises      :   11 (   6 main;    3 non-degeneracy;    2 order/orientation)
%            Predicates used         : not_collinear, circumcenter, between, midpoint, perpendicular,
%                                      not_equal, congruent
%
% Comments : Source: Newclid.
%          : IMO problem of AlphaGeometry/Newclid, formalized by hand from the official statement, 2026-11-12;
%            only the official hypotheses, no diagram-derived facts (cf. the Newclid version in Unknown/IMO_newclid/).
%          : Note: $\Gamma$ is given by its centre W; the tangency of PQ at M (which lies on PQ and on $\Gamma$) is WM _|_ PQ.
%          : Moved: 2026-12-07 from Unknown/IMO_faithful to Theorems/IMO_faithful: all parts of the problem are
%            proved with ADGlib_IMO.ax, the lemma set of the IMO formulations at that time (now merged into
%            ADGlib.ax).
%          : Note: The not_equal premises P != Q (lines of the encoding, added 2026-12-19) are derived: Larus/geo
%            proves each from the official premises.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_2009_p2_faithful,conjecture,
    ! [A,B,C,O,P,Q,K,L,M,W] :
      ( ( not_collinear(A,B,C)
        & circumcenter(O,A,B,C)
        & between(C,P,A)
        & between(A,Q,B)
        & midpoint(K,B,P)
        & midpoint(L,C,Q)
        & midpoint(M,P,Q)
        & circumcenter(W,K,L,M)
        & perpendicular(W,M,P,Q)
        & not_equal(W,M)
        & not_equal(P,Q) )
     => ( congruent(O,P,O,Q) ) ) ).
