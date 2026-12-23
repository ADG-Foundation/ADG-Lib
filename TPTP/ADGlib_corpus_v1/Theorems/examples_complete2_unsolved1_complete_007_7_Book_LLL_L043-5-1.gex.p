%------------------------------------------------------------------------------
% File     : examples_complete2_unsolved1_complete_007_7_Book_LLL_L043-5-1.gex (original name: examples/complete2/unsolved1/complete_007_7_Book_LLL_L043-5-1.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_LLL_L043-5-1 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $B$, $C$ are collinear; $G$, $B$, $E$ are collinear; $G$, $C$, $D$ are
%            collinear; $F$, $D$, $E$ are collinear; $AB = AE$; $AC = AB$; $AD = AB$;
%            $\angle[BF,FH] = \angle[FH,DF]$; $\angle[BG,GI] = \angle[GI,CG]$. Non-degeneracy:
%            $GI \nparallel FH$, $B$, $C$, $D$ are not collinear, $B$, $D$, $E$ are not collinear, \ldots (10
%            in all). Then $FH \perp GI$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/unsolved1/complete_007_7_Book_LLL_L043-5-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 24.158 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 18.641 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 41.433 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 16.84 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 7.720 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 7.511 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 17.391 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 5.0 s / 5.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 138.9 s; tuned 24-strategy portfolio, 24 cores: 37.8 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   19 (   9 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., not_parallel, not_collinear,
%                                      not_equal, perpendicular
%
% Comments : Moved from Theorems to Unknown/vampire_proved_in_parts on 2026-11-21: no proof with the current axioms
%            (after the 2026-11-19 changes).
%          : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b = segment a b; c = on_circle c a b; d = on_circle d a b; e = on_circle e a
%            b; f = intersection_ll f b c d e; g = intersection_ll g c d b e; h = angle_bisector h d f b; i =
%            angle_bisector i c g b; j = intersection_ll j f h g i; k = intersection_ll k d e g i; l =
%            intersection_ll l g i b c ? perp g i f h
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 509.779 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 16 axioms used) 293 -> 30.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 30 -> 29.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 29 -> 19.
fof(examples_complete2_unsolved1_complete_007_7_book_lll_l043_5_1_gex,conjecture,
    ! [F,B,C,G,E,D,H,I,A] :
      ( ( collinear(F,B,C)
        & collinear(G,B,E)
        & collinear(G,C,D)
        & collinear(F,D,E)
        & congruent(A,B,A,E)
        & congruent(A,C,A,B)
        & congruent(A,D,A,B)
        & fullAngle(B,F,F,H) = fullAngle(F,H,D,F)
        & fullAngle(B,G,G,I) = fullAngle(G,I,C,G)
        & not_parallel(G,I,F,H)
        & not_collinear(B,C,D)
        & not_collinear(B,D,E)
        & not_equal(F,H)
        & not_equal(G,I)
        & not_equal(A,B)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(C,G)
        & not_equal(D,F) )
     => ( perpendicular(F,H,G,I) ) ) ).
