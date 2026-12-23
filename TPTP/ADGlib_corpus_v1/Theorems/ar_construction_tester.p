%------------------------------------------------------------------------------
% File     : ar_construction_tester (original name: ar_construction_tester, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Ar construction tester
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,BC] = 1^\circ$; $\angle[BC,CD] = 1^\circ$; $\angle[CD,DE] = 1^\circ$;
%            $\angle[DE,EF] = 1^\circ$; $\angle[EF,FG] = 1^\circ$. Non-degeneracy: $A \neq B$, $B \neq C$,
%            $C \neq D$, \ldots (6 in all). Then $\angle[AB,FG] = 5^\circ$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry ar_construction_tester
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.247 s, urr 23.315 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.130 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.176 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.252 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.294 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.293 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.291 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            0.1 s / 0.1 s; 24 / 48 cores: 0.1 s / 0.1 s; tuned 24-strategy portfolio, 24 cores: 0.2 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   11 (   5 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: a b = segment a b; c = s_angle a b c 1o; d = s_angle b c d 1o; e = s_angle c d
%            e 1o; f = s_angle d e f 1o; g = s_angle e f g 1o ? aconst a b f g 5o
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Reduced: 2026-11-12 dropped 56 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 all 5 premises are used by Vampire's proof with the full ADGlib.
%          : Rerun: 2026-11-17 all 5 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(ar_construction_tester,conjecture,
    ! [A,B,C,D,E,F,G] :
      ( ( fullAngle(A,B,B,C) = deg_1
        & fullAngle(B,C,C,D) = deg_1
        & fullAngle(C,D,D,E) = deg_1
        & fullAngle(D,E,E,F) = deg_1
        & fullAngle(E,F,F,G) = deg_1
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(D,E)
        & not_equal(E,F)
        & not_equal(F,G) )
     => ( fullAngle(A,B,F,G) = deg_5 ) ) ).
