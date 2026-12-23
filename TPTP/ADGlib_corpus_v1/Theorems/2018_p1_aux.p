%------------------------------------------------------------------------------
% File     : 2018_p1_aux (original name: 2018_p1, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2018, Problem 1, with auxiliary constructions
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $D$, $A$, $B$ are collinear; $E$, $A$, $C$ are
%            collinear; $AD = AE$; $AD = DI$; $AF = FI$; $AG = GJ$; $BF = DF$; $EG = CG$; $EJ = AE$;
%            $FO = AO$; $GO = AO$. Non-degeneracy: $DE$ is not perpendicular to $FG$, $A$, $B$, $C$ are not
%            collinear, $A$, $D$, $F$ are not collinear, \ldots (30 in all). Order and orientation: $AEG$ and
%            $EJG$ have the same orientation; \ldots (7 in all). Then $DE \parallel FG$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2018_p1
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo; Larus 82d3d2c9 + ADGlib renames, all axioms), 200 s, 48-core server: 14.4 s;
%            the proofs are checked by Rocq 9.3 (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 10.1 s / 10.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   10
%            Number of premises      :   49 (  12 main;   30 non-degeneracy;    7 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, sameOrientation, not_perpendicular,
%                                      not_collinear, not_equal, parallel
%
% Comments : Source: Newclid.
%          : Newclid dataset imo.txt: Collection of IMO problems gathered for the different benchmarks,
%            notably containing the original imo_ag_30 benchmark from AlphaGeometry. For the problems in the
%            imo_ag_30 with aux constructions. They were either taken from the original paper (including
%            2019_2 suggested by humans), from Newclid's paper (2008_p1b, which contains 2008_p1a,
%            reformulated and suggested by humans), and different points for 2020_p1 suggested by Harmonic's
%            LLM (for a different formulation of the problem: imo_sl_2020_g2) as we could not reproduce the
%            proof in AG's paper.
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; d = on_line d a b; e = on_line e a
%            c, on_circle e a d; f = on_bline f b d, on_circle f o a; g = on_bline g e c, on_circle g o a | i
%            = on_circle i d a, on_circle i f a; j = on_circle j e a, on_circle j g a ? para d e f g
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_with_aux_points to Theorems: proved by Larus/geo (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 192 -> 49.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_2018_p1_aux,conjecture,
    ! [O,A,B,C,D,E,I,F,G,J] :
      ( ( circumcenter(O,A,B,C)
        & collinear(D,A,B)
        & collinear(E,A,C)
        & congruent(A,D,A,E)
        & congruent(A,D,D,I)
        & congruent(A,F,F,I)
        & congruent(A,G,G,J)
        & congruent(B,F,D,F)
        & congruent(E,G,C,G)
        & congruent(E,J,A,E)
        & congruent(F,O,A,O)
        & congruent(G,O,A,O)
        & sameOrientation(A,E,G,E,J,G)
        & sameOrientation(A,F,O,A,F,O)
        & sameOrientation(A,D,F,D,I,F)
        & sameOrientation(A,G,O,A,G,O)
        & sameOrientation(A,F,I,A,J,G)
        & sameOrientation(A,D,I,A,F,O)
        & sameOrientation(A,E,J,A,G,O)
        & not_perpendicular(D,E,F,G)
        & not_collinear(A,B,C)
        & not_collinear(A,D,F)
        & not_collinear(A,E,G)
        & not_collinear(A,F,I)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(A,O)
        & not_equal(B,D)
        & not_equal(C,E)
        & not_equal(A,I)
        & not_equal(A,J)
        & not_equal(B,F)
        & not_equal(B,O)
        & not_equal(C,G)
        & not_equal(C,O)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,I)
        & not_equal(E,G)
        & not_equal(E,J)
        & not_equal(F,G)
        & not_equal(F,I)
        & not_equal(F,O)
        & not_equal(G,J)
        & not_equal(G,O) )
     => ( parallel(D,E,F,G) ) ) ).
