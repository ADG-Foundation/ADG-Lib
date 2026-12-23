%------------------------------------------------------------------------------
% File     : examples_complete2_unsolved_complete_005_Other_unsolved_E046-10.gex (original name: examples/complete2/unsolved/complete_005_Other_unsolved_E046-10.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other_unsolved_E046-10 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $A$, $B$ are collinear; $AB = BC$; $AD = CD$; $\angle[BC,BG] = \angle[BG,BF]$;
%            $E$ is the midpoint of $AB$; $AB \perp BC$; $DE \perp EG$. Non-degeneracy: $B$, $D$, $G$ are not
%            collinear, $A \neq B$, $D \neq E$, \ldots (10 in all). Then $DE = EG$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/unsolved/complete_005_Other_unsolved_E046-10.gex
%
% Status   : Theorem
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.7 s / 2.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 36.5 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   17 (   7 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., midpoint, perpendicular,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c d = isquare a b c d; e = midpoint e b a; f = on_line f a b; g = on_tline
%            g e d e, angle_bisector g c b f ? cong d e e g
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 66 -> 16.
fof(examples_complete2_unsolved_complete_005_other_unsolved_e046_10_gex,conjecture,
    ! [F,A,B,C,D,G,E] :
      ( ( collinear(F,A,B)
        & congruent(A,B,B,C)
        & congruent(A,D,C,D)
        & fullAngle(B,C,B,G) = fullAngle(B,G,B,F)
        & midpoint(E,A,B)
        & perpendicular(A,B,B,C)
        & perpendicular(D,E,E,G)
        & not_collinear(B,D,G)
        & not_equal(A,B)
        & not_equal(D,E)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(E,G)
        & not_equal(B,G) )
     => ( congruent(D,E,E,G) ) ) ).
