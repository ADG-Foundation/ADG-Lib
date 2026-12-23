%------------------------------------------------------------------------------
% File     : examples_complete2_unsolved2_complete_014_7_Book_00EE_08_E061-66.gex (original name: examples/complete2/unsolved2/complete_014_7_Book_00EE_08_E061-66.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_00EE_08_E061-66 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AC] = 60^\circ$; $F$, $A$, $D$ are collinear; $D$, $B$, $C$ are collinear;
%            $F$, $B$, $E$ are collinear; $AG = CG$; $BG = CG$; $AC \perp BE$; $AD \perp BC$. Non-degeneracy:
%            $A$, $F$, $G$ are not collinear, $B$, $D$, $E$ are not collinear, $C$, $F$, $G$ are not
%            collinear, \ldots (9 in all). Then $AG = AF$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/unsolved2/complete_014_7_Book_00EE_08_E061-66.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 286.034 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 31.569 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 27.042 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 31.395 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 15.327 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 8.897 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 9.010 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.0 s / 1.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 48.4 s / 173.6 s; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    7
%            Number of premises      :   17 (   8 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., collinear, congruent, perpendicular,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b = segment a b; c = s_angle b a c 60o; d = foot d a b c; e = foot e b a c;
%            g = circumcenter g b c a; f = on_line f a d, on_line f b e ? cong a f a g
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the ADGlib restricted to the 90
%            most used axioms: 64 -> 35; proved again with the 90 most used ADGlib axioms (299.956 s). Cutting
%            premises makes the conjecture stronger.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 35 -> 32.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 32 -> 16.
fof(examples_complete2_unsolved2_complete_014_7_book_00ee_08_e061_66_gex,conjecture,
    ! [A,B,C,E,F,D,G] :
      ( ( fullAngle(A,B,A,C) = deg_60
        & collinear(F,A,D)
        & collinear(D,B,C)
        & collinear(F,B,E)
        & congruent(A,G,C,G)
        & congruent(B,G,C,G)
        & perpendicular(A,C,B,E)
        & perpendicular(A,D,B,C)
        & not_collinear(A,F,G)
        & not_collinear(B,D,E)
        & not_collinear(C,F,G)
        & not_collinear(D,E,F)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(A,B) )
     => ( congruent(A,G,A,F) ) ) ).
