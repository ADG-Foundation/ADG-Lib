%------------------------------------------------------------------------------
% File     : imo_2016_p1_faithful.p (original name: IMO 2016, Problem 1) : TPTP-ADGlib (2026-11-29).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2016, Problem 1, official statement
% Version  : ADGlib_IMO.ax only (the dedicated lemma set of the faithful IMO formulations, 2026-12-03).
% English  : Triangle BCF has a right angle at B. Let A be the point on line CF such that FA = FB and F lies
%            between A and C. Point D is chosen such that DA = DC and AC is the bisector of $\angle DAB$.
%            Point E is chosen such that EA = ED and AD is the bisector of $\angle EAC$. Let M be the
%            midpoint of CF. Let X be the point such that AMXE is a parallelogram (where AM $\parallel$ EX
%            and AE $\parallel$ MX). Prove that lines BD, FX, and ME are concurrent.
%
% Refs     : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [IMO] IMO 2016, Problem 1, official statement
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Predicates used         : not_collinear, perpendicular, congruent, between, fullAngle, sameOrientation, midpoint, parallel, collinear
%
% Comments : Formalized by hand from the official statement, 2026-11-29; only the official
%            hypotheses, no diagram-derived facts.
%          : Note: Bisectors: equal full angles and equal orientations (internal bisector).
%          : Note: Z is the intersection of BD and FX.
%          : Note: The not_equal premises B != C, B != F, A != D, A != C, A != B, A != E, A != M (lines of the
%            encoding, added 2026-12-19) are derived: Larus/geo proves each from the official premises.
%          : Note: E != X and M != X are presupposed by 'parallelogram AMXE' (four distinct vertices).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').


fof(imo_2016_p1_faithful,conjecture,
    ! [B,C,F,A,D,E,M,X,Z] :
      ( ( not_collinear(B,C,F)
        & perpendicular(B,C,B,F)
        & congruent(F,A,F,B)
        & between(A,F,C)
        & congruent(D,A,D,C)
        & fullAngle(A,D,A,C) = fullAngle(A,C,A,B)
        & sameOrientation(A,D,C,A,C,B)
        & congruent(E,A,E,D)
        & fullAngle(A,E,A,D) = fullAngle(A,D,A,C)
        & sameOrientation(A,E,D,A,D,C)
        & midpoint(M,C,F)
        & parallel(A,M,E,X)
        & parallel(A,E,M,X)
        & not_collinear(A,M,E)
        & collinear(Z,B,D)
        & collinear(Z,F,X)
        & not_equal(B,C)
        & not_equal(B,F)
        & not_equal(A,D)
        & not_equal(A,C)
        & not_equal(A,B)
        & not_equal(A,E)
        & not_equal(A,M)
        & not_equal(E,X)
        & not_equal(M,X) )
     => ( collinear(Z,M,E) ) ) ).
