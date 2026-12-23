%------------------------------------------------------------------------------
% File     : gclc_thm_0720_EightPointsCircleExists (original name: thm_0720_EightPointsCircleExists.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Eight Points Circle
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C_1$ is the midpoint of $CD$; $O$ is the midpoint of $A_1C_1$; $A_2$ is the foot of
%            the perpendicular from $A_1$ to $CD$. Non-degeneracy: $C \neq D$, $A_1 \neq A_2$, $C_1 \neq A_2$.
%            Then $OA_2 = OA_1$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0720_EightPointsCircleExists.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.432 s, urr 4.701 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.190 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.199 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.21 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.282 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.496 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.281 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            9.7 s / 9.6 s; 24 / 48 cores: 0.8 s / 0.6 s; tuned 24-strategy portfolio, 24 cores: 0.5 s.
% Syntax   : Number of points        :    6
%            Number of premises      :    6 (   3 main;    3 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, foot, not_equal, congruent
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 35; point C 110 35; point B 80 20; line ac A C; perp bd B ac;
%            online D bd; midpoint A_1 A B; midpoint B_1 B C; midpoint C_1 C D; midpoint D_1 D A; line cd C D;
%            line da D A; line ab A B; line bc B C; foot A_2 A_1 cd; foot B_2 B_1 da; foot C_2 C_1 ab;
%            foot D_2 D_1 bc; midpoint O A_1 C_1; circle k O A_1
%          : Translated automatically.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 356 -> 8; proved
%            again with the full ADGlib (1.872 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 8 premises used.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 8 -> 7.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 7 -> 6.
fof(gclc_thm_0720_eightpointscircleexists,conjecture,
    ! [D,C,A_1,C_1,O,A_2] :
      ( ( midpoint(C_1,C,D)
        & midpoint(O,A_1,C_1)
        & foot(A_2,A_1,C,D)
        & not_equal(C,D)
        & not_equal(A_1,A_2)
        & not_equal(C_1,A_2) )
     => ( congruent(O,A_2,O,A_1) ) ) ).
