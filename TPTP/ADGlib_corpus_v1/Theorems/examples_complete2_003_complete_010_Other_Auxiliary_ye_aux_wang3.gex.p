%------------------------------------------------------------------------------
% File     : examples_complete2_003_complete_010_Other_Auxiliary_ye_aux_wang3.gex (original name: examples/complete2/003/complete_010_Other_Auxiliary_ye_aux_wang3.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other_Auxiliary_ye_aux_wang3 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$, $A$, $C$ are collinear; $F$, $A$, $C$ are collinear; $H$, $A$, $D$ are
%            collinear; $E$, $B$, $D$ are collinear; $I$, $B$, $D$ are collinear; $H$, $C$, $G$ are collinear;
%            $I$, $C$, $G$ are collinear; $G$, $D$, $F$ are collinear; $AB = BC$; $AC = BD$; $AD = CD$;
%            $BC = CD$; $\angle[AD,DF] = \angle[DF,BD]$; $X$ is the midpoint of $AH$; $AB \parallel CD$;
%            $AD \parallel BC$; $AB \perp BC$; $AC \perp BD$; $AD \perp CD$; $CG \perp DF$. Non-degeneracy:
%            $A$, $B$, $D$ are not collinear, $C$, $D$, $F$ are not collinear, $A$, $B$, $C$ are not
%            collinear, \ldots (42 in all). Then $EI = AX$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/003/complete_010_Other_Auxiliary_ye_aux_wang3.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 2.6 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.9 s / 3.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   10
%            Number of premises      :   62 (  20 main;   42 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., midpoint, parallel, perpendicular,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c d = isquare a b c d; f = angle_bisector f a d b, on_line f a c; g = foot
%            g c d f; e = on_line e b d, on_line e a c; h = on_line h c g, on_line h a d; i = on_line i b d,
%            on_line i c g; x = midpoint x a h ? cong a x e i
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 168 -> 62.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(examples_complete2_003_complete_010_other_auxiliary_ye_aux_wang3_gex,conjecture,
    ! [E,A,C,F,H,D,B,I,G,X] :
      ( ( collinear(E,A,C)
        & collinear(F,A,C)
        & collinear(H,A,D)
        & collinear(E,B,D)
        & collinear(I,B,D)
        & collinear(H,C,G)
        & collinear(I,C,G)
        & collinear(G,D,F)
        & congruent(A,B,B,C)
        & congruent(A,C,B,D)
        & congruent(A,D,C,D)
        & congruent(B,C,C,D)
        & fullAngle(A,D,D,F) = fullAngle(D,F,B,D)
        & midpoint(X,A,H)
        & parallel(A,B,C,D)
        & parallel(A,D,B,C)
        & perpendicular(A,B,B,C)
        & perpendicular(A,C,B,D)
        & perpendicular(A,D,C,D)
        & perpendicular(C,G,D,F)
        & not_collinear(A,B,D)
        & not_collinear(C,D,F)
        & not_collinear(A,B,C)
        & not_collinear(A,B,E)
        & not_collinear(A,C,D)
        & not_collinear(A,D,E)
        & not_collinear(B,C,E)
        & not_collinear(B,C,I)
        & not_collinear(D,E,X)
        & not_collinear(D,G,H)
        & not_collinear(D,G,I)
        & not_collinear(D,H,I)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,D)
        & not_equal(C,G)
        & not_equal(D,F)
        & not_equal(A,H)
        & not_equal(A,B)
        & not_equal(A,E)
        & not_equal(A,X)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(B,I)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,H)
        & not_equal(C,I)
        & not_equal(D,E)
        & not_equal(D,G)
        & not_equal(D,H)
        & not_equal(D,I)
        & not_equal(D,X)
        & not_equal(E,F)
        & not_equal(E,I)
        & not_equal(E,X)
        & not_equal(F,G)
        & not_equal(G,H)
        & not_equal(G,I)
        & not_equal(H,I)
        & not_equal(H,X) )
     => ( congruent(E,I,A,X) ) ) ).
