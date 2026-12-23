%------------------------------------------------------------------------------
% File     : 2000_p6_aux (original name: 2000_p6, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2000, Problem 6, with auxiliary constructions
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $H3$, $A$, $B$ are collinear; $T3$, $A$, $B$ are collinear; $H2$, $A$, $C$ are
%            collinear; $T2$, $A$, $C$ are collinear; $H1$, $B$, $C$ are collinear; $T1$, $B$, $C$ are
%            collinear; $Z$, $X1$, $X2$ are collinear; $Z$, $Y2$, $Y3$ are collinear; $H1T2 = T2X1$;
%            $H2T2 = T2X2$; $H2T2 = T2Y2$; $H3T2 = T2Y3$; $IT2 = IT1$; $IT2 = IT3$; $T1X1 = H1T1$;
%            $T1X2 = H2T1$; $T3Y2 = H2T3$; $T3Y3 = H3T3$; $\angle[AB,AI] = \angle[AI,AC]$;
%            $\angle[AB,BI] = \angle[BI,BC]$; $\angle[AC,CI] = \angle[CI,BC]$; $Q$ is the midpoint of $BI$;
%            $S$ is the midpoint of $H2I$; $AB \perp CH$; $AB \perp CH3$; $AB \perp IT3$; $AC \perp BH$;
%            $AC \perp BH2$; $AC \perp IT2$; $AH \perp BC$; $AH1 \perp BC$; $BC \perp IT1$; $H1X1 \perp T1T2$;
%            $H2X2 \perp T1T2$; $H2Y2 \perp T2T3$; $H3Y3 \perp T2T3$. Non-degeneracy: $H1$, $T1$, $T2$ are not
%            collinear, $H2$, $T2$, $T3$ are not collinear, $A$, $B$, $H1$ are not collinear, \ldots (89 in
%            all). Order and orientation: $IQT2$ and $IZQ$ have the same orientation; \ldots (10 in all). Then
%            $IT1 = IZ$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2000_p6
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo; Larus 82d3d2c9 + ADGlib renames, all axioms), 200 s, 48-core server: 75.5 s;
%            the proofs are checked by Rocq 9.3 (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 55.3 s / 67.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   18
%            Number of premises      :  135 (  36 main;   89 non-degeneracy;   10 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., midpoint, perpendicular,
%                                      sameOrientation, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo.txt: Collection of IMO problems gathered for the different benchmarks,
%            notably containing the original imo_ag_30 benchmark from AlphaGeometry. For the problems in the
%            imo_ag_30 with aux constructions. They were either taken from the original paper (including
%            2019_2 suggested by humans), from Newclid's paper (2008_p1b, which contains 2008_p1a,
%            reformulated and suggested by humans), and different points for 2020_p1 suggested by Harmonic's
%            LLM (for a different formulation of the problem: imo_sl_2020_g2) as we could not reproduce the
%            proof in AG's paper.
%          : Newclid statement: a b c = triangle a b c; h = orthocenter h a b c; t1 t2 t3 i = incenter2 t1 t2
%            t3 i a b c; h1 = foot h1 a b c; h2 = foot h2 b c a; h3 = foot h3 c a b; x1 = reflect x1 h1 t1 t2;
%            x2 = reflect x2 h2 t1 t2; y2 = reflect y2 h2 t2 t3; y3 = reflect y3 h3 t2 t3; z = on_line z x1
%            x2, on_line z y2 y3 | q = midpoint q b i; s = midpoint s i h2 ? cong i z i t1
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_with_aux_points to Theorems: proved by Larus/geo (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 995 -> 133.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_2000_p6_aux,conjecture,
    ! [H3,A,B,T3,H2,C,T2,H1,T1,Z,X1,X2,Y2,Y3,I,Q,S,H] :
      ( ( collinear(H3,A,B)
        & collinear(T3,A,B)
        & collinear(H2,A,C)
        & collinear(T2,A,C)
        & collinear(H1,B,C)
        & collinear(T1,B,C)
        & collinear(Z,X1,X2)
        & collinear(Z,Y2,Y3)
        & congruent(H1,T2,T2,X1)
        & congruent(H2,T2,T2,X2)
        & congruent(H2,T2,T2,Y2)
        & congruent(H3,T2,T2,Y3)
        & congruent(I,T2,I,T1)
        & congruent(I,T2,I,T3)
        & congruent(T1,X1,H1,T1)
        & congruent(T1,X2,H2,T1)
        & congruent(T3,Y2,H2,T3)
        & congruent(T3,Y3,H3,T3)
        & fullAngle(A,B,A,I) = fullAngle(A,I,A,C)
        & fullAngle(A,B,B,I) = fullAngle(B,I,B,C)
        & fullAngle(A,C,C,I) = fullAngle(C,I,B,C)
        & midpoint(Q,B,I)
        & midpoint(S,H2,I)
        & perpendicular(A,B,C,H)
        & perpendicular(A,B,C,H3)
        & perpendicular(A,B,I,T3)
        & perpendicular(A,C,B,H)
        & perpendicular(A,C,B,H2)
        & perpendicular(A,C,I,T2)
        & perpendicular(A,H,B,C)
        & perpendicular(A,H1,B,C)
        & perpendicular(B,C,I,T1)
        & perpendicular(H1,X1,T1,T2)
        & perpendicular(H2,X2,T1,T2)
        & perpendicular(H2,Y2,T2,T3)
        & perpendicular(H3,Y3,T2,T3)
        & sameOrientation(I,Q,T2,I,Z,Q)
        & sameOrientation(I,T1,T3,T2,X2,Y2)
        & sameOrientation(H2,Q,S,Q,T2,S)
        & sameOrientation(H2,Q,Z,I,Z,T2)
        & sameOrientation(H2,T2,Z,I,Q,T2)
        & sameOrientation(T2,X2,Z,T2,Z,Y2)
        & sameOrientation(H1,H2,T2,T2,X2,X1)
        & sameOrientation(H2,H3,T3,T3,Y3,Y2)
        & sameOrientation(T2,X2,Y2,X2,Z,Y2)
        & sameOrientation(I,Q,T1,T2,Y2,Z)
        & not_collinear(H1,T1,T2)
        & not_collinear(H2,T2,T3)
        & not_collinear(A,B,H1)
        & not_collinear(A,B,H2)
        & not_collinear(A,C,H1)
        & not_collinear(B,C,H2)
        & not_collinear(B,C,H3)
        & not_collinear(B,I,T1)
        & not_collinear(B,I,T3)
        & not_collinear(B,T1,T3)
        & not_collinear(I,Q,T1)
        & not_collinear(I,Q,T2)
        & not_collinear(I,Q,T3)
        & not_collinear(I,Z,T2)
        & not_collinear(Z,H2,T2)
        & not_collinear(Z,T2,X2)
        & not_collinear(Z,T2,Y2)
        & not_collinear(Z,X2,Y2)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(X1,X2)
        & not_equal(Y2,Y3)
        & not_equal(B,I)
        & not_equal(H2,I)
        & not_equal(T1,T2)
        & not_equal(T2,T3)
        & not_equal(A,H)
        & not_equal(A,H1)
        & not_equal(A,H2)
        & not_equal(A,T2)
        & not_equal(A,H3)
        & not_equal(B,H)
        & not_equal(B,Q)
        & not_equal(B,H1)
        & not_equal(B,T1)
        & not_equal(B,H2)
        & not_equal(B,H3)
        & not_equal(B,T3)
        & not_equal(C,H)
        & not_equal(C,H1)
        & not_equal(C,T1)
        & not_equal(C,H2)
        & not_equal(C,H3)
        & not_equal(I,Q)
        & not_equal(I,S)
        & not_equal(I,Z)
        & not_equal(I,T1)
        & not_equal(I,T2)
        & not_equal(I,T3)
        & not_equal(Q,S)
        & not_equal(Q,Z)
        & not_equal(Q,T1)
        & not_equal(Q,H2)
        & not_equal(Q,T2)
        & not_equal(Q,T3)
        & not_equal(S,H2)
        & not_equal(S,T2)
        & not_equal(Z,X1)
        & not_equal(Z,H2)
        & not_equal(Z,T2)
        & not_equal(Z,X2)
        & not_equal(Z,Y2)
        & not_equal(Z,Y3)
        & not_equal(H1,T1)
        & not_equal(H1,X1)
        & not_equal(H1,H2)
        & not_equal(H1,T2)
        & not_equal(T1,X1)
        & not_equal(T1,H2)
        & not_equal(T1,X2)
        & not_equal(T1,T3)
        & not_equal(X1,T2)
        & not_equal(H2,T2)
        & not_equal(H2,X2)
        & not_equal(H2,Y2)
        & not_equal(H2,H3)
        & not_equal(H2,T3)
        & not_equal(T2,X2)
        & not_equal(T2,Y2)
        & not_equal(T2,H3)
        & not_equal(T2,Y3)
        & not_equal(X2,Y2)
        & not_equal(Y2,T3)
        & not_equal(H3,T3)
        & not_equal(H3,Y3)
        & not_equal(T3,Y3)
        & not_equal(A,I)
        & not_equal(C,I) )
     => ( congruent(I,T1,I,Z) ) ) ).
