%------------------------------------------------------------------------------
% File     : imo_2004_p5_1_faithful.p (original name: IMO 2004, Problem 5 (only if)) : TPTP-ADGlib (2026-11-28).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2004, Problem 5 (only if), official statement
% Version  : ADGlib_IMO.ax only (the dedicated lemma set of the faithful IMO formulations, 2026-12-03).
% English  : In a convex quadrilateral ABCD, the diagonal BD bisects neither the angle ABC nor the angle CDA.
%            The point P lies inside ABCD and satisfies $\angle PBC = \angle DBA$ and $\angle PDC = \angle
%            BDA$. Prove that ABCD is a cyclic quadrilateral if and only if AP = CP.
%
% Refs     : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [IMO] IMO 2004, Problem 5 (only if), official statement
%
% Status   : Unknown
% Syntax   : Number of points        :    5
%            Predicates used         : sameOrientation, fullAngle, not_collinear, concyclic, congruent
%
% Comments : Formalized by hand from the official statement, 2026-11-28; only the official
%            hypotheses, no diagram-derived facts.
%          : Note: Convex ABCD: ABC, BCD, CDA, DAB have the same orientation; P inside: ABP, BCP, CDP, DAP
%            have the orientation of ABC.
%          : Note: The angle conditions as full angles: BP and BD are isogonal in the angle ABC, and DP and
%            DB in the angle CDA.
%          : Note: 'BD bisects neither angle': with the angle conditions, BD bisects the angle ABC (or CDA)
%            exactly when P lies on BD, hence not_collinear(B,D,P).
%          : Note: This file: cyclic implies AP = CP.
%          : Note: The not_equal premises B != P, B != C, B != A, B != D, D != C, D != P, D != A (lines of the
%            encoding, added 2026-12-19) are derived: Larus/geo proves each from the official premises.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').


fof(imo_2004_p5_1_faithful,conjecture,
    ! [A,B,C,D,P] :
      ( ( sameOrientation(A,B,C,B,C,D)
        & sameOrientation(A,B,C,C,D,A)
        & sameOrientation(A,B,C,D,A,B)
        & sameOrientation(A,B,C,A,B,P)
        & sameOrientation(A,B,C,B,C,P)
        & sameOrientation(A,B,C,C,D,P)
        & sameOrientation(A,B,C,D,A,P)
        & fullAngle(B,P,B,C) = fullAngle(B,A,B,D)
        & fullAngle(D,C,D,P) = fullAngle(D,B,D,A)
        & not_collinear(B,D,P)
        & concyclic(D,A,B,C)
        & not_equal(B,P)
        & not_equal(B,C)
        & not_equal(B,A)
        & not_equal(B,D)
        & not_equal(D,C)
        & not_equal(D,P)
        & not_equal(D,A) )
     => ( congruent(A,P,C,P) ) ) ).
