%------------------------------------------------------------------------------
% File     : imo_2010_p4_faithful.p (original name: IMO 2010, Problem 4) : TPTP-ADGlib (2026-11-29).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2010, Problem 4, official statement
% Version  : ADGlib.ax and ADGlib_definitions.ax (the current library).
% English  : Let P be a point inside the triangle ABC. The lines AP, BP and CP intersect the circumcircle
%            $\Gamma$ of triangle ABC again at the points K, L and M respectively. The tangent to $\Gamma$ at
%            C intersects the line AB at S. Suppose that SC = SP. Prove that MK = ML.
%
% Refs     : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [IMO] IMO 2010, Problem 4, official statement
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo, default strategy), 100 s, one core: 9.7 s; complete proof 260 steps,
%            condensed 25; Rocq 9.3.0 accepts both Larus exports (2026-12-12).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 4.0 s / 4.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    9
%            Predicates used         : not_collinear, sameOrientation, circumcenter, collinear, congruent, not_equal, perpendicular
%
% Comments : Formalized by hand from the official statement, 2026-11-29; only the official
%            hypotheses, no diagram-derived facts.
%          : Note: $\Gamma$ is given by its centre O.
%          : Note: P inside ABC: ABP, BCP, CAP have the orientation of ABC.
%          : Moved: 2026-12-07 from Unknown/IMO_faithful to Theorems/IMO_faithful: all parts of the problem are
%            proved with ADGlib_IMO.ax, the lemma set of the IMO formulations at that time (now merged into
%            ADGlib.ax).
%          : Note: The not_equal premises O != C, C != S (lines of the encoding, added 2026-12-19) are derived:
%            Larus/geo proves each from the official premises.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').


% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 17 -> 16.
fof(imo_2010_p4_faithful,conjecture,
    ! [A,B,C,P,O,K,L,M,S] :
      ( ( sameOrientation(A,B,P,A,B,C)
        & sameOrientation(B,C,P,A,B,C)
        & sameOrientation(C,A,P,A,B,C)
        & circumcenter(O,A,B,C)
        & collinear(K,A,P)
        & congruent(O,K,O,A)
        & not_equal(K,A)
        & collinear(L,B,P)
        & congruent(O,L,O,A)
        & not_equal(L,B)
        & collinear(M,C,P)
        & congruent(O,M,O,A)
        & not_equal(M,C)
        & perpendicular(O,C,C,S)
        & collinear(S,A,B)
        & congruent(S,C,S,P)
        & not_equal(O,C)
        & not_equal(C,S) )
     => ( congruent(M,K,M,L) ) ) ).
