%------------------------------------------------------------------------------
% File     : imo_2021_p3_faithful.p (original name: IMO 2021, Problem 3) : TPTP-ADGlib (2026-11-29).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2021, Problem 3, official statement
% Version  : ADGlib_IMO.ax only (the dedicated lemma set of the faithful IMO formulations, 2026-12-03).
% English  : Let D be an interior point of the acute triangle ABC with AB > AC so that $\angle DAB = \angle
%            CAD$. The point E on the segment AC satisfies $\angle ADE = \angle BCD$, the point F on the
%            segment AB satisfies $\angle FDA = \angle DBC$, and the point X on the line AC satisfies CX =
%            BX. Let O1 and O2 be the circumcentres of the triangles ADC and EXD, respectively. Prove that
%            the lines BC, EF, and O1O2 are concurrent.
%
% Refs     : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [IMO] IMO 2021, Problem 3, official statement
%
% Status   : Unknown
% Syntax   : Number of points        :   10
%            Predicates used         : not_collinear, sameOrientation, fullAngle, between, collinear, congruent, circumcenter,
%                                      not_equal
%
% Comments : Formalized by hand from the official statement, 2026-11-29; only the official
%            hypotheses, no diagram-derived facts.
%          : Note: 'Acute' is not stated (no predicate). 'AB > AC' is not stated (no predicate).
%          : Note: E != X follows from 'AB > AC' (not stated): A and C are then on the same side of the
%            perpendicular bisector of BC, so X is not on the segment AC. Added 2026-12-21: without it the
%            conjecture was false (for some triangles with AB < AC), as the circle EXD is not determined for E = X.
%          : Note: The angle conditions as full angles, with the orientation of the official configuration
%            (checked numerically).
%          : Note: Z is the intersection of BC and EF.
%          : Note: The not_equal premises A != B, A != D, A != C, D != E, C != B, C != D, D != F, B != D (lines of
%            the encoding, added 2026-12-19) are derived: Larus/geo proves each from the official premises.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').


fof(imo_2021_p3_faithful,conjecture,
    ! [A,B,C,D,E,F,X,O1,O2,Z] :
      ( ( not_collinear(A,B,C)
        & sameOrientation(A,B,D,A,B,C)
        & sameOrientation(B,C,D,A,B,C)
        & sameOrientation(C,A,D,A,B,C)
        & fullAngle(A,B,A,D) = fullAngle(A,D,A,C)
        & between(A,E,C)
        & fullAngle(D,A,D,E) = fullAngle(C,B,C,D)
        & between(A,F,B)
        & fullAngle(D,F,D,A) = fullAngle(B,D,B,C)
        & collinear(X,A,C)
        & congruent(C,X,B,X)
        & circumcenter(O1,A,D,C)
        & not_equal(E,X)
        & circumcenter(O2,E,X,D)
        & collinear(Z,B,C)
        & collinear(Z,E,F)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,C)
        & not_equal(D,E)
        & not_equal(C,B)
        & not_equal(C,D)
        & not_equal(D,F)
        & not_equal(B,D) )
     => ( collinear(Z,O1,O2) ) ) ).
