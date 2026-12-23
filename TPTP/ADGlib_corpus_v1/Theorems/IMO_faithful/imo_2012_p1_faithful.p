%------------------------------------------------------------------------------
% File     : imo_2012_p1_faithful.p (original name: IMO 2012, Problem 1) : TPTP-ADGlib (2026-11-29).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2012, Problem 1, official statement
% Version  : ADGlib.ax and ADGlib_definitions.ax (the current library).
% English  : Given triangle ABC the point J is the centre of the excircle opposite the vertex A. This
%            excircle is tangent to the side BC at M, and to the lines AB and AC at K and L, respectively.
%            The lines LM and BJ meet at F, and the lines KM and CJ meet at G. Let S be the point of
%            intersection of the lines AF and BC, and let T be the point of intersection of the lines AG and
%            BC. Prove that M is the midpoint of ST.
%
% Refs     : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [IMO] IMO 2012, Problem 1, official statement
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo, default strategy), 100 s, one core: 0.3 s; complete proof 53 steps,
%            condensed 13; Rocq 9.3.0 accepts both Larus exports (2026-12-12).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 10.7 s / 4.1 s; tuned 24-strategy portfolio, 24 cores: 9.3 s.
% Syntax   : Number of points        :   11
%            Predicates used         : not_collinear, foot, congruent, sameOrientation, not_equal, collinear, midpoint
%
% Comments : Formalized by hand from the official statement, 2026-11-29; only the official
%            hypotheses, no diagram-derived facts.
%          : Note: The excircle opposite A: J is equidistant from the three lines (feet M, K, L) and lies on
%            the other side of BC than A.
%          : Note: 'The lines LM and BJ (KM and CJ) meet' presupposes these lines: L != M, B != J, K != M, C != J.
%          : Moved: 2026-12-07 from Unknown/IMO_faithful to Theorems/IMO_faithful: all parts of the problem are
%            proved with ADGlib_IMO.ax, the lemma set of the IMO formulations at that time (now merged into
%            ADGlib.ax).
%          : Note: The not_equal premises B != C, A != B, A != C (lines of the encoding, added 2026-12-19) are
%            derived: Larus/geo proves each from the official premises.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').


% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 19 -> 14.
fof(imo_2012_p1_faithful,conjecture,
    ! [A,B,C,J,M,K,L,F,G,S,T] :
      ( ( foot(M,J,B,C)
        & foot(K,J,A,B)
        & foot(L,J,A,C)
        & congruent(J,M,J,K)
        & congruent(J,M,J,L)
        & sameOrientation(B,C,J,C,B,A)
        & collinear(F,L,M)
        & collinear(F,B,J)
        & collinear(G,K,M)
        & collinear(G,C,J)
        & collinear(S,A,F)
        & collinear(S,B,C)
        & collinear(T,A,G)
        & collinear(T,B,C)
        & not_equal(B,C)
        & not_equal(A,B)
        & not_equal(A,C) )
     => ( midpoint(M,S,T) ) ) ).
