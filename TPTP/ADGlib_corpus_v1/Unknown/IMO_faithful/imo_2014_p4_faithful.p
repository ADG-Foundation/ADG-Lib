%------------------------------------------------------------------------------
% File     : imo_2014_p4_faithful.p (original name: IMO 2014, Problem 4) : TPTP-ADGlib (2026-12-19).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2014, Problem 4, official statement
% Version  : ADGlib.ax and ADGlib_definitions.ax (the current library).
% English  : Points P and Q lie on side BC of acute-angled triangle ABC so that $\angle PAB = \angle BCA$ and
%            $\angle CAQ = \angle ABC$. Points M and N lie on lines AP and AQ, respectively, such that P is
%            the midpoint of AM, and Q is the midpoint of AN. Prove that lines BM and CN intersect on the
%            circumcircle of triangle ABC.
%
% Refs     : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [IMO] IMO 2014, Problem 4, official statement
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Predicates used         : not_collinear, between, fullAngle, midpoint, collinear, concyclic
%
% Comments : Formalized by hand from the official statement, 2026-12-19, from imo_2014_p4_weakened.p
%            (Theorems); only the official hypotheses, no diagram-derived facts.
%          : Note: 'Acute' is not stated (no predicate).
%          : Note: The angle conditions as full angles, with the orientation of the official configuration
%            (checked numerically).
%          : Note: Existential goal: some point Z lies on the lines BM and CN and on the circumcircle; this
%            states both that the lines meet and that they meet on the circle. The weakened version, with Z
%            given as a premise, is Theorems/imo_2014_p4_weakened.p.
%          : Note: The not_equal premises A != P, A != B, C != B, C != A, A != Q (lines of the encoding, added
%            2026-12-19) are derived: Larus/geo proves each from the official premises.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').


fof(imo_2014_p4_faithful,conjecture,
    ! [A,B,C,P,Q,M,N] :
      ( ( not_collinear(A,B,C)
        & between(B,P,C)
        & between(B,Q,C)
        & fullAngle(A,P,A,B) = fullAngle(C,B,C,A)
        & fullAngle(A,C,A,Q) = fullAngle(B,A,B,C)
        & midpoint(P,A,M)
        & midpoint(Q,A,N)
        & not_equal(A,P)
        & not_equal(A,B)
        & not_equal(C,B)
        & not_equal(C,A)
        & not_equal(A,Q) )
     => ? [Z] :
          ( collinear(Z,B,M)
          & collinear(Z,C,N)
          & concyclic(Z,A,B,C) ) ) ).
