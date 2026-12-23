%------------------------------------------------------------------------------
% File     : gclc_thm_0970_Simpson (original name: thm_0970_Simpson.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Simson's Theorem
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $OB = OA$; $OC = OA$; $OD = OA$; $E$ is the foot of the perpendicular from $D$ to
%            $BC$; $F$ is the foot of the perpendicular from $D$ to $AC$; $G$ is the foot of the perpendicular
%            from $D$ to $AB$. Non-degeneracy: $A$, $D$, $F$ are not collinear, $B$, $D$, $E$ are not
%            collinear, $B \neq C$, \ldots (11 in all). Then $E$, $F$, $G$ are collinear.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0970_Simpson.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 20.673 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 9.895 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 10 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 13.913 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.043 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.245 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.251 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 12.9 s / 8.2 s; tuned 24-strategy portfolio, 24 cores: 13.4 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   17 (   6 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, foot, not_collinear, not_equal, collinear
%
% Comments : Moved from Unknown/vampire_proved_in_parts on 2026-11-21 (proved as a whole).
%          : Source: GCLC.
%          : GCLC constructions: point A 20 50; point O 55 50; circle k O A; oncircle B O A; oncircle C O A;
%            oncircle D O A; line ab A B; line bc B C; line ac A C; foot E D bc; foot F D ac; foot G D ab;
%            line efg E F
%          : Translated automatically.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 86 -> 30. Cutting premises makes the conjecture stronger.
%          : Premises: 2026-11-21 cut to those the Vampire proof of the whole conjecture uses: 30 -> 25.
%          : Axioms used (2026-11-21 proof): cyc_of_circ, collinear_on, cyc_perm_1, cong_length,
%            diff_perm, foot_def, full_angle_lines_rot, full_angle_lines_rot_rot, ang_self,
%            ang_swap_means, len_perm, line_on, line_sym, line_unique, ncoll4_of_acd,
%            on_collinear, perpendicular_dirn, dir_of_eq_angle,
%            r03_arc_determines_internal_angles_3, r03_arc_determines_internal_angles_4,
%            r04_congruent_angles_are_in_a_cyclic, coll_of_dir, r73_definition_of_circle,
%            rot_rot, ncoll_perm_1, ncoll_perm_2
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 25 -> 17.
fof(gclc_thm_0970_simpson,conjecture,
    ! [O,B,A,C,D,E,F,G] :
      ( ( congruent(O,B,O,A)
        & congruent(O,C,O,A)
        & congruent(O,D,O,A)
        & foot(E,D,B,C)
        & foot(F,D,A,C)
        & foot(G,D,A,B)
        & not_collinear(A,D,F)
        & not_collinear(B,D,E)
        & not_equal(B,C)
        & not_equal(A,C)
        & not_equal(A,B)
        & not_equal(A,O)
        & not_equal(A,G)
        & not_equal(B,G)
        & not_equal(D,G)
        & not_equal(E,G)
        & not_equal(F,G) )
     => ( collinear(E,F,G) ) ) ).
