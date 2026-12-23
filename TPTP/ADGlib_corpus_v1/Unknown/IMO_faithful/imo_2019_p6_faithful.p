%------------------------------------------------------------------------------
% File     : imo_2019_p6_faithful.p (original name: IMO 2019, Problem 6) : TPTP-ADGlib (2026-11-29).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2019, Problem 6, official statement
% Version  : ADGlib_IMO.ax only (the dedicated lemma set of the faithful IMO formulations, 2026-12-03).
% English  : Let I be the incentre of acute triangle ABC with AB $\neq$ AC. The incircle $\omega$ of ABC is
%            tangent to sides BC, CA, and AB at D, E, and F, respectively. The line through D perpendicular
%            to EF meets $\omega$ again at R. Line AR meets $\omega$ again at P. The circumcircles of
%            triangles PCE and PBF meet again at Q. Prove that lines DI and PQ meet on the line through A
%            perpendicular to AI.
%
% Refs     : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [IMO] IMO 2019, Problem 6, official statement
%
% Status   : Unknown
% Syntax   : Number of points        :   11
%            Predicates used         : not_collinear, sameOrientation, foot, congruent, perpendicular, not_equal, collinear, concyclic,
%                                      not_perpendicular
%
% Comments : Formalized by hand from the official statement, 2026-11-29; only the official
%            hypotheses, no diagram-derived facts.
%          : Note: 'Acute' is not stated (no predicate). 'AB $\neq$ AC' is stated as
%            not_perpendicular(A,I,B,C): the bisector AI is not an altitude (2026-12-21; before: not stated,
%            and the conjecture was false for AB = AC, where the lines DI and PQ coincide and Z is arbitrary).
%          : Note: The incentre: I inside ABC and equidistant from the three sides (feet D, E, F).
%          : Note: Z is the intersection of DI and PQ.
%          : Note: The not_equal premises B != C, C != A, A != B, E != F, A != I (lines of the encoding, added
%            2026-12-19) are derived: Larus/geo proves each from the official premises.
%          : Note: The goal perpendicular(A,Z,A,I) contains A != Z, which follows from AB $\neq$ AC: if Z = A, then
%            A is on DI, so AI is perpendicular to BC and AB = AC.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').


fof(imo_2019_p6_faithful,conjecture,
    ! [A,B,C,I,D,E,F,R,P,Q,Z] :
      ( ( not_collinear(A,B,C)
        & sameOrientation(A,B,I,A,B,C)
        & sameOrientation(B,C,I,A,B,C)
        & sameOrientation(C,A,I,A,B,C)
        & not_perpendicular(A,I,B,C)
        & foot(D,I,B,C)
        & foot(E,I,C,A)
        & foot(F,I,A,B)
        & congruent(I,D,I,E)
        & congruent(I,D,I,F)
        & perpendicular(D,R,E,F)
        & congruent(I,R,I,D)
        & not_equal(R,D)
        & collinear(P,A,R)
        & congruent(I,P,I,D)
        & not_equal(P,R)
        & concyclic(Q,P,C,E)
        & concyclic(Q,P,B,F)
        & not_equal(Q,P)
        & collinear(Z,D,I)
        & collinear(Z,P,Q)
        & not_equal(B,C)
        & not_equal(C,A)
        & not_equal(A,B)
        & not_equal(E,F)
        & not_equal(A,I) )
     => ( perpendicular(A,Z,A,I) ) ) ).
