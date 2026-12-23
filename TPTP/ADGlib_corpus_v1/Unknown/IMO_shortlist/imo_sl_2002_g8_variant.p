%------------------------------------------------------------------------------
% File     : imo_sl_2002_g8_variant (original name: imo_sl_2002_g8_variant, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2002, G8 (variant)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$, $A$, $C$ are collinear; $N$, $B$, $C$ are collinear; $K$, $B$, $D$ are
%            collinear; $M$, $C$, $D$ are collinear; $E$, $A$, $B$, $C$ are concyclic; $F$, $A$, $B$, $D$ are
%            concyclic; $KM \parallel BC$; $MN \parallel BD$; $BC \perp EN$; $BD \perp FK$. Non-degeneracy:
%            $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear, $B$, $C$, $M$ are not
%            collinear, \ldots (114 in all). Order and orientation: $DBF$ and $CEB$ have the same
%            orientation. Then $EM \perp FM$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2002_g8_variant
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  125 (  10 main;  114 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, concyclic, parallel, perpendicular, not_collinear,
%                                      not_equal, sameOrientation
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b = segment a b; c = free c; d = on_line d a c; m = on_line m c d; n =
%            on_pline n m b d, on_line n b c; k = on_pline k m b c, on_line k b d; e = on_tline e n b c,
%            on_circum e a b c; f = on_tline f k b d, on_circum f a b d ? perp e m m f
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 added sameOrientation(D,B,F,C,E,B): chooses the configuration of the figure
%            for which the conjecture holds; found by a numerical search, not read off the source; without it
%            the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2002_g8_variant,conjecture,
    ! [D,A,C,N,B,K,M,E,F] :
      ( ( collinear(D,A,C)
        & collinear(N,B,C)
        & collinear(K,B,D)
        & collinear(M,C,D)
        & (concyclic(E,A,B,C))
        & (concyclic(F,A,B,D))
        & parallel(K,M,B,C)
        & parallel(M,N,B,D)
        & perpendicular(B,C,E,N)
        & perpendicular(B,D,F,K)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(B,C,M)
        & not_collinear(B,D,M)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,B,K)
        & not_collinear(A,B,M)
        & not_collinear(A,B,N)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,C,K)
        & not_collinear(A,C,N)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,D,K)
        & not_collinear(A,D,N)
        & not_collinear(A,E,F)
        & not_collinear(A,E,K)
        & not_collinear(A,E,M)
        & not_collinear(A,E,N)
        & not_collinear(A,F,K)
        & not_collinear(A,F,M)
        & not_collinear(A,F,N)
        & not_collinear(A,K,M)
        & not_collinear(A,K,N)
        & not_collinear(A,M,N)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,C,K)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,N)
        & not_collinear(B,E,F)
        & not_collinear(B,E,K)
        & not_collinear(B,E,M)
        & not_collinear(B,E,N)
        & not_collinear(B,F,K)
        & not_collinear(B,F,M)
        & not_collinear(B,F,N)
        & not_collinear(B,K,M)
        & not_collinear(B,K,N)
        & not_collinear(B,M,N)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,K)
        & not_collinear(C,D,N)
        & not_collinear(C,E,F)
        & not_collinear(C,E,K)
        & not_collinear(C,E,M)
        & not_collinear(C,E,N)
        & not_collinear(C,F,K)
        & not_collinear(C,F,M)
        & not_collinear(C,F,N)
        & not_collinear(C,K,M)
        & not_collinear(C,K,N)
        & not_collinear(C,M,N)
        & not_collinear(D,E,F)
        & not_collinear(D,E,K)
        & not_collinear(D,E,M)
        & not_collinear(D,E,N)
        & not_collinear(D,F,K)
        & not_collinear(D,F,M)
        & not_collinear(D,F,N)
        & not_collinear(D,K,M)
        & not_collinear(D,K,N)
        & not_collinear(D,M,N)
        & not_collinear(E,F,K)
        & not_collinear(E,F,M)
        & not_collinear(E,F,N)
        & not_collinear(E,K,M)
        & not_collinear(E,K,N)
        & not_collinear(E,M,N)
        & not_collinear(F,K,M)
        & not_collinear(F,K,N)
        & not_collinear(F,M,N)
        & not_collinear(K,M,N)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,K)
        & not_equal(A,M)
        & not_equal(A,N)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,K)
        & not_equal(B,M)
        & not_equal(B,N)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,K)
        & not_equal(C,M)
        & not_equal(C,N)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,K)
        & not_equal(D,M)
        & not_equal(D,N)
        & not_equal(E,F)
        & not_equal(E,K)
        & not_equal(E,M)
        & not_equal(E,N)
        & not_equal(F,K)
        & not_equal(F,M)
        & not_equal(F,N)
        & not_equal(K,M)
        & not_equal(K,N)
        & not_equal(M,N)
        & sameOrientation(D,B,F,C,E,B) )
     => ( perpendicular(E,M,F,M) ) ) ).
