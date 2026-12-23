%------------------------------------------------------------------------------
% File     : gclc_thm_0015_Thales (original name: thm_0015_Thales.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Thales' Theorem
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_area_method.ax).
% English  : Assume that $B$, $O$, $A$ are collinear; $D$, $O$, $C$ are collinear; $DB \parallel AC$.
%            Non-degeneracy: $O$, $A$, $C$ are not collinear, $O \neq B$, $O \neq D$, \ldots (5 in all). Then
%            $\mathit{signedRatio(O,A,O,B)} = \mathit{signedRatio(O,C,O,D)}$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0015_Thales.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 1.404 s, urr memory limit (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.228 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.496 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.183 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.240 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.294 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.240 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.1 s / 0.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            16.6 s / 16.6 s; 24 / 48 cores: 1.1 s / 0.8 s; tuned 24-strategy portfolio, 24 cores: 0.6 s.
% Syntax   : Number of points        :    5
%            Number of premises      :    8 (   3 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, parallel, not_collinear, not_equal, signedRatio = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point O 20 30; point A 60 30; point C 40 50; online B O A; line a A C;
%            line c O C; parallel b' B a; intersec D c b'
%          : Translated automatically.
%          : Goal: 2026-11-14 GCLC's goal with signed ratios (signedRatio, negate) or harmonic, faithful and
%            a single atom.
%          : 2026-11-22 proved (Vampire casc, 0.1 s) with the new lemma sr_thales (signed intercept
%            theorem) of ADGlib_area_method.ax; moved from Unknown/gclc; premises 12 -> 12.
%          : Premises: 2026-11-24 ground cut (Vampire with only the axioms of its proof): all 12 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 12 -> 10.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 10 -> 8.
fof(gclc_thm_0015_thales,conjecture,
    ! [B,O,A,D,C] :
      ( ( collinear(B,O,A)
        & collinear(D,O,C)
        & parallel(D,B,A,C)
        & not_collinear(O,A,C)
        & not_equal(O,B)
        & not_equal(O,D)
        & not_equal(A,C)
        & not_equal(B,D) )
     => ( signedRatio(O,A,O,B) = signedRatio(O,C,O,D) ) ) ).
