%------------------------------------------------------------------------------
% File     : examples_complete2_006_complete_013_7_Book_00EE_11_E075-26.gex (original name: examples/complete2/006/complete_013_7_Book_00EE_11_E075-26.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_00EE_11_E075-26 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $EF = CE$; $E$ is the midpoint of $BC$; $AF \perp EF$. Non-degeneracy: $B \neq C$,
%            $C \neq E$, $B \neq F$, \ldots (6 in all). Then $\angle[AF,BF] = \angle[EF,CF]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/006/complete_013_7_Book_00EE_11_E075-26.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 3.662 s, urr 27.704 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.014 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.834 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.908 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.599 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.498 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.537 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 15.4 s / 5.9 s; tuned 24-strategy portfolio, 24 cores: 1.5 s.
% Syntax   : Number of points        :    5
%            Number of premises      :    9 (   3 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, midpoint, perpendicular, not_equal, fullAngle = ...
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b = segment a b; c = mirror c a b; d = mirror d b c; e = midpoint e c b; f =
%            on_circle f e c, on_dia f a e; g = on_line g a f ? eqangle b f a f c f e f
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 54 -> 7. Cutting
%            premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 7 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
fof(examples_complete2_006_complete_013_7_book_00ee_11_e075_26_gex_needed_axioms,conjecture,
    ! [C,A,B,F,E] :
      ( ( congruent(E,F,C,E)
        & midpoint(E,B,C)
        & perpendicular(A,F,E,F)
        & not_equal(B,C)
        & not_equal(C,E)
        & not_equal(B,F)
        & not_equal(C,F)
        & not_equal(A,F)
        & not_equal(E,F) )
     => ( fullAngle(A,F,B,F) = fullAngle(E,F,C,F) ) ) ).
