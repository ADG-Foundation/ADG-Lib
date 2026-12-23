%------------------------------------------------------------------------------
% File     : rconst_lconst_check (original name: rconst_lconst_check, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Rconst lconst check
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB = 12$; $\frac{AB}{CD} = \frac{3}{4}$. Then $CD = 16$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry rconst_lconst_check
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.218 s, urr 0.446 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.230 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.285 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.137 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.241 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.293 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.241 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.3 s / 0.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            0.1 s / 0.1 s; 24 / 48 cores: 0.1 s / 0.1 s; tuned 24-strategy portfolio, 24 cores: 0.1 s.
% Syntax   : Number of points        :    4
%            Number of premises      :    2 (   2 main;    0 non-degeneracy;    0 order/orientation)
%            Predicates used         : length = ..., ratio = ...
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: a = free a; b = lconst b a 12; c = free c; d = rconst a b c d 3/4 ? lconst c d
%            16
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Reduced: 2026-11-12 dropped 8 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 all 4 premises are used by Vampire's proof with the full ADGlib.
%          : Rerun: 2026-11-17 all 4 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 4 -> 3.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 3 -> 2.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(rconst_lconst_check,conjecture,
    ! [A,B,C,D] :
      ( ( length(A,B) = l_12_1
         & ratio(length(A,B),length(C,D)) = r_3_4
        )
     => ( length(C,D) = l_16_1 ) ) ).
