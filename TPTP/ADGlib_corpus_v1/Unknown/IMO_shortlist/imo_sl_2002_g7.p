%------------------------------------------------------------------------------
% File     : imo_sl_2002_g7 (original name: imo_sl_2002_g7, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2002, G7
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $BCN$; $D$, $B$, $C$ are collinear; $K$, $B$, $C$ are
%            collinear; $N$, $K$, $M$ are collinear; $IK = IN$; $\angle[AB,AI] = \angle[AI,AC]$;
%            $\angle[AB,BI] = \angle[BI,BC]$; $\angle[AC,CI] = \angle[CI,BC]$; $M$ is the midpoint of $AD$;
%            $AD \perp BC$; $BC \perp IK$; $IN \perp NX$. Non-degeneracy: $IK$ is not perpendicular to $KM$,
%            $A$, $B$, $C$ are not collinear, $B$, $C$, $N$ are not collinear, \ldots (159 in all). Then
%            $NO \perp NX$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2002_g7
%
% Status   : Unknown
% Syntax   : Number of points        :   10
%            Number of premises      :  171 (  12 main;  159 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, fullAngle = ..., midpoint,
%                                      not_perpendicular, perpendicular, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; i = incenter i a b c; k = on_tline k i b c, on_line k
%            b c; d = foot d a b c; m = midpoint m a d; n = intersection_lc n m i k; o = circle o b c n; x =
%            lc_tangent x n i ? perp o n n x
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2002_g7,conjecture,
    ! [O,B,C,N,D,K,M,I,A,X] :
      ( ( (circumcenter(O,B,C,N))
        & collinear(D,B,C)
        & collinear(K,B,C)
        & collinear(N,K,M)
        & congruent(I,K,I,N)
        & fullAngle(A,B,A,I) = fullAngle(A,I,A,C)
        & fullAngle(A,B,B,I) = fullAngle(B,I,B,C)
        & fullAngle(A,C,C,I) = fullAngle(C,I,B,C)
        & midpoint(M,A,D)
        & not_perpendicular(I,K,K,M)
        & perpendicular(A,D,B,C)
        & perpendicular(B,C,I,K)
        & perpendicular(I,N,N,X)
        & not_collinear(A,B,C)
        & not_collinear(B,C,N)
        & not_collinear(A,B,D)
        & not_collinear(A,B,I)
        & not_collinear(A,B,K)
        & not_collinear(A,B,M)
        & not_collinear(A,B,N)
        & not_collinear(A,B,O)
        & not_collinear(A,B,X)
        & not_collinear(A,C,D)
        & not_collinear(A,C,I)
        & not_collinear(A,C,K)
        & not_collinear(A,C,M)
        & not_collinear(A,C,N)
        & not_collinear(A,C,O)
        & not_collinear(A,C,X)
        & not_collinear(A,D,I)
        & not_collinear(A,D,K)
        & not_collinear(A,D,N)
        & not_collinear(A,D,O)
        & not_collinear(A,D,X)
        & not_collinear(A,I,K)
        & not_collinear(A,I,M)
        & not_collinear(A,I,N)
        & not_collinear(A,I,O)
        & not_collinear(A,I,X)
        & not_collinear(A,K,M)
        & not_collinear(A,K,N)
        & not_collinear(A,K,O)
        & not_collinear(A,K,X)
        & not_collinear(A,M,N)
        & not_collinear(A,M,O)
        & not_collinear(A,M,X)
        & not_collinear(A,N,O)
        & not_collinear(A,N,X)
        & not_collinear(A,O,X)
        & not_collinear(B,C,I)
        & not_collinear(B,C,M)
        & not_collinear(B,C,O)
        & not_collinear(B,C,X)
        & not_collinear(B,D,I)
        & not_collinear(B,D,M)
        & not_collinear(B,D,N)
        & not_collinear(B,D,O)
        & not_collinear(B,D,X)
        & not_collinear(B,I,K)
        & not_collinear(B,I,M)
        & not_collinear(B,I,N)
        & not_collinear(B,I,O)
        & not_collinear(B,I,X)
        & not_collinear(B,K,M)
        & not_collinear(B,K,N)
        & not_collinear(B,K,O)
        & not_collinear(B,K,X)
        & not_collinear(B,M,N)
        & not_collinear(B,M,O)
        & not_collinear(B,M,X)
        & not_collinear(B,N,O)
        & not_collinear(B,N,X)
        & not_collinear(B,O,X)
        & not_collinear(C,D,I)
        & not_collinear(C,D,M)
        & not_collinear(C,D,N)
        & not_collinear(C,D,O)
        & not_collinear(C,D,X)
        & not_collinear(C,I,K)
        & not_collinear(C,I,M)
        & not_collinear(C,I,N)
        & not_collinear(C,I,O)
        & not_collinear(C,I,X)
        & not_collinear(C,K,M)
        & not_collinear(C,K,N)
        & not_collinear(C,K,O)
        & not_collinear(C,K,X)
        & not_collinear(C,M,N)
        & not_collinear(C,M,O)
        & not_collinear(C,M,X)
        & not_collinear(C,N,O)
        & not_collinear(C,N,X)
        & not_collinear(C,O,X)
        & not_collinear(D,I,K)
        & not_collinear(D,I,M)
        & not_collinear(D,I,N)
        & not_collinear(D,I,O)
        & not_collinear(D,I,X)
        & not_collinear(D,K,M)
        & not_collinear(D,K,N)
        & not_collinear(D,K,O)
        & not_collinear(D,K,X)
        & not_collinear(D,M,N)
        & not_collinear(D,M,O)
        & not_collinear(D,M,X)
        & not_collinear(D,N,O)
        & not_collinear(D,N,X)
        & not_collinear(D,O,X)
        & not_collinear(I,K,M)
        & not_collinear(I,K,N)
        & not_collinear(I,K,O)
        & not_collinear(I,K,X)
        & not_collinear(I,M,N)
        & not_collinear(I,M,O)
        & not_collinear(I,M,X)
        & not_collinear(I,N,X)
        & not_collinear(I,O,X)
        & not_collinear(K,M,O)
        & not_collinear(K,M,X)
        & not_collinear(K,N,O)
        & not_collinear(K,N,X)
        & not_collinear(K,O,X)
        & not_collinear(M,N,O)
        & not_collinear(M,N,X)
        & not_collinear(M,O,X)
        & not_collinear(N,O,X)
        & not_equal(B,C)
        & not_equal(K,M)
        & (not_equal(A,D))
        & (not_equal(I,K))
        & (not_equal(I,N))
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,I)
        & not_equal(A,K)
        & not_equal(A,M)
        & not_equal(A,N)
        & not_equal(A,O)
        & not_equal(A,X)
        & not_equal(B,D)
        & not_equal(B,I)
        & not_equal(B,K)
        & not_equal(B,M)
        & not_equal(B,N)
        & not_equal(B,O)
        & not_equal(B,X)
        & not_equal(C,D)
        & not_equal(C,I)
        & not_equal(C,K)
        & not_equal(C,M)
        & not_equal(C,N)
        & not_equal(C,O)
        & not_equal(C,X)
        & not_equal(D,I)
        & not_equal(D,K)
        & not_equal(D,M)
        & not_equal(D,N)
        & not_equal(D,O)
        & not_equal(D,X)
        & not_equal(I,M)
        & not_equal(I,O)
        & not_equal(I,X)
        & not_equal(K,N)
        & not_equal(K,O)
        & not_equal(K,X)
        & not_equal(M,N)
        & not_equal(M,O)
        & not_equal(M,X)
        & not_equal(N,O)
        & not_equal(N,X)
        & not_equal(O,X) )
     => ( perpendicular(N,O,N,X) ) ) ).
