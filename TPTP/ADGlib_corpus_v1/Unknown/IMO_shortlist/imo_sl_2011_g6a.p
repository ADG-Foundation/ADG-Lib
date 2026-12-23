%------------------------------------------------------------------------------
% File     : imo_sl_2011_g6a (original name: imo_sl_2011_g6a, larger_imo_eval.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2011, G6a
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $I$, $A$, $F$ are collinear; $F$, $B$, $D$ are collinear; $K$, $B$, $D$ are
%            collinear; $I$, $B$, $E$ are collinear; $K$, $C$, $I$ are collinear; $AC = AB$; $F$, $A$, $B$,
%            $E$ are concyclic; $E$, $B$, $C$, $D$ are concyclic; $\angle[AB,AE] = \angle[AE,AC]$; $D$ is the
%            midpoint of $AC$. Non-degeneracy: $A$, $B$, $E$, $F$ are not all collinear, $B$, $C$, $D$, $I$
%            are not all collinear, $AF \nparallel BE$, \ldots (80 in all). Then
%            $\angle[AB,AI] = \angle[AI,AK]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/larger_imo_eval.txt, entry imo_sl_2011_g6a
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   90 (  10 main;   80 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, concyclic, fullAngle = ..., midpoint, not_collinear4,
%                                      not_parallel, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset larger_imo_eval.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = iso_triangle a b c; d = midpoint d a c; e = angle_bisector e b a c,
%            on_circum e b c d; f = on_line f b d, on_circum f a e b; i = intersection_ll i a f b e; k =
%            intersection_ll k c i b d ? eqangle k a a i i a a b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2011_g6a,conjecture,
    ! [I,A,F,B,D,K,E,C] :
      ( ( collinear(I,A,F)
        & collinear(F,B,D)
        & collinear(K,B,D)
        & collinear(I,B,E)
        & collinear(K,C,I)
        & congruent(A,C,A,B)
        & (concyclic(F,A,B,E))
        & (concyclic(E,B,C,D))
        & fullAngle(A,B,A,E) = fullAngle(A,E,A,C)
        & midpoint(D,A,C)
        & not_collinear4(A,B,E,F)
        & not_collinear4(B,C,D,I)
        & not_parallel(A,F,B,E)
        & not_parallel(C,I,B,D)
        & not_collinear(A,B,C)
        & not_collinear(A,B,E)
        & not_collinear(B,C,D)
        & not_collinear(A,B,D)
        & not_collinear(A,B,F)
        & not_collinear(A,B,I)
        & not_collinear(A,B,K)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,C,I)
        & not_collinear(A,C,K)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,D,I)
        & not_collinear(A,D,K)
        & not_collinear(A,E,F)
        & not_collinear(A,E,I)
        & not_collinear(A,E,K)
        & not_collinear(A,F,K)
        & not_collinear(A,I,K)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,C,I)
        & not_collinear(B,C,K)
        & not_collinear(B,D,E)
        & not_collinear(B,D,I)
        & not_collinear(B,E,F)
        & not_collinear(B,E,K)
        & not_collinear(B,F,I)
        & not_collinear(B,I,K)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,I)
        & not_collinear(C,D,K)
        & not_collinear(C,E,F)
        & not_collinear(C,E,I)
        & not_collinear(C,E,K)
        & not_collinear(C,F,I)
        & not_collinear(C,F,K)
        & not_collinear(D,E,F)
        & not_collinear(D,E,I)
        & not_collinear(D,E,K)
        & not_collinear(D,F,I)
        & not_collinear(D,I,K)
        & not_collinear(E,F,I)
        & not_collinear(E,F,K)
        & not_collinear(E,I,K)
        & not_collinear(F,I,K)
        & not_equal(A,F)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,I)
        & (not_equal(A,C))
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,I)
        & not_equal(A,K)
        & not_equal(B,C)
        & not_equal(B,F)
        & not_equal(B,I)
        & not_equal(B,K)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,K)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,I)
        & not_equal(D,K)
        & not_equal(E,F)
        & not_equal(E,I)
        & not_equal(E,K)
        & not_equal(F,I)
        & not_equal(F,K)
        & not_equal(I,K) )
     => ( fullAngle(A,B,A,I) = fullAngle(A,I,A,K) ) ) ).
