%------------------------------------------------------------------------------
% File     : imo_sl_2020_g2 (original name: imo_sl_2020_g2, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2020, G2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AZ] = \angle[AZ,AP]$; $\angle[AB,AZ] = \angle[AZ1,AB]$;
%            $\angle[AB,AZ] = \angle[BC,BP]$; $\angle[AB,BZ] = \angle[AD,AP]$;
%            $\angle[AB,BZ] = \angle[BZ,BP]$; $\angle[AB,BZ] = \angle[BZ1,AB]$;
%            $\angle[AD,DQ] = \angle[DQ,DP]$; $\angle[AP,AZ1] = \angle[CP,BP]$;
%            $\angle[AP,DP] = \angle[BZ1,BP]$; $\angle[BC,CQ] = \angle[CQ,CP]$. Non-degeneracy: $A$, $B$, $P$
%            are not collinear, $A$, $B$, $Z$ are not collinear, $A$, $D$, $P$ are not collinear, \ldots (84
%            in all). Order and orientation: $ABC$ and $BCD$ have the same orientation; $BCD$ and $CDA$ have
%            the same orientation; \ldots (12 in all). Then $AQ = BQ$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2020_g2
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :  106 (  10 main;   84 non-degeneracy;   12 order/orientation)
%            Predicates used         : fullAngle = ..., not_collinear, not_equal, congruent, sameOrientation
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: p a b = triangle p a b; z = angle_bisector z p b a, angle_bisector z p a b; z1
%            = on_aline z1 b a a b z, on_aline z1 a b b a z; d = on_aline d p a p b z1, on_aline d a p a b z;
%            c = on_aline c p b p a z1, on_aline c b p b a z; q = angle_bisector q a d p, angle_bisector q p c
%            b ? cong a q b q
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 added sameOrientation(A,B,C,B,C,D), sameOrientation(B,C,D,C,D,A),
%            sameOrientation(C,D,A,D,A,B), sameOrientation(P,A,Z,P,A,B), sameOrientation(A,B,Z,P,A,B),
%            sameOrientation(B,P,Z,P,A,B), sameOrientation(C,D,P,A,B,C), sameOrientation(B,C,P,A,B,C),
%            sameOrientation(D,A,P,A,B,C), sameOrientation(A,B,P,A,B,C), sameOrientation(D,Q,A,D,P,Q),
%            sameOrientation(C,Q,B,C,P,Q): ABCD is convex with P inside, and the bisectors are internal;
%            without them the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2020_g2,conjecture,
    ! [A,B,Z,P,Z1,C,D,Q] :
      ( ( fullAngle(A,B,A,Z) = fullAngle(A,Z,A,P)
        & fullAngle(A,B,A,Z) = fullAngle(A,Z1,A,B)
        & fullAngle(A,B,A,Z) = fullAngle(B,C,B,P)
        & fullAngle(A,B,B,Z) = fullAngle(A,D,A,P)
        & fullAngle(A,B,B,Z) = fullAngle(B,Z,B,P)
        & fullAngle(A,B,B,Z) = fullAngle(B,Z1,A,B)
        & fullAngle(A,D,D,Q) = fullAngle(D,Q,D,P)
        & fullAngle(A,P,A,Z1) = fullAngle(C,P,B,P)
        & fullAngle(A,P,D,P) = fullAngle(B,Z1,B,P)
        & fullAngle(B,C,C,Q) = fullAngle(C,Q,C,P)
        & not_collinear(A,B,P)
        & not_collinear(A,B,Z)
        & not_collinear(A,D,P)
        & not_collinear(A,P,Z1)
        & not_collinear(B,C,P)
        & not_collinear(B,P,Z1)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,Q)
        & not_collinear(A,B,Z1)
        & not_collinear(A,C,D)
        & not_collinear(A,C,P)
        & not_collinear(A,C,Q)
        & not_collinear(A,C,Z)
        & not_collinear(A,C,Z1)
        & not_collinear(A,D,Q)
        & not_collinear(A,D,Z)
        & not_collinear(A,D,Z1)
        & not_collinear(A,P,Q)
        & not_collinear(A,P,Z)
        & not_collinear(A,Q,Z)
        & not_collinear(A,Q,Z1)
        & not_collinear(A,Z,Z1)
        & not_collinear(B,C,D)
        & not_collinear(B,C,Q)
        & not_collinear(B,C,Z)
        & not_collinear(B,C,Z1)
        & not_collinear(B,D,P)
        & not_collinear(B,D,Q)
        & not_collinear(B,D,Z)
        & not_collinear(B,D,Z1)
        & not_collinear(B,P,Q)
        & not_collinear(B,P,Z)
        & not_collinear(B,Q,Z)
        & not_collinear(B,Q,Z1)
        & not_collinear(B,Z,Z1)
        & not_collinear(C,D,P)
        & not_collinear(C,D,Q)
        & not_collinear(C,D,Z)
        & not_collinear(C,D,Z1)
        & not_collinear(C,P,Q)
        & not_collinear(C,P,Z)
        & not_collinear(C,P,Z1)
        & not_collinear(C,Q,Z)
        & not_collinear(C,Q,Z1)
        & not_collinear(C,Z,Z1)
        & not_collinear(D,P,Q)
        & not_collinear(D,P,Z)
        & not_collinear(D,P,Z1)
        & not_collinear(D,Q,Z)
        & not_collinear(D,Q,Z1)
        & not_collinear(D,Z,Z1)
        & not_collinear(P,Q,Z)
        & not_collinear(P,Q,Z1)
        & not_collinear(P,Z,Z1)
        & not_collinear(Q,Z,Z1)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(A,Z)
        & not_equal(A,Z1)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,P)
        & not_equal(B,Q)
        & not_equal(B,Z)
        & not_equal(B,Z1)
        & not_equal(C,D)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(C,Z)
        & not_equal(C,Z1)
        & not_equal(D,P)
        & not_equal(D,Q)
        & not_equal(D,Z)
        & not_equal(D,Z1)
        & not_equal(P,Q)
        & not_equal(P,Z)
        & not_equal(P,Z1)
        & not_equal(Q,Z)
        & not_equal(Q,Z1)
        & not_equal(Z,Z1)
        & sameOrientation(A,B,C,B,C,D)
        & sameOrientation(B,C,D,C,D,A)
        & sameOrientation(C,D,A,D,A,B)
        & sameOrientation(P,A,Z,P,A,B)
        & sameOrientation(A,B,Z,P,A,B)
        & sameOrientation(B,P,Z,P,A,B)
        & sameOrientation(C,D,P,A,B,C)
        & sameOrientation(B,C,P,A,B,C)
        & sameOrientation(D,A,P,A,B,C)
        & sameOrientation(A,B,P,A,B,C)
        & sameOrientation(D,Q,A,D,P,Q)
        & sameOrientation(C,Q,B,C,P,Q) )
     => ( congruent(A,Q,B,Q) ) ) ).
