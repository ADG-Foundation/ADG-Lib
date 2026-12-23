%------------------------------------------------------------------------------
% File     : examples_complete2_000_complete_007_7_Book_LLL_L054-2-1.gex (original name: examples/complete2/000/complete_007_7_Book_LLL_L054-2-1.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_LLL_L054-2-1 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $A$, $B$ are collinear; $D$, $A$, $C$ are collinear; $E$, $B$, $C$ are
%            collinear; $G$, $B$, $C$ are collinear; $F$, $D$, $E$ are collinear; $AC = BC$; $AD = BE$;
%            $DG \parallel AB$. Non-degeneracy: $C$, $D$, $G$ are not collinear, $A \neq B$, $A \neq C$,
%            \ldots (6 in all). Order and orientation: $BEF$ and $DGE$ have the same orientation. Then
%            $DF = EF$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/000/complete_007_7_Book_LLL_L054-2-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 33.479 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 6.435 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 6.08 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 5.966 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 11.056 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 11.142 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 10.027 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            150.7 s / 150.3 s; 24 / 48 cores: 12.5 s / 5.2 s; tuned 24-strategy portfolio, 24 cores: 1.4 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   15 (   8 main;    6 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, congruent, parallel, sameOrientation, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b = segment a b; c = on_bline c a b; d = on_line d a c; e = eqdistance e b a
%            d, on_line e b c; f = on_line f a b, on_line f d e; g = on_line g b c, on_pline g d a b ? cong d
%            f f e
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-24 ground cut (Vampire with only the axioms of its proof): all 31 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 31 -> 24.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 15.
fof(examples_complete2_000_complete_007_7_book_lll_l054_2_1_gex,conjecture,
    ! [F,A,B,D,C,E,G] :
      ( ( collinear(F,A,B)
        & collinear(D,A,C)
        & collinear(E,B,C)
        & collinear(G,B,C)
        & collinear(F,D,E)
        & congruent(A,C,B,C)
        & congruent(A,D,B,E)
        & parallel(D,G,A,B)
        & sameOrientation(B,E,F,D,G,E)
        & not_collinear(C,D,G)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(D,G)
        & not_equal(B,G)
        & not_equal(D,F) )
     => ( congruent(D,F,E,F) ) ) ).
