%------------------------------------------------------------------------------
% File     : gclc_thm_0355_Example155 (original name: thm_0355_Example155.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 155 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_area_method.ax).
% English  : Assume that $\angle[AB,AI] = \angle[AI,AC]$; $I_CA \perp AI$; $C$, $I$, $D$ are collinear; $C$,
%            $I_C$, $D$ are collinear; $D$, $A$, $B$ are collinear. Non-degeneracy: $A$, $C$, $D$ are not
%            collinear, $A \neq B$, $A \neq I$, \ldots (9 in all). Order and orientation: $I$ lies strictly
%            between $C$ and $D$. Then \texttt{harmonic(C,D,I,I\_C)}.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0355_Example155.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 24.896 s, urr memory limit (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 2.460 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 2.418 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 2.794 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.495 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.595 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.547 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 11.3 s / 8.1 s; tuned 24-strategy portfolio, 24 cores: 5.7 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   15 (   5 main;    9 non-degeneracy;    1 order/orientation)
%            Predicates used         : between, fullAngle = ..., perpendicular, collinear, not_collinear,
%                                      not_equal, harmonic
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 63; point B 85 63; point C 28 98; bis sc A C B; bis sa B A C;
%            perp sa_1 A sa; line c A B; intersec I sa sc; intersec I_c sa_1 sc; intersec D sc c
%          : Translated automatically.
%          : Added: 2026-11-14 newly translated: extended (foot on / line perpendicular to a bisector, an
%            unused point coinciding with another one dropped, and the goal forms: cot = 0, products of signed
%            ratios, a constant times products of segments (squared distances), tangent addition as full
%            angles).
%          : 2026-11-23 proved (Vampire casc, ADGlib + ADGlib_area_method, limit 300 s, 7.0 s) with the area-
%            method lemmas of ADGlib_area_method.ax (signed areas, co-side theorem, guarded sign rules); moved
%            from Unknown/gclc; premises cut via the step proofs of a hand-reconstructed proof: 43 -> 19. Added
%            premise between(C,I,D), read off the GCLC drawing (GCLC constructions give no order).
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 19 -> 17.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 17 -> 14.
fof(gclc_thm_0355_example155,conjecture,
    ! [A,B,I,C,I_C,D] :
      ( ( between(C,I,D)
        & fullAngle(A,B,A,I) = fullAngle(A,I,A,C)
        & perpendicular(I_C,A,A,I)
        & collinear(C,I,D)
        & collinear(C,I_C,D)
        & collinear(D,A,B)
        & not_collinear(A,C,D)
        & not_equal(A,B)
        & not_equal(A,I)
        & not_equal(A,I_C)
        & not_equal(C,I)
        & not_equal(C,I_C)
        & not_equal(I,D)
        & not_equal(I_C,D)
        & not_equal(A,C) )
     => ( harmonic(C,D,I,I_C) ) ) ).
