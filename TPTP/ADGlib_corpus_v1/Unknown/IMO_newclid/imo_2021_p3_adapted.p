%------------------------------------------------------------------------------
% File     : imo_2021_p3_adapted.p (original name: 2021_p3, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2021, Problem 3
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O1$ is the circumcenter of $ACD$; $O2$ is the circumcenter of $DEX$; $F$, $A$, $B$
%            are collinear; $E$, $A$, $C$ are collinear; $X$, $A$, $C$ are collinear; $Y$, $B$, $C$ are
%            collinear; $Y$, $E$, $F$ are collinear; $BX = CX$; $\angle[AB,AD] = \angle[AD,AC]$;
%            $\angle[AD,DE] = \angle[BC,CD]$; $\angle[AD,DF] = \angle[BC,BD]$. Non-degeneracy: $A$, $B$, $C$
%            are not collinear, $A$, $C$, $D$ are not collinear, $B$, $C$, $D$ are not collinear, \ldots (157
%            in all). Then $Y$, $O1$, $O2$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2021_p3
%
% Status   : Unknown
% Syntax   : Number of points        :   10
%            Number of premises      :  168 (  11 main;  157 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, fullAngle = ..., not_collinear,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo.txt: Collection of IMO problems gathered for the different benchmarks,
%            notably containing the original imo_ag_30 benchmark from AlphaGeometry. For the problems in the
%            imo_ag_30 with aux constructions. They were either taken from the original paper (including
%            2019_2 suggested by humans), from Newclid's paper (2008_p1b, which contains 2008_p1a,
%            reformulated and suggested by humans), and different points for 2020_p1 suggested by Harmonic's
%            LLM (for a different formulation of the problem: imo_sl_2020_g2) as we could not reproduce the
%            proof in AG's paper.
%          : Newclid dataset imo.txt: 102 problems from larger_imo_eval.txt that could not be solved by DDAR
%            alone. They were used as a large benchmark for the developing of LLMs that recommend auxiliary
%            constructions to aid DDAR solutions.
%          : Newclid dataset imo.txt: Collection of 172 problems from old IMO exams or IMO shortlists gathered
%            by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of problems
%            for the new system. The ones that could not be solved by DDAR alone were filtered and added to
%            the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; d = angle_bisector d b a c; e = on_aline e d a d c b,
%            on_line e a c; f = on_aline f d a d b c, on_line f a b; x = on_bline x b c, on_line x a c; o1 =
%            circle o1 a d c; o2 = circle o2 e x d; y = on_line y e f, on_line y b c ? coll o1 o2 y
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_2021_p3_faithful.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_imo_2021_p3_adapted,conjecture,
    ! [O1,A,C,D,O2,E,X,F,B,Y] :
      ( ( circumcenter(O1,A,C,D)
        & circumcenter(O2,D,E,X)
        & collinear(F,A,B)
        & collinear(E,A,C)
        & collinear(X,A,C)
        & collinear(Y,B,C)
        & collinear(Y,E,F)
        & congruent(B,X,C,X)
        & fullAngle(A,B,A,D) = fullAngle(A,D,A,C)
        & fullAngle(A,D,D,E) = fullAngle(B,C,C,D)
        & fullAngle(A,D,D,F) = fullAngle(B,C,B,D)
        & not_collinear(A,B,C)
        & not_collinear(A,C,D)
        & not_collinear(B,C,D)
        & not_collinear(D,E,X)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,X)
        & not_collinear(A,B,Y)
        & not_collinear(A,B,O1)
        & not_collinear(A,B,O2)
        & not_collinear(A,C,F)
        & not_collinear(A,C,Y)
        & not_collinear(A,C,O1)
        & not_collinear(A,C,O2)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,D,X)
        & not_collinear(A,D,Y)
        & not_collinear(A,D,O1)
        & not_collinear(A,D,O2)
        & not_collinear(A,E,F)
        & not_collinear(A,E,Y)
        & not_collinear(A,E,O1)
        & not_collinear(A,E,O2)
        & not_collinear(A,F,X)
        & not_collinear(A,F,Y)
        & not_collinear(A,F,O1)
        & not_collinear(A,F,O2)
        & not_collinear(A,X,Y)
        & not_collinear(A,X,O1)
        & not_collinear(A,X,O2)
        & not_collinear(A,Y,O1)
        & not_collinear(A,Y,O2)
        & not_collinear(A,O1,O2)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,C,X)
        & not_collinear(B,C,O1)
        & not_collinear(B,C,O2)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,X)
        & not_collinear(B,D,Y)
        & not_collinear(B,D,O1)
        & not_collinear(B,D,O2)
        & not_collinear(B,E,F)
        & not_collinear(B,E,X)
        & not_collinear(B,E,Y)
        & not_collinear(B,E,O1)
        & not_collinear(B,E,O2)
        & not_collinear(B,F,X)
        & not_collinear(B,F,Y)
        & not_collinear(B,F,O1)
        & not_collinear(B,F,O2)
        & not_collinear(B,X,Y)
        & not_collinear(B,X,O1)
        & not_collinear(B,X,O2)
        & not_collinear(B,Y,O1)
        & not_collinear(B,Y,O2)
        & not_collinear(B,O1,O2)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,X)
        & not_collinear(C,D,Y)
        & not_collinear(C,D,O1)
        & not_collinear(C,D,O2)
        & not_collinear(C,E,F)
        & not_collinear(C,E,Y)
        & not_collinear(C,E,O1)
        & not_collinear(C,E,O2)
        & not_collinear(C,F,X)
        & not_collinear(C,F,Y)
        & not_collinear(C,F,O1)
        & not_collinear(C,F,O2)
        & not_collinear(C,X,Y)
        & not_collinear(C,X,O1)
        & not_collinear(C,X,O2)
        & not_collinear(C,Y,O1)
        & not_collinear(C,Y,O2)
        & not_collinear(C,O1,O2)
        & not_collinear(D,E,F)
        & not_collinear(D,E,Y)
        & not_collinear(D,E,O1)
        & not_collinear(D,E,O2)
        & not_collinear(D,F,X)
        & not_collinear(D,F,Y)
        & not_collinear(D,F,O1)
        & not_collinear(D,F,O2)
        & not_collinear(D,X,Y)
        & not_collinear(D,X,O1)
        & not_collinear(D,X,O2)
        & not_collinear(D,Y,O1)
        & not_collinear(D,Y,O2)
        & not_collinear(D,O1,O2)
        & not_collinear(E,F,X)
        & not_collinear(E,F,O1)
        & not_collinear(E,F,O2)
        & not_collinear(E,X,Y)
        & not_collinear(E,X,O1)
        & not_collinear(E,X,O2)
        & not_collinear(E,Y,O1)
        & not_collinear(E,Y,O2)
        & not_collinear(E,O1,O2)
        & not_collinear(F,X,Y)
        & not_collinear(F,X,O1)
        & not_collinear(F,X,O2)
        & not_collinear(F,Y,O1)
        & not_collinear(F,Y,O2)
        & not_collinear(F,O1,O2)
        & not_collinear(X,Y,O1)
        & not_collinear(X,Y,O2)
        & not_collinear(X,O1,O2)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(E,F)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,X)
        & not_equal(A,Y)
        & not_equal(A,O1)
        & not_equal(A,O2)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,X)
        & not_equal(B,Y)
        & not_equal(B,O1)
        & not_equal(B,O2)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,X)
        & not_equal(C,Y)
        & not_equal(C,O1)
        & not_equal(C,O2)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,X)
        & not_equal(D,Y)
        & not_equal(D,O1)
        & not_equal(D,O2)
        & not_equal(E,X)
        & not_equal(E,Y)
        & not_equal(E,O1)
        & not_equal(E,O2)
        & not_equal(F,X)
        & not_equal(F,Y)
        & not_equal(F,O1)
        & not_equal(F,O2)
        & not_equal(X,Y)
        & not_equal(X,O1)
        & not_equal(X,O2)
        & not_equal(Y,O1)
        & not_equal(Y,O2)
        & not_equal(O1,O2) )
     => ( collinear(Y,O1,O2) ) ) ).
