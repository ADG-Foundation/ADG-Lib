%------------------------------------------------------------------------------
% File     : imo_2014_p4_weakened.p (original name: IMO 2014, Problem 4) : TPTP-ADGlib (2026-11-29).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2014, Problem 4, official statement without the claim that BM and CN meet
% Version  : ADGlib.ax and ADGlib_definitions.ax (the current library).
% English  : Points P and Q lie on side BC of acute-angled triangle ABC so that $\angle PAB = \angle BCA$ and
%            $\angle CAQ = \angle ABC$. Points M and N lie on lines AP and AQ, respectively, such that P is
%            the midpoint of AM, and Q is the midpoint of AN. Prove that lines BM and CN intersect on the
%            circumcircle of triangle ABC.
%
% Refs     : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [IMO] IMO 2014, Problem 4, official statement
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo, default strategy), 100 s, one core: 2.3 s; complete proof 263 steps,
%            condensed 20; Rocq 9.3.0 accepts both Larus exports (2026-12-12).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.9 s / 1.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 94.5 s.
% Syntax   : Number of points        :    8
%            Predicates used         : not_collinear, between, fullAngle, midpoint, collinear, concyclic
%
% Comments : Formalized by hand from the official statement, 2026-11-29; only the official
%            hypotheses, no diagram-derived facts.
%          : Note: 'Acute' is not stated (no predicate).
%          : Note: The angle conditions as full angles, with the orientation of the official configuration
%            (checked numerically).
%          : Note: Z is the intersection of BM and CN.
%          : Moved: 2026-12-07 from Unknown/IMO_faithful to Theorems/IMO_faithful: all parts of the problem are
%            proved with ADGlib_IMO.ax, the lemma set of the IMO formulations at that time (now merged into
%            ADGlib.ax).
%          : Moved: 2026-12-13 from Theorems/IMO_faithful to Theorems, renamed from imo_2014_p4_faithful.p:
%            the conjecture assumes a common point Z of the lines BM and CN, while the official problem also
%            claims that these lines meet; so it is not a faithful formulation.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').


fof(imo_2014_p4_weakened,conjecture,
    ! [A,B,C,P,Q,M,N,Z] :
      ( ( not_collinear(A,B,C)
        & between(B,P,C)
        & between(B,Q,C)
        & fullAngle(A,P,A,B) = fullAngle(C,B,C,A)
        & fullAngle(A,C,A,Q) = fullAngle(B,A,B,C)
        & midpoint(P,A,M)
        & midpoint(Q,A,N)
        & collinear(Z,B,M)
        & collinear(Z,C,N)
        & not_equal(A,P)
        & not_equal(A,B)
        & not_equal(C,B)
        & not_equal(C,A)
        & not_equal(A,Q) )
     => ( concyclic(Z,A,B,C) ) ) ).
