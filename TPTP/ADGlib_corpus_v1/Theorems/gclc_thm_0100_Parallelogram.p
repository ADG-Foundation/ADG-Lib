%------------------------------------------------------------------------------
% File     : gclc_thm_0100_Parallelogram (original name: thm_0100_Parallelogram.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Parallelogram Theorem (part 1 of 2)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_area_method.ax, ADGlib_constants.ax).
% English  : Assume that $AD \parallel BC$; $CD \parallel AB$. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A \neq B$, $C \neq D$, \ldots (5 in all). Then $\mathit{signedRatio(A,B,D,C)} = 1$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0100_Parallelogram.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.126 s, urr 0.581 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.121 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.195 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.555 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.179 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.292 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.293 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.3 s / 0.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            0.4 s / 0.4 s; 24 / 48 cores: 0.1 s / 0.1 s; tuned 24-strategy portfolio, 24 cores: 0.1 s.
% Syntax   : Number of points        :    4
%            Number of premises      :    7 (   2 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, not_collinear, not_equal, signedRatio = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 20; point B 80 20; point C 103.40 55.10; line ab A B; line bc B C;
%            translate D B A C
%          : Translated automatically.
%          : Part: 1 of 2: the goal of thm_0100_Parallelogram split into single atoms
%          : Goal: 2026-11-14 GCLC's goal with signed ratios (signedRatio, negate) or harmonic, faithful and
%            a single atom.
%          : 2026-11-22: premises from the construction of the theorem text, which the GCLC file has
%            commented out (parallel p A bc; parallel q C ab; intersec D p q): AD || BC, CD || AB; GCLC's own
%            goal. The companion gclc_thm_0100_Parallelogram_translate uses the 'translate D B A C' shortcut.
%          : 2026-11-26 ground premise cut (points as constants, each premise a hypothesis): all 5 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used (2026-11-22).

fof(gclc_thm_0100_parallelogram,conjecture,
    ! [A,B,C,D] :
      ( ( parallel(A,D,B,C)
        & parallel(C,D,A,B)
        & not_collinear(A,B,C)
        & not_equal(A,B)
        & not_equal(C,D)
        & not_equal(A,D)
        & not_equal(B,C) )
     => ( signedRatio(A,B,D,C) = one ) ) ).
