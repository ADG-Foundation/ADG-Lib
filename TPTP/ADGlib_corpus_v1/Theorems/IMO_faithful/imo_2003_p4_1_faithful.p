%------------------------------------------------------------------------------
% File     : imo_2003_p4_1_faithful.p (original name: IMO 2003, Problem 4 (only if)) : TPTP-ADGlib (2026-11-29).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2003, Problem 4 (only if), official statement
% Version  : ADGlib.ax and ADGlib_definitions.ax (the current library).
% English  : Let ABCD be a cyclic quadrilateral. Let P, Q and R be the feet of the perpendiculars from D to
%            the lines BC, CA and AB, respectively. Show that PQ = QR if and only if the bisectors of $\angle
%            ABC$ and $\angle ADC$ meet on AC.
%
% Refs     : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [IMO] IMO 2003, Problem 4 (only if), official statement
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo, default strategy), 100 s, one core: 1.0 s; complete proof 158 steps,
%            condensed 16; Rocq 9.3.0 accepts both Larus exports (2026-12-12).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 26.8 s / 12.4 s; tuned 24-strategy portfolio, 24 cores: 17.6 s.
% Syntax   : Number of points        :    8
%            Predicates used         : concyclic, sameOrientation, foot, fullAngle, between, congruent
%
% Comments : Formalized by hand from the official statement, 2026-11-29; only the official
%            hypotheses, no diagram-derived facts.
%          : Note: Cyclic quadrilateral ABCD: D on the circle ABC, and ABC, ACD have the same orientation (A,
%            B, C, D in this order).
%          : Note: X is the point where the bisector of the angle ABC meets AC (the internal one, X between A
%            and C); the bisectors meet on AC exactly when the bisector of the angle ADC passes through X.
%          : Note: This file: PQ = QR implies that the bisectors meet on AC.
%          : Note: 'cyclic quadrilateral ABCD' presupposes four different vertices: B != D (A != D and C != D
%            follow from the orientation premise).
%          : Moved: 2026-12-07 from Unknown/IMO_faithful to Theorems/IMO_faithful: all parts of the problem are
%            proved with ADGlib_IMO.ax, the lemma set of the IMO formulations at that time (now merged into
%            ADGlib.ax).
%          : Note: The not_equal premises B != C, C != A, A != B, B != X, D != A, D != X, D != C (lines of the
%            encoding, added 2026-12-19) are derived: Larus/geo proves each from the official premises.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').


fof(imo_2003_p4_1_faithful,conjecture,
    ! [A,B,C,D,P,Q,R,X] :
      ( ( concyclic(D,A,B,C)
        & sameOrientation(A,B,C,A,C,D)
        & not_equal(B,D)
        & foot(P,D,B,C)
        & foot(Q,D,C,A)
        & foot(R,D,A,B)
        & fullAngle(B,A,B,X) = fullAngle(B,X,B,C)
        & between(A,X,C)
        & congruent(P,Q,Q,R)
        & not_equal(B,C)
        & not_equal(C,A)
        & not_equal(A,B)
        & not_equal(B,X)
        & not_equal(D,A)
        & not_equal(D,X)
        & not_equal(D,C) )
     => ( fullAngle(D,A,D,X) = fullAngle(D,X,D,C) ) ) ).
