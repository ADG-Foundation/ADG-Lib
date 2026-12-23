%------------------------------------------------------------------------------
% File     : 1975_p3_aux_2 (original name: 1975_p3, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 1975, Problem 3, with auxiliary constructions (part 2 of 2)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AR] = 15^\circ$; $\angle[AB,BR] = 165^\circ$; $\angle[AC,AQ] = 135^\circ$;
%            $\angle[AC,CQ] = 30^\circ$; $\angle[BC,BP] = 45^\circ$; $\angle[BC,CP] = 150^\circ$; $BR = BT$;
%            $RT = BR$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $P$ are not collinear, $A$,
%            $B$, $Q$ are not collinear, \ldots (56 in all). Order and orientation: $AQR$ and $PRT$ have the
%            same orientation; \ldots (4 in all). Then $PR \perp QR$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 1975_p3
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   68 (   8 main;   56 non-degeneracy;    4 order/orientation)
%            Predicates used         : fullAngle = ..., congruent, sameOrientation, not_collinear, not_equal,
%                                      perpendicular
%
% Comments : Source: Newclid.
%          : Newclid dataset imo.txt: Collection of IMO problems gathered for the different benchmarks,
%            notably containing the original imo_ag_30 benchmark from AlphaGeometry. For the problems in the
%            imo_ag_30 with aux constructions. They were either taken from the original paper (including
%            2019_2 suggested by humans), from Newclid's paper (2008_p1b, which contains 2008_p1a,
%            reformulated and suggested by humans), and different points for 2020_p1 suggested by Harmonic's
%            LLM (for a different formulation of the problem: imo_sl_2020_g2) as we could not reproduce the
%            proof in AG's paper.
%          : Newclid statement: a b c = triangle a b c; p = s_angle c b p 45o, s_angle b c p 150o; q = s_angle
%            a c q 30o, s_angle c a q 135o; r = s_angle b a r 15o, s_angle a b r 165o | t = eq_triangle t b r
%            ? perp q r r p; cong q r r p
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Part: 2 of 2: the goal of 1975_p3_aux (a conjunction of 2 atoms) split into single atoms
%          : Fixed: 2026-12-21 included d15_plus_d15, d15_plus_d30, inv_d45 from
%            ADGlib_unused_euclidean_2D.ax: they relate deg_15, deg_45 and deg_135 to deg_30; without them
%            the constants are independent, and the conjecture is not provable (it is false in a model of the
%            four included files).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').
include('Axioms/ADGlib_unused_euclidean_2D.ax',[d15_plus_d15,d15_plus_d30,inv_d45]).

fof(c_1975_p3_aux_2,conjecture,
    ! [A,B,R,C,Q,P,T] :
      ( ( fullAngle(A,B,A,R) = deg_15
        & fullAngle(A,B,B,R) = deg_165
        & fullAngle(A,C,A,Q) = deg_135
        & fullAngle(A,C,C,Q) = deg_30
        & fullAngle(B,C,B,P) = deg_45
        & fullAngle(B,C,C,P) = deg_150
        & congruent(B,R,B,T)
        & congruent(R,T,B,R)
        & sameOrientation(A,Q,R,P,R,T)
        & sameOrientation(A,B,C,B,P,T)
        & sameOrientation(A,B,T,B,P,C)
        & sameOrientation(A,C,Q,B,P,C)
        & not_collinear(A,B,C)
        & not_collinear(A,B,P)
        & not_collinear(A,B,Q)
        & not_collinear(A,B,R)
        & not_collinear(A,B,T)
        & not_collinear(A,C,P)
        & not_collinear(A,C,Q)
        & not_collinear(A,C,R)
        & not_collinear(A,C,T)
        & not_collinear(A,P,Q)
        & not_collinear(A,P,R)
        & not_collinear(A,P,T)
        & not_collinear(A,Q,R)
        & not_collinear(A,Q,T)
        & not_collinear(A,R,T)
        & not_collinear(B,C,P)
        & not_collinear(B,C,Q)
        & not_collinear(B,C,R)
        & not_collinear(B,C,T)
        & not_collinear(B,P,Q)
        & not_collinear(B,P,R)
        & not_collinear(B,P,T)
        & not_collinear(B,Q,R)
        & not_collinear(B,Q,T)
        & not_collinear(B,R,T)
        & not_collinear(C,P,Q)
        & not_collinear(C,P,R)
        & not_collinear(C,P,T)
        & not_collinear(C,Q,R)
        & not_collinear(C,Q,T)
        & not_collinear(C,R,T)
        & not_collinear(P,Q,R)
        & not_collinear(P,Q,T)
        & not_collinear(P,R,T)
        & not_collinear(Q,R,T)
        & (not_equal(A,B))
        & (not_equal(A,C))
        & (not_equal(B,C))
        & (not_equal(B,R))
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(A,R)
        & not_equal(A,T)
        & not_equal(B,P)
        & not_equal(B,Q)
        & not_equal(B,T)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(C,R)
        & not_equal(C,T)
        & not_equal(P,Q)
        & not_equal(P,R)
        & not_equal(P,T)
        & not_equal(Q,R)
        & not_equal(Q,T)
        & not_equal(R,T) )
     => ( perpendicular(P,R,Q,R) ) ) ).
