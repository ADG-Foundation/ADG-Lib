%------------------------------------------------------------------------------
% File     : 2010_sl_g2 (original name: imo_sl_2010_g2_variant, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2010, G2 (variant)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $KLM$; $S$, $A$, $B$ are collinear; $P$, $A$, $K$ are
%            collinear; $P$, $B$, $L$ are collinear; $P$, $C$, $M$ are collinear; $BO = MO$; $CO = MO$;
%            $KM = LM$; $MO = AO$; $CO \perp CS$. Non-degeneracy: $K$, $L$, $M$ are not collinear, $A$, $B$,
%            $C$ are not collinear, $A$, $B$, $K$ are not collinear, \ldots (116 in all). Then $CS = PS$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2010_g2_variant
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  126 (  10 main;  116 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, perpendicular, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of IMO shortlist problems that were part of
%            the new_benchmark_50 from the original Newclid codebase, but with the JGEX formulations made by
%            the Newclid team.
%          : Newclid statement: m l k = iso_triangle m l k; o = circle o m l k; p = free p; a = on_circle a o
%            m, on_line a k p; b = on_circle b o m, on_line b l p; c = on_circle c o m, on_line c m p; s =
%            on_line s a b, on_tline s c c o ? cong s c s p
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_2010_sl_g2,conjecture,
    ! [O,K,L,M,S,A,B,P,C] :
      ( ( (circumcenter(O,K,L,M))
        & collinear(S,A,B)
        & collinear(P,A,K)
        & collinear(P,B,L)
        & collinear(P,C,M)
        & congruent(B,O,M,O)
        & congruent(C,O,M,O)
        & congruent(K,M,L,M)
        & congruent(M,O,A,O)
        & perpendicular(C,O,C,S)
        & not_collinear(K,L,M)
        & not_collinear(A,B,C)
        & not_collinear(A,B,K)
        & not_collinear(A,B,L)
        & not_collinear(A,B,M)
        & not_collinear(A,B,O)
        & not_collinear(A,B,P)
        & not_collinear(A,C,K)
        & not_collinear(A,C,L)
        & not_collinear(A,C,M)
        & not_collinear(A,C,O)
        & not_collinear(A,C,P)
        & not_collinear(A,C,S)
        & not_collinear(A,K,L)
        & not_collinear(A,K,M)
        & not_collinear(A,K,O)
        & not_collinear(A,K,S)
        & not_collinear(A,L,M)
        & not_collinear(A,L,O)
        & not_collinear(A,L,P)
        & not_collinear(A,L,S)
        & not_collinear(A,M,O)
        & not_collinear(A,M,P)
        & not_collinear(A,M,S)
        & not_collinear(A,O,P)
        & not_collinear(A,O,S)
        & not_collinear(A,P,S)
        & not_collinear(B,C,K)
        & not_collinear(B,C,L)
        & not_collinear(B,C,M)
        & not_collinear(B,C,O)
        & not_collinear(B,C,P)
        & not_collinear(B,C,S)
        & not_collinear(B,K,L)
        & not_collinear(B,K,M)
        & not_collinear(B,K,O)
        & not_collinear(B,K,P)
        & not_collinear(B,K,S)
        & not_collinear(B,L,M)
        & not_collinear(B,L,O)
        & not_collinear(B,L,S)
        & not_collinear(B,M,O)
        & not_collinear(B,M,P)
        & not_collinear(B,M,S)
        & not_collinear(B,O,P)
        & not_collinear(B,O,S)
        & not_collinear(B,P,S)
        & not_collinear(C,K,L)
        & not_collinear(C,K,M)
        & not_collinear(C,K,O)
        & not_collinear(C,K,P)
        & not_collinear(C,K,S)
        & not_collinear(C,L,M)
        & not_collinear(C,L,O)
        & not_collinear(C,L,P)
        & not_collinear(C,L,S)
        & not_collinear(C,M,O)
        & not_collinear(C,M,S)
        & not_collinear(C,O,P)
        & not_collinear(C,O,S)
        & not_collinear(C,P,S)
        & not_collinear(K,L,O)
        & not_collinear(K,L,P)
        & not_collinear(K,L,S)
        & not_collinear(K,M,O)
        & not_collinear(K,M,P)
        & not_collinear(K,M,S)
        & not_collinear(K,O,P)
        & not_collinear(K,O,S)
        & not_collinear(K,P,S)
        & not_collinear(L,M,O)
        & not_collinear(L,M,P)
        & not_collinear(L,M,S)
        & not_collinear(L,O,P)
        & not_collinear(L,O,S)
        & not_collinear(L,P,S)
        & not_collinear(M,O,P)
        & not_collinear(M,O,S)
        & not_collinear(M,P,S)
        & not_collinear(O,P,S)
        & not_equal(A,B)
        & not_equal(A,K)
        & not_equal(B,L)
        & not_equal(C,M)
        & (not_equal(C,O))
        & (not_equal(K,P))
        & (not_equal(L,P))
        & (not_equal(M,O))
        & (not_equal(M,P))
        & not_equal(A,C)
        & not_equal(A,L)
        & not_equal(A,M)
        & not_equal(A,O)
        & not_equal(A,P)
        & not_equal(A,S)
        & not_equal(B,C)
        & not_equal(B,K)
        & not_equal(B,M)
        & not_equal(B,O)
        & not_equal(B,P)
        & not_equal(B,S)
        & not_equal(C,K)
        & not_equal(C,L)
        & not_equal(C,P)
        & not_equal(C,S)
        & not_equal(K,L)
        & not_equal(K,M)
        & not_equal(K,O)
        & not_equal(K,S)
        & not_equal(L,M)
        & not_equal(L,O)
        & not_equal(L,S)
        & not_equal(M,S)
        & not_equal(O,P)
        & not_equal(O,S)
        & not_equal(P,S) )
     => ( congruent(C,S,P,S) ) ) ).
