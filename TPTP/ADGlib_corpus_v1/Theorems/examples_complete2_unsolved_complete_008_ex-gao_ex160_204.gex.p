%------------------------------------------------------------------------------
% File     : examples_complete2_unsolved_complete_008_ex-gao_ex160_204.gex (original name: examples/complete2/unsolved/complete_008_ex-gao_ex160_204.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao_ex160_204 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $A$, $B$ are collinear; $G$, $A$, $E$ are collinear; $K$, $A$, $E$ are
%            collinear; $G$, $B$, $C$ are collinear; $H$, $B$, $C$ are collinear; $F$, $C$, $E$ are collinear;
%            $J$, $F$, $H$ are collinear; $K$, $F$, $H$ are collinear; $J$, $G$, $I$ are collinear; $AD = BD$;
%            $CD = BD$; $DE = AD$; $\angle[AF,FH] = \angle[FH,CF]$; $\angle[AG,GI] = \angle[GI,BG]$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $G$, $H$, $K$ are not collinear, $A \neq E$,
%            \ldots (14 in all). Then $FH \perp GI$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/unsolved/complete_008_ex-gao_ex160_204.gex
%
% Status   : Theorem
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.5 s / 3.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 139.3 s.
% Syntax   : Number of points        :   11
%            Number of premises      :   28 (  14 main;   14 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., not_collinear, not_equal,
%                                      perpendicular
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; d = circumcenter d a b c; e = on_circle e d a; f =
%            on_line f a b, on_line f c e; h = on_line h b c, angle_bisector h a f c; g = on_line g a e,
%            on_line g b c; i = on_line i a b, angle_bisector i a g b; j = on_line j f h, on_line j g i; k =
%            on_line k a e, on_line k f h ? perp g i f h
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 29 -> 28.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 221 -> 29.
fof(examples_complete2_unsolved_complete_008_ex_gao_ex160_204_gex,conjecture,
    ! [F,A,B,I,G,E,K,C,H,J,D] :
      ( ( collinear(F,A,B)
        & collinear(G,A,E)
        & collinear(K,A,E)
        & collinear(G,B,C)
        & collinear(H,B,C)
        & collinear(F,C,E)
        & collinear(J,F,H)
        & collinear(K,F,H)
        & collinear(J,G,I)
        & congruent(A,D,B,D)
        & congruent(C,D,B,D)
        & congruent(D,E,A,D)
        & fullAngle(A,F,F,H) = fullAngle(F,H,C,F)
        & fullAngle(A,G,G,I) = fullAngle(G,I,B,G)
        & not_collinear(A,B,C)
        & not_collinear(G,H,K)
        & not_equal(A,E)
        & not_equal(C,E)
        & not_equal(F,H)
        & not_equal(G,I)
        & not_equal(A,D)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(B,G)
        & not_equal(C,F)
        & not_equal(G,J)
        & not_equal(H,J)
        & not_equal(J,K) )
     => ( perpendicular(F,H,G,I) ) ) ).
