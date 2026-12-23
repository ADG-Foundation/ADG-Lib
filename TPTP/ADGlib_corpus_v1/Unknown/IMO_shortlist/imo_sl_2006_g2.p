%------------------------------------------------------------------------------
% File     : imo_sl_2006_g2 (original name: imo_sl_2006_g2, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2006, G2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $K$, $A$, $B$ are collinear; $L$, $C$, $D$ are collinear; $P$, $K$, $L$ are
%            collinear; $Q$, $K$, $L$ are collinear; $\angle[AB,BC] = \angle[DQ,CQ]$;
%            $\angle[AP,BP] = \angle[CD,BC]$; $\frac{AK}{BK} = \frac{DL}{CL}$; $AB \parallel CD$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $B$, $C$, $D$ are not collinear, $A$, $B$, $D$
%            are not collinear, \ldots (78 in all). Order and orientation: the angle $AKB$ is obtuse; \ldots
%            (3 in all). Then $Q$, $B$, $C$, $P$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2006_g2
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   89 (   8 main;   78 non-degeneracy;    3 order/orientation)
%            Predicates used         : collinear, fullAngle = ..., ratio = ..., obtuse, parallel,
%                                      not_collinear, not_equal, concyclic, sameOrientation, between
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c d = trapezoid a b c d; k = between_bound k a b; l = eqratio6 l d c k a k
%            b, on_line l d c; p = on_line p k l, eqangle3 p a b c d b; q = on_line q k l, eqangle3 q c d b c
%            a ? cyclic p q b c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 added sameOrientation(K,A,P,C,Q,D), between(C,L,D): chooses the configuration
%            of the figure for which the conjecture holds; found by a numerical search, not read off the
%            source; without them the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2006_g2,conjecture,
    ! [K,A,B,L,C,D,P,Q] :
      ( ( collinear(K,A,B)
        & collinear(L,C,D)
        & collinear(P,K,L)
        & collinear(Q,K,L)
        & fullAngle(A,B,B,C) = fullAngle(D,Q,C,Q)
        & fullAngle(A,P,B,P) = fullAngle(C,D,B,C)
        & ratio(length(A,K),length(B,K)) = ratio(length(D,L),length(C,L))
        & obtuse(A,K,B)
        & parallel(A,B,C,D)
        & not_collinear(A,B,C)
        & not_collinear(B,C,D)
        & not_collinear(A,B,D)
        & not_collinear(A,B,L)
        & not_collinear(A,B,P)
        & not_collinear(A,B,Q)
        & not_collinear(A,C,D)
        & not_collinear(A,C,K)
        & not_collinear(A,C,L)
        & not_collinear(A,C,P)
        & not_collinear(A,C,Q)
        & not_collinear(A,D,K)
        & not_collinear(A,D,L)
        & not_collinear(A,D,P)
        & not_collinear(A,D,Q)
        & not_collinear(A,K,L)
        & not_collinear(A,K,P)
        & not_collinear(A,K,Q)
        & not_collinear(A,L,P)
        & not_collinear(A,L,Q)
        & not_collinear(A,P,Q)
        & not_collinear(B,C,K)
        & not_collinear(B,C,L)
        & not_collinear(B,C,P)
        & not_collinear(B,C,Q)
        & not_collinear(B,D,K)
        & not_collinear(B,D,L)
        & not_collinear(B,D,P)
        & not_collinear(B,D,Q)
        & not_collinear(B,K,L)
        & not_collinear(B,K,P)
        & not_collinear(B,K,Q)
        & not_collinear(B,L,P)
        & not_collinear(B,L,Q)
        & not_collinear(B,P,Q)
        & not_collinear(C,D,K)
        & not_collinear(C,D,P)
        & not_collinear(C,D,Q)
        & not_collinear(C,K,L)
        & not_collinear(C,K,P)
        & not_collinear(C,K,Q)
        & not_collinear(C,L,P)
        & not_collinear(C,L,Q)
        & not_collinear(C,P,Q)
        & not_collinear(D,K,L)
        & not_collinear(D,K,P)
        & not_collinear(D,K,Q)
        & not_collinear(D,L,P)
        & not_collinear(D,L,Q)
        & not_collinear(D,P,Q)
        & not_equal(A,B)
        & not_equal(C,D)
        & not_equal(K,L)
        & (not_equal(A,C))
        & (not_equal(A,K))
        & (not_equal(B,C))
        & (not_equal(B,D))
        & (not_equal(B,K))
        & not_equal(A,D)
        & not_equal(A,L)
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(B,L)
        & not_equal(B,P)
        & not_equal(B,Q)
        & not_equal(C,K)
        & not_equal(C,L)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(D,K)
        & not_equal(D,L)
        & not_equal(D,P)
        & not_equal(D,Q)
        & not_equal(K,P)
        & not_equal(K,Q)
        & not_equal(L,P)
        & not_equal(L,Q)
        & not_equal(P,Q)
        & sameOrientation(K,A,P,C,Q,D)
        & between(C,L,D) )
     => ( (concyclic(Q,B,C,P)) ) ) ).
