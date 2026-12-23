%------------------------------------------------------------------------------
% File     : imo_shortlist_2006_g2 (original name: imo_shortlist_2006_g2, new_problems.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2006, G2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $K$, $A$, $B$ are collinear; $L$, $C$, $D$ are collinear; $P$, $K$, $L$ are
%            collinear; $Q$, $K$, $L$ are collinear; $\angle[AB,BC] = \angle[DQ,CQ]$;
%            $\angle[AP,BP] = \angle[CD,BC]$; $\frac{AK}{BK} = \frac{DL}{CL}$; $AB \parallel CD$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $B$, $C$, $D$ are not collinear, $A$, $B$, $D$
%            are not collinear, \ldots (78 in all). Order and orientation: $ABP$ and $ABC$ have the same
%            orientation; $ABQ$ and $ABC$ have the same orientation; \ldots (7 in all). Then $Q$, $B$, $C$,
%            $P$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/new_problems.txt, entry imo_shortlist_2006_g2
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   93 (   8 main;   78 non-degeneracy;    7 order/orientation)
%            Predicates used         : collinear, fullAngle = ..., ratio = ..., parallel, not_collinear,
%                                      not_equal, concyclic, sameOrientation, between
%
% Comments : Source: Newclid.
%          : Newclid dataset new_problems.txt: Collection of problems that could not be tested on the original
%            AG1, but that could be addressed by the original development of Newclid.
%          : Newclid statement: a b c d = trapezoid a b c d; k = on_line k a b; l = on_line l c d, eqratio6 l
%            d c a k b k; p = eqangle3 p a b c d b, on_line p k l; q = eqangle3 q c d b c a, on_line q k l ?
%            cyclic p q b c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 added sameOrientation(A,B,P,A,B,C), sameOrientation(A,B,Q,A,B,C),
%            sameOrientation(C,D,P,C,D,A), sameOrientation(C,D,Q,C,D,A), sameOrientation(B,C,A,B,C,D),
%            between(A,K,B), between(C,L,D): K and L are on the segments AB and CD, and P and Q are between
%            the two parallel lines; without them the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_shortlist_2006_g2,conjecture,
    ! [K,A,B,L,C,D,P,Q] :
      ( ( collinear(K,A,B)
        & collinear(L,C,D)
        & collinear(P,K,L)
        & collinear(Q,K,L)
        & fullAngle(A,B,B,C) = fullAngle(D,Q,C,Q)
        & fullAngle(A,P,B,P) = fullAngle(C,D,B,C)
        & ratio(length(A,K),length(B,K)) = ratio(length(D,L),length(C,L))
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
        & sameOrientation(A,B,P,A,B,C)
        & sameOrientation(A,B,Q,A,B,C)
        & sameOrientation(C,D,P,C,D,A)
        & sameOrientation(C,D,Q,C,D,A)
        & sameOrientation(B,C,A,B,C,D)
        & between(A,K,B)
        & between(C,L,D) )
     => ( (concyclic(Q,B,C,P)) ) ) ).
