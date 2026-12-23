%------------------------------------------------------------------------------
% File     : gclc_thm_0060_MenelausGen (original name: thm_0060_MenelausGen.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : General Menelaus's Theorem
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_area_method.ax, ADGlib_constants.ax).
% English  : Assume that $A_1$, $A$, $B$ are collinear; $B_1$, $B$, $C$ are collinear; $C_1$, $A_1$, $B_1$ are
%            collinear; $C_1$, $C$, $D$ are collinear; $D_1$, $A_1$, $B_1$ are collinear; $D_1$, $D$, $A$ are
%            collinear. Non-degeneracy: $A$, $A_1$, $B_1$ are not collinear, $B$, $A_1$, $B_1$ are not
%            collinear, $C$, $A_1$, $B_1$ are not collinear, \ldots (8 in all). Then
%            $\mathit{times(times(times(signedRatio(A,A\_1,A\_1,B),signedRatio(B,B\_1,B\_1,C)),signedRatio(C,C\_1,C\_1,D)),signedRatio(D,D\_1,D\_1,A))} = 1$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0060_MenelausGen.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 562.327 s, urr memory limit (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 112.771 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 timeout (1000 s).
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 388.254 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: timeout.
%          : Vampire 5.0.0, portfolio 24e (24 strategies in parallel, one core and -m 3800 each), library a2814fc with the
%            2026-12-06 changes, 400 s, 48-core server: 84.504 s (winner n027; 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.8 s / 2.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 11.8 s / 6.3 s; tuned 24-strategy portfolio, 24 cores: 3.5 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   14 (   6 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, not_collinear, not_equal, times = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 20; point B 80 20; point C 70 60; point D 37 74; line ab A B;
%            line bc B C; line da D A; line cd C D; online A_1 A B; online B_1 B C; line a1b1' A_1 B_1;
%            intersec C_1 a1b1' cd; intersec D_1 a1b1' da
%          : Translated automatically.
%          : Goal: 2026-11-14 GCLC's goal with signed ratios (signedRatio, negate) or harmonic, faithful and
%            a single atom.
%          : 2026-11-23 proved in parts (the steps of a hand-reconstructed area-method proof) and as a whole with
%            only the needed axioms (see _needed_axioms); not proved with ADGlib + ADGlib_area_method (casc, 600
%            s); moved from Unknown/gclc; premises cut via the step proofs: 82 -> 18.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 47.92 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 14 axioms used) 18 -> 18.
%          : Moved: 2026-12-05 from Theorems to Unknown/vampire_proved_in_parts: not proved as a whole by the
%            24-strategy portfolio (1000 s and 400 s), nor by two other 48-strategy sets or other seeds; proved
%            in parts with the current library: the 16 facts of an earlier Vampire proof, each proved by the
%            portfolio from the premises and the earlier facts (37.0 s in all); the 25 lemmas used by these
%            steps prove the conjecture as a whole in 0.24 s.
%          : Moved: 2026-12-06 from Unknown/vampire_proved_in_parts to Theorems: proved as a whole by
%            portfolio 24e (24d without s16, s19, s23, plus n023, n027, n067) in 84.5 s.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 18 -> 14.
fof(gclc_thm_0060_menelausgen,conjecture,
    ! [A_1,A,B,B_1,C,C_1,D,D_1] :
      ( ( collinear(A_1,A,B)
        & collinear(B_1,B,C)
        & collinear(C_1,A_1,B_1)
        & collinear(C_1,C,D)
        & collinear(D_1,A_1,B_1)
        & collinear(D_1,D,A)
        & not_collinear(A,A_1,B_1)
        & not_collinear(B,A_1,B_1)
        & not_collinear(C,A_1,B_1)
        & not_collinear(D,A_1,B_1)
        & not_equal(A,D_1)
        & not_equal(C,C_1)
        & not_equal(D,C_1)
        & not_equal(D,D_1) )
     => ( times(times(times(signedRatio(A,A_1,A_1,B),signedRatio(B,B_1,B_1,C)),signedRatio(C,C_1,C_1,D)),signedRatio(D,D_1,D_1,A)) = one ) ) ).
