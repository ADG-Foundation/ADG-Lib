%------------------------------------------------------------------------------
% File     : imo_sl_2003_g1a (original name: imo_sl_2003_g1a, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2003, G1a
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$, $A$, $C$ are collinear; $\angle[AB,BE] = \angle[BE,BC]$; $Q$ is the midpoint of
%            $PR$; $AQ \perp DQ$; $AR \perp DR$; $BP \perp DP$; $BR \perp DR$; $CP \perp DP$; $CQ \perp DQ$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear, $A$, $B$, $E$
%            are not collinear, \ldots (77 in all). Order and orientation: $ABD$ and $DQP$ have the same
%            orientation; \ldots (2 in all). Then $\angle[AD,DE] = \angle[DE,CD]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2003_g1a
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   88 (   9 main;   77 non-degeneracy;    2 order/orientation)
%            Predicates used         : collinear, fullAngle = ..., midpoint, perpendicular, sameOrientation,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid dataset imo_sl.txt: Collection of 172 problems from old IMO exams or IMO shortlists
%            gathered by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of
%            problems for the new system. The ones that could not be solved by DDAR alone were filtered and
%            added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: p r = segment p r; q = midpoint q p r; d = free d; a = on_tline a q d q,
%            on_tline a r d r; b = on_tline b p d p, on_tline b r d r; c = on_tline c p d p, on_tline c q d q;
%            e = angle_bisector e a b c, on_line e a c ? eqangle a d d e e d d c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2003_g1a,conjecture,
    ! [E,A,C,B,Q,P,R,D] :
      ( ( collinear(E,A,C)
        & fullAngle(A,B,B,E) = fullAngle(B,E,B,C)
        & midpoint(Q,P,R)
        & perpendicular(A,Q,D,Q)
        & perpendicular(A,R,D,R)
        & perpendicular(B,P,D,P)
        & perpendicular(B,R,D,R)
        & perpendicular(C,P,D,P)
        & perpendicular(C,Q,D,Q)
        & sameOrientation(A,B,D,D,Q,P)
        & sameOrientation(B,C,D,D,R,Q)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,P)
        & not_collinear(A,B,Q)
        & not_collinear(A,C,D)
        & not_collinear(A,C,P)
        & not_collinear(A,C,R)
        & not_collinear(A,D,E)
        & not_collinear(A,D,P)
        & not_collinear(A,D,Q)
        & not_collinear(A,D,R)
        & not_collinear(A,E,P)
        & not_collinear(A,E,R)
        & not_collinear(A,P,Q)
        & not_collinear(A,P,R)
        & not_collinear(A,Q,R)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,Q)
        & not_collinear(B,C,R)
        & not_collinear(B,D,E)
        & not_collinear(B,D,P)
        & not_collinear(B,D,Q)
        & not_collinear(B,D,R)
        & not_collinear(B,E,P)
        & not_collinear(B,E,Q)
        & not_collinear(B,E,R)
        & not_collinear(B,P,Q)
        & not_collinear(B,P,R)
        & not_collinear(B,Q,R)
        & not_collinear(C,D,E)
        & not_collinear(C,D,P)
        & not_collinear(C,D,Q)
        & not_collinear(C,D,R)
        & not_collinear(C,E,P)
        & not_collinear(C,E,R)
        & not_collinear(C,P,Q)
        & not_collinear(C,P,R)
        & not_collinear(C,Q,R)
        & not_collinear(D,E,P)
        & not_collinear(D,E,Q)
        & not_collinear(D,E,R)
        & not_collinear(D,P,Q)
        & not_collinear(D,P,R)
        & not_collinear(D,Q,R)
        & not_collinear(E,P,Q)
        & not_collinear(E,P,R)
        & not_collinear(E,Q,R)
        & not_equal(A,C)
        & (not_equal(D,P))
        & (not_equal(D,Q))
        & (not_equal(D,R))
        & (not_equal(P,R))
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(A,R)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,P)
        & not_equal(B,Q)
        & not_equal(B,R)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(C,R)
        & not_equal(D,E)
        & not_equal(E,P)
        & not_equal(E,Q)
        & not_equal(E,R)
        & not_equal(P,Q)
        & not_equal(Q,R) )
     => ( fullAngle(A,D,D,E) = fullAngle(D,E,C,D) ) ) ).
