%------------------------------------------------------------------------------
% File     : imo_sl_2022_g5a (original name: imo_sl_2022_g5a, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2022, G5a
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O1$ is the circumcenter of $P1Q1R1$; $O2$ is the circumcenter of $P2Q2R2$; $Z1$,
%            $A$, $B$ are collinear; $Z2$, $A$, $B$ are collinear; $Y1$, $A$, $C$ are collinear; $Y2$, $A$,
%            $C$ are collinear; $X1$, $B$, $C$ are collinear; $X2$, $B$, $C$ are collinear; $P2$, $H$, $P1$
%            are collinear; $Q2$, $H$, $Q1$ are collinear; $Z1$, $X1$, $Y1$ are collinear;
%            $X1Y1 \parallel X2Y2$; $X1Y1 \parallel X2Z2$; $AB \perp P1Z1$; $AB \perp P2Z2$; $AB \perp Q1Z1$;
%            $AB \perp Q2Z2$; $AC \perp P1Y1$; $AC \perp P2Y2$; $AC \perp R1Y1$; $AC \perp R2Y2$;
%            $BC \perp Q1X1$; $BC \perp Q2X2$; $BC \perp R1X1$; $BC \perp R2X2$. Non-degeneracy: $P1$, $Q1$,
%            $R1$ are not collinear, $P2$, $Q2$, $R2$ are not collinear, $A$, $P1$, $Y1$ are not collinear,
%            \ldots (70 in all). Then $O2$, $H$, $O1$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2022_g5a
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, SInE -e2), 40 s, one core: 21.9 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 50.7 s / 63.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   18
%            Number of premises      :   95 (  25 main;   70 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, parallel, perpendicular, not_collinear,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid dataset imo_sl.txt: Collection of 172 problems from old IMO exams or IMO shortlists
%            gathered by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of
%            problems for the new system. The ones that could not be solved by DDAR alone were filtered and
%            added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; x1 = on_line x1 b c; y1 = on_line y1 c a; z1 =
%            intersection_ll z1 a b x1 y1; p1 = intersection_tt p1 y1 c a z1 a b; q1 = intersection_tt q1 x1 b
%            c z1 a b; r1 = intersection_tt r1 x1 b c y1 c a; o1 = circle o1 p1 q1 r1; x2 = on_line x2 b c; y2
%            = intersection_lp y2 c a x2 x1 y1; z2 = intersection_lp z2 a b x2 x1 y1; p2 = intersection_tt p2
%            y2 c a z2 a b; q2 = intersection_tt q2 x2 b c z2 a b; r2 = intersection_tt r2 x2 b c y2 c a; o2 =
%            circle o2 p2 q2 r2; h = intersection_ll h p1 p2 q1 q2 ? coll h o1 o2
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 971 -> 95.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2022_g5a,conjecture,
    ! [O1,P1,Q1,R1,O2,P2,Q2,R2,Z1,A,B,Z2,Y1,C,Y2,X1,X2,H] :
      ( ( circumcenter(O1,P1,Q1,R1)
        & circumcenter(O2,P2,Q2,R2)
        & collinear(Z1,A,B)
        & collinear(Z2,A,B)
        & collinear(Y1,A,C)
        & collinear(Y2,A,C)
        & collinear(X1,B,C)
        & collinear(X2,B,C)
        & collinear(P2,H,P1)
        & collinear(Q2,H,Q1)
        & collinear(Z1,X1,Y1)
        & parallel(X1,Y1,X2,Y2)
        & parallel(X1,Y1,X2,Z2)
        & perpendicular(A,B,P1,Z1)
        & perpendicular(A,B,P2,Z2)
        & perpendicular(A,B,Q1,Z1)
        & perpendicular(A,B,Q2,Z2)
        & perpendicular(A,C,P1,Y1)
        & perpendicular(A,C,P2,Y2)
        & perpendicular(A,C,R1,Y1)
        & perpendicular(A,C,R2,Y2)
        & perpendicular(B,C,Q1,X1)
        & perpendicular(B,C,Q2,X2)
        & perpendicular(B,C,R1,X1)
        & perpendicular(B,C,R2,X2)
        & not_collinear(P1,Q1,R1)
        & not_collinear(P2,Q2,R2)
        & not_collinear(A,P1,Y1)
        & not_collinear(A,P2,Y2)
        & not_collinear(A,P2,Z2)
        & not_collinear(B,Q1,X1)
        & not_collinear(B,Q2,X2)
        & not_collinear(B,Q2,Z2)
        & not_collinear(C,R1,X1)
        & not_collinear(C,R2,X2)
        & not_collinear(H,P1,R1)
        & not_collinear(H,P2,R2)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(H,P1)
        & not_equal(H,Q1)
        & not_equal(X1,Y1)
        & not_equal(X1,Z1)
        & not_equal(X2,Y2)
        & not_equal(X2,Z2)
        & not_equal(Y1,Z1)
        & not_equal(Y2,Z2)
        & not_equal(A,P1)
        & not_equal(A,Y1)
        & not_equal(A,Z1)
        & not_equal(A,P2)
        & not_equal(A,Y2)
        & not_equal(A,Z2)
        & not_equal(B,Q1)
        & not_equal(B,X1)
        & not_equal(B,Z1)
        & not_equal(B,Q2)
        & not_equal(B,X2)
        & not_equal(B,Z2)
        & not_equal(C,X1)
        & not_equal(C,Y1)
        & not_equal(C,X2)
        & not_equal(C,Y2)
        & not_equal(H,O1)
        & not_equal(H,O2)
        & not_equal(H,P2)
        & not_equal(H,Q2)
        & not_equal(O1,P1)
        & not_equal(O1,Q1)
        & not_equal(O1,R1)
        & not_equal(P1,Q1)
        & not_equal(P1,R1)
        & not_equal(P1,Y1)
        & not_equal(P1,Z1)
        & not_equal(P1,P2)
        & not_equal(Q1,R1)
        & not_equal(Q1,X1)
        & not_equal(Q1,Z1)
        & not_equal(Q1,Q2)
        & not_equal(R1,X1)
        & not_equal(R1,Y1)
        & not_equal(Z1,Z2)
        & not_equal(O2,P2)
        & not_equal(O2,Q2)
        & not_equal(O2,R2)
        & not_equal(P2,Q2)
        & not_equal(P2,R2)
        & not_equal(P2,Y2)
        & not_equal(P2,Z2)
        & not_equal(Q2,R2)
        & not_equal(Q2,X2)
        & not_equal(Q2,Z2)
        & not_equal(R2,X2)
        & not_equal(R2,Y2) )
     => ( collinear(O2,H,O1) ) ) ).
