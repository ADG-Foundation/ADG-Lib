%------------------------------------------------------------------------------
% File     : test_contri_numerical (original name: test_contri_numerical, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Test contri numerical
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $HL = HM$. Order and orientation: $HLM$ and $HLM$ have the same orientation. Then
%            \texttt{congruentTrianglesOppositely(H,L,M,H,M,L)}.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry test_contri_numerical
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.236 s, urr 0.31 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.283 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.125 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.26 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.293 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.241 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.293 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.3 s / 0.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            0.2 s / 0.2 s; 24 / 48 cores: 0.1 s / 0.1 s; tuned 24-strategy portfolio, 24 cores: 0.1 s.
% Syntax   : Number of points        :    3
%            Number of premises      :    2 (   1 main;    0 non-degeneracy;    1 order/orientation)
%            Predicates used         : congruent, sameOrientation, congruentTrianglesOppositely
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: l@-0.5856131259123771_0.6781681108963162 = free l;
%            m@-0.5868782522776554_0.6803812051343027 = free m; h@-0.5865720216188368_0.6790881083995501 =
%            on_bline h l m ? contrir h l m h m l
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 all 5 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 5 -> 2.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

fof(test_contri_numerical,conjecture,
    ! [H,L,M] :
      ( ( congruent(H,L,H,M)
         & sameOrientation(H,L,M,H,L,M)
        )
     => ( congruentTrianglesOppositely(H,L,M,H,M,L) ) ) ).
