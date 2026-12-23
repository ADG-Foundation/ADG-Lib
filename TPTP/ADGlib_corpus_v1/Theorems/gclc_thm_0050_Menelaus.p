%------------------------------------------------------------------------------
% File     : gclc_thm_0050_Menelaus (original name: thm_0050_Menelaus.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Menelaus's Theorem
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_area_method.ax, ADGlib_constants.ax).
% English  : Assume that $D$, $B$, $C$ are collinear; $E$, $A$, $C$ are collinear; $F$, $A$, $B$ are
%            collinear; $F$, $D$, $E$ are collinear. Non-degeneracy: $A$, $D$, $E$ are not collinear, $B$,
%            $D$, $E$ are not collinear, $C$, $D$, $E$ are not collinear, \ldots (5 in all). Then
%            $\mathit{times(times(signedRatio(A,F,F,B),signedRatio(B,D,D,C)),signedRatio(C,E,E,A))} = \mathit{negate(one)}$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0050_Menelaus.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 76.123 s, urr 5.032 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 378.713 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 398.022 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 92.32 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.456 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 28.709 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 28.900 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            22.8 s / 99.6 s; 24 / 48 cores: 1.5 s / 1.8 s; tuned 24-strategy portfolio, 24 cores: 0.8 s.
% Syntax   : Number of points        :    6
%            Number of premises      :    9 (   4 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, not_collinear, not_equal, times = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 30 20; point B 60 20; point C 40 50; line c A B; online D B C;
%            online E A C; line p D E; intersec F c p
%          : Translated automatically.
%          : Goal: 2026-11-14 GCLC's goal with signed ratios (signedRatio, negate) or harmonic, faithful and
%            a single atom.
%          : 2026-11-23 proved in parts (the steps of a hand-reconstructed area-method proof) and as a whole with
%            only the needed axioms (see _needed_axioms); not proved with ADGlib + ADGlib_area_method (casc, 600
%            s); moved from Unknown/gclc; premises cut via the step proofs: 35 -> 14.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 24.362 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 18 axioms used) 14 -> 14.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 14 -> 9.
fof(gclc_thm_0050_menelaus,conjecture,
    ! [D,B,C,E,A,F] :
      ( ( collinear(D,B,C)
        & collinear(E,A,C)
        & collinear(F,A,B)
        & collinear(F,D,E)
        & not_collinear(A,D,E)
        & not_collinear(B,D,E)
        & not_collinear(C,D,E)
        & not_equal(A,F)
        & not_equal(B,F) )
     => ( times(times(signedRatio(A,F,F,B),signedRatio(B,D,D,C)),signedRatio(C,E,E,A)) = negate(one) ) ) ).
