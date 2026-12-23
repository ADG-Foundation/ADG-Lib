%------------------------------------------------------------------------------
% File     : ar_three_triangles_angle_chasing (original name: ar_three_triangles_angle_chasing, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Ar three triangles angle chasing
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AC] = 30^\circ$; $\angle[AB,BC] = 150^\circ$; $\angle[AC,AD] = 20^\circ$;
%            $\angle[AD,AE] = 20^\circ$. Non-degeneracy: $A \neq B$, $A \neq C$, $B \neq C$, \ldots (5 in
%            all). Then $\angle[AE,BC] = 80^\circ$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry ar_three_triangles_angle_chasing
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.169 s, urr 2.624 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.176 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.4 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.148 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.343 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.338 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.290 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.3 s / 0.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            4.3 s / 0.2 s; 24 / 48 cores: 0.1 s / 0.1 s; tuned 24-strategy portfolio, 24 cores: 0.3 s.
% Syntax   : Number of points        :    5
%            Number of premises      :    9 (   4 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: a b = segment a b; c = s_angle a b c 150o, s_angle b a c 30o; d = s_angle c a
%            d 20o, on_line d c b; e = s_angle d a e 20o, on_line e c b ? aconst a e b c 4pi/9
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 all 4 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

fof(ar_three_triangles_angle_chasing,conjecture,
    ! [A,B,C,D,E] :
      ( ( fullAngle(A,B,A,C) = deg_30
        & fullAngle(A,B,B,C) = deg_150
        & fullAngle(A,C,A,D) = deg_20
        & fullAngle(A,D,A,E) = deg_20
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(A,D)
        & not_equal(A,E) )
     => ( fullAngle(A,E,B,C) = deg_80 ) ) ).
