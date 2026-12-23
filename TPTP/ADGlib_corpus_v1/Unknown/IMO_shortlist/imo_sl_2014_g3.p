%------------------------------------------------------------------------------
% File     : imo_sl_2014_g3 (original name: imo_sl_2014_g3, larger_imo_eval.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2014, G3
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $R$, $P$, $Q$ are collinear; $BR = MR$; $BW = QW$;
%            $MO = AO$; $PW = BW$; $\angle[AB,BM] = \angle[BM,BC]$; $\angle[AO,OP] = \angle[OP,BO]$;
%            $\angle[BO,OQ] = \angle[OQ,CO]$; $W$ is the midpoint of $BM$. Non-degeneracy: $OW$ is not
%            perpendicular to $PQ$, $A$, $B$, $C$ are not collinear, $A$, $B$, $O$ are not collinear, \ldots
%            (118 in all). Order and orientation: $ABO$ and $ABO$ have the same orientation; \ldots (13 in
%            all). Then $AC \parallel BR$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/larger_imo_eval.txt, entry imo_sl_2014_g3
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  141 (  10 main;  118 non-degeneracy;   13 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, fullAngle = ..., midpoint,
%                                      sameOrientation, not_perpendicular, not_collinear, not_equal, parallel
%
% Comments : Source: Newclid.
%          : Newclid dataset larger_imo_eval.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; m = on_circle m o a,
%            angle_bisector m a b c; w = midpoint w b m; p = on_circle p w b, angle_bisector p a o b; q =
%            on_circle q w b, angle_bisector q b o c; r = on_line r p q, on_bline r b m ? para b r a c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 added sameOrientation(A,B,C,A,B,O), sameOrientation(B,C,A,B,C,O),
%            sameOrientation(C,A,B,C,A,O), sameOrientation(B,A,M,B,M,C), sameOrientation(O,A,P,O,P,B),
%            sameOrientation(O,B,Q,O,Q,C): the triangle is acute (O is inside), and M, P, Q are on the
%            internal bisectors; without them the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2014_g3,conjecture,
    ! [O,A,B,C,R,P,Q,M,W] :
      ( ( (circumcenter(O,A,B,C))
        & collinear(R,P,Q)
        & congruent(B,R,M,R)
        & congruent(B,W,Q,W)
        & congruent(M,O,A,O)
        & congruent(P,W,B,W)
        & fullAngle(A,B,B,M) = fullAngle(B,M,B,C)
        & fullAngle(A,O,O,P) = fullAngle(O,P,B,O)
        & fullAngle(B,O,O,Q) = fullAngle(O,Q,C,O)
        & midpoint(W,B,M)
        & sameOrientation(A,B,O,A,B,O)
        & sameOrientation(B,O,W,M,W,R)
        & sameOrientation(B,O,W,M,W,O)
        & sameOrientation(B,R,W,M,W,R)
        & sameOrientation(O,P,W,O,R,Q)
        & sameOrientation(B,O,R,M,R,O)
        & not_perpendicular(O,W,P,Q)
        & sameOrientation(O,Q,R,P,R,W)
        & not_collinear(A,B,C)
        & not_collinear(A,B,O)
        & not_collinear(B,C,O)
        & not_collinear(A,B,M)
        & not_collinear(A,B,P)
        & not_collinear(A,B,Q)
        & not_collinear(A,B,R)
        & not_collinear(A,B,W)
        & not_collinear(A,C,M)
        & not_collinear(A,C,O)
        & not_collinear(A,C,P)
        & not_collinear(A,C,Q)
        & not_collinear(A,C,R)
        & not_collinear(A,C,W)
        & not_collinear(A,M,O)
        & not_collinear(A,M,P)
        & not_collinear(A,M,Q)
        & not_collinear(A,M,R)
        & not_collinear(A,M,W)
        & not_collinear(A,O,P)
        & not_collinear(A,O,Q)
        & not_collinear(A,O,R)
        & not_collinear(A,O,W)
        & not_collinear(A,P,Q)
        & not_collinear(A,P,R)
        & not_collinear(A,P,W)
        & not_collinear(A,Q,R)
        & not_collinear(A,Q,W)
        & not_collinear(A,R,W)
        & not_collinear(B,C,M)
        & not_collinear(B,C,P)
        & not_collinear(B,C,Q)
        & not_collinear(B,C,R)
        & not_collinear(B,C,W)
        & not_collinear(B,M,O)
        & not_collinear(B,M,P)
        & not_collinear(B,M,Q)
        & not_collinear(B,M,R)
        & not_collinear(B,O,P)
        & not_collinear(B,O,Q)
        & not_collinear(B,O,R)
        & not_collinear(B,O,W)
        & not_collinear(B,P,Q)
        & not_collinear(B,P,R)
        & not_collinear(B,P,W)
        & not_collinear(B,Q,R)
        & not_collinear(B,Q,W)
        & not_collinear(B,R,W)
        & not_collinear(C,M,O)
        & not_collinear(C,M,P)
        & not_collinear(C,M,Q)
        & not_collinear(C,M,R)
        & not_collinear(C,M,W)
        & not_collinear(C,O,P)
        & not_collinear(C,O,Q)
        & not_collinear(C,O,R)
        & not_collinear(C,O,W)
        & not_collinear(C,P,Q)
        & not_collinear(C,P,R)
        & not_collinear(C,P,W)
        & not_collinear(C,Q,R)
        & not_collinear(C,Q,W)
        & not_collinear(C,R,W)
        & not_collinear(M,O,P)
        & not_collinear(M,O,Q)
        & not_collinear(M,O,R)
        & not_collinear(M,O,W)
        & not_collinear(M,P,Q)
        & not_collinear(M,P,R)
        & not_collinear(M,P,W)
        & not_collinear(M,Q,R)
        & not_collinear(M,Q,W)
        & not_collinear(M,R,W)
        & not_collinear(O,P,Q)
        & not_collinear(O,P,R)
        & not_collinear(O,P,W)
        & not_collinear(O,Q,R)
        & not_collinear(O,Q,W)
        & not_collinear(P,Q,W)
        & not_collinear(P,R,W)
        & not_collinear(Q,R,W)
        & not_equal(P,Q)
        & (not_equal(A,O))
        & (not_equal(B,M))
        & (not_equal(B,W))
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,M)
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(A,R)
        & not_equal(A,W)
        & not_equal(B,C)
        & not_equal(B,O)
        & not_equal(B,P)
        & not_equal(B,Q)
        & not_equal(B,R)
        & not_equal(C,M)
        & not_equal(C,O)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(C,R)
        & not_equal(C,W)
        & not_equal(M,O)
        & not_equal(M,P)
        & not_equal(M,Q)
        & not_equal(M,R)
        & not_equal(M,W)
        & not_equal(O,P)
        & not_equal(O,Q)
        & not_equal(O,R)
        & not_equal(O,W)
        & not_equal(P,R)
        & not_equal(P,W)
        & not_equal(Q,R)
        & not_equal(Q,W)
        & not_equal(R,W)
        & sameOrientation(A,B,C,A,B,O)
        & sameOrientation(B,C,A,B,C,O)
        & sameOrientation(C,A,B,C,A,O)
        & sameOrientation(B,A,M,B,M,C)
        & sameOrientation(O,A,P,O,P,B)
        & sameOrientation(O,B,Q,O,Q,C) )
     => ( parallel(A,C,B,R) ) ) ).
