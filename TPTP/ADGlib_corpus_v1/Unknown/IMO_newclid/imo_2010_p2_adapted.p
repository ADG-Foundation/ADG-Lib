%------------------------------------------------------------------------------
% File     : imo_2010_p2_adapted.p (original name: 2010_p2, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2010, Problem 2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $I$, $A$, $D$ are collinear; $F$, $B$, $C$ are
%            collinear; $K$, $D$, $G$ are collinear; $K$, $E$, $I$ are collinear; $DO = AO$; $EO = AO$;
%            $\angle[AB,AF] = \angle[AE,AC]$; $\angle[AB,AI] = \angle[AI,AC]$;
%            $\angle[AB,BI] = \angle[BI,BC]$; $\angle[AC,CI] = \angle[CI,BC]$; $G$ is the midpoint of $FI$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $F$ are not collinear, $A$, $B$, $D$
%            are not collinear, \ldots (160 in all). Then $KO = AO$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2010_p2
%
% Status   : Unknown
% Syntax   : Number of points        :   10
%            Number of premises      :  172 (  12 main;  160 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, fullAngle = ..., midpoint,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo.txt: Collection of IMO problems gathered for the different benchmarks,
%            notably containing the original imo_ag_30 benchmark from AlphaGeometry. For the problems in the
%            imo_ag_30 with aux constructions. They were either taken from the original paper (including
%            2019_2 suggested by humans), from Newclid's paper (2008_p1b, which contains 2008_p1a,
%            reformulated and suggested by humans), and different points for 2020_p1 suggested by Harmonic's
%            LLM (for a different formulation of the problem: imo_sl_2020_g2) as we could not reproduce the
%            proof in AG's paper.
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; i = incenter i a b c; d = on_line
%            d a i, on_circle d o a; f = on_line f b c; e = on_aline e a c b a f, on_circle e o a; g =
%            midpoint g i f; k = on_line k d g, on_line k e i | h = mirror h e o; l = midpoint l a i; m =
%            midpoint m b i ? cong o a o k
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_imo_2010_p2_adapted,conjecture,
    ! [O,A,B,C,I,D,F,K,G,E] :
      ( ( circumcenter(O,A,B,C)
        & collinear(I,A,D)
        & collinear(F,B,C)
        & collinear(K,D,G)
        & collinear(K,E,I)
        & congruent(D,O,A,O)
        & congruent(E,O,A,O)
        & fullAngle(A,B,A,F) = fullAngle(A,E,A,C)
        & fullAngle(A,B,A,I) = fullAngle(A,I,A,C)
        & fullAngle(A,B,B,I) = fullAngle(B,I,B,C)
        & fullAngle(A,C,C,I) = fullAngle(C,I,B,C)
        & midpoint(G,F,I)
        & not_collinear(A,B,C)
        & not_collinear(A,B,F)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,G)
        & not_collinear(A,B,I)
        & not_collinear(A,B,K)
        & not_collinear(A,B,O)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,C,G)
        & not_collinear(A,C,I)
        & not_collinear(A,C,K)
        & not_collinear(A,C,O)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,D,G)
        & not_collinear(A,D,K)
        & not_collinear(A,D,O)
        & not_collinear(A,E,F)
        & not_collinear(A,E,G)
        & not_collinear(A,E,I)
        & not_collinear(A,E,K)
        & not_collinear(A,E,O)
        & not_collinear(A,F,G)
        & not_collinear(A,F,I)
        & not_collinear(A,F,K)
        & not_collinear(A,F,O)
        & not_collinear(A,G,I)
        & not_collinear(A,G,K)
        & not_collinear(A,G,O)
        & not_collinear(A,I,K)
        & not_collinear(A,I,O)
        & not_collinear(A,K,O)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,G)
        & not_collinear(B,C,I)
        & not_collinear(B,C,K)
        & not_collinear(B,C,O)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,D,I)
        & not_collinear(B,D,K)
        & not_collinear(B,D,O)
        & not_collinear(B,E,F)
        & not_collinear(B,E,G)
        & not_collinear(B,E,I)
        & not_collinear(B,E,K)
        & not_collinear(B,E,O)
        & not_collinear(B,F,G)
        & not_collinear(B,F,I)
        & not_collinear(B,F,K)
        & not_collinear(B,F,O)
        & not_collinear(B,G,I)
        & not_collinear(B,G,K)
        & not_collinear(B,G,O)
        & not_collinear(B,I,K)
        & not_collinear(B,I,O)
        & not_collinear(B,K,O)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,D,I)
        & not_collinear(C,D,K)
        & not_collinear(C,D,O)
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_collinear(C,E,I)
        & not_collinear(C,E,K)
        & not_collinear(C,E,O)
        & not_collinear(C,F,G)
        & not_collinear(C,F,I)
        & not_collinear(C,F,K)
        & not_collinear(C,F,O)
        & not_collinear(C,G,I)
        & not_collinear(C,G,K)
        & not_collinear(C,G,O)
        & not_collinear(C,I,K)
        & not_collinear(C,I,O)
        & not_collinear(C,K,O)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_collinear(D,E,I)
        & not_collinear(D,E,K)
        & not_collinear(D,E,O)
        & not_collinear(D,F,G)
        & not_collinear(D,F,I)
        & not_collinear(D,F,K)
        & not_collinear(D,F,O)
        & not_collinear(D,G,I)
        & not_collinear(D,G,O)
        & not_collinear(D,I,K)
        & not_collinear(D,I,O)
        & not_collinear(D,K,O)
        & not_collinear(E,F,G)
        & not_collinear(E,F,I)
        & not_collinear(E,F,K)
        & not_collinear(E,F,O)
        & not_collinear(E,G,I)
        & not_collinear(E,G,K)
        & not_collinear(E,G,O)
        & not_collinear(E,I,O)
        & not_collinear(E,K,O)
        & not_collinear(F,G,K)
        & not_collinear(F,G,O)
        & not_collinear(F,I,K)
        & not_collinear(F,I,O)
        & not_collinear(F,K,O)
        & not_collinear(G,I,K)
        & not_collinear(G,I,O)
        & not_collinear(G,K,O)
        & not_collinear(I,K,O)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(D,G)
        & not_equal(E,I)
        & not_equal(A,I)
        & not_equal(A,O)
        & not_equal(F,I)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(A,K)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(B,I)
        & not_equal(B,K)
        & not_equal(B,O)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(C,I)
        & not_equal(C,K)
        & not_equal(C,O)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,I)
        & not_equal(D,K)
        & not_equal(D,O)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(E,K)
        & not_equal(E,O)
        & not_equal(F,G)
        & not_equal(F,K)
        & not_equal(F,O)
        & not_equal(G,I)
        & not_equal(G,K)
        & not_equal(G,O)
        & not_equal(I,K)
        & not_equal(I,O)
        & not_equal(K,O) )
     => ( congruent(K,O,A,O) ) ) ).
