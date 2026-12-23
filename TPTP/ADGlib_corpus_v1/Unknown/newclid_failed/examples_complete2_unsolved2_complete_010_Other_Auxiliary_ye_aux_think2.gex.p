%------------------------------------------------------------------------------
% File     : examples_complete2_unsolved2_complete_010_Other_Auxiliary_ye_aux_think2.gex (original name: examples/complete2/unsolved2/complete_010_Other_Auxiliary_ye_aux_think2.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other_Auxiliary_ye_aux_think2 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $A$, $B$ are collinear; $D$, $A$, $C$ are collinear; $E$, $B$, $C$ are
%            collinear; $G$, $B$, $C$ are collinear; $F$, $D$, $E$ are collinear; $AC = BC$; $AD = BE$;
%            $AC \parallel FG$. Non-degeneracy: $A$, $C$, $F$ are not collinear, $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $D$ are not collinear, \ldots (49 in all). Then $F$ is the midpoint of $DE$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/unsolved2/complete_010_Other_Auxiliary_ye_aux_think2.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   57 (   8 main;   49 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, parallel, not_collinear, not_equal, midpoint
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: c a b = iso_triangle c a b; d = on_line d a c; e = on_line e b c, eqdistance e
%            b d a; f = on_line f a b, on_line f d e; g = on_pline g f a c, on_line g b c ? midp f d e
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(examples_complete2_unsolved2_complete_010_other_auxiliary_ye_aux_think2_gex,conjecture,
    ! [F,A,B,D,C,E,G] :
      ( ( collinear(F,A,B)
        & collinear(D,A,C)
        & collinear(E,B,C)
        & collinear(G,B,C)
        & collinear(F,D,E)
        & congruent(A,C,B,C)
        & congruent(A,D,B,E)
        & parallel(A,C,F,G)
        & not_collinear(A,C,F)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,G)
        & not_collinear(A,C,E)
        & not_collinear(A,C,G)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,D,G)
        & not_collinear(A,E,F)
        & not_collinear(A,E,G)
        & not_collinear(A,F,G)
        & not_collinear(B,C,D)
        & not_collinear(B,C,F)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,E,F)
        & not_collinear(B,F,G)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,E,F)
        & not_collinear(C,F,G)
        & not_collinear(D,E,G)
        & not_collinear(D,F,G)
        & not_collinear(E,F,G)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(D,E)
        & (not_equal(A,D))
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(F,G) )
     => ( midpoint(F,D,E) ) ) ).
