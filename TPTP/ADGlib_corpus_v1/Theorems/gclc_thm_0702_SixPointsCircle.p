%------------------------------------------------------------------------------
% File     : gclc_thm_0702_SixPointsCircle (original name: thm_0702_SixPointsCircle.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Six Points Circle
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $OB_3 = OA_3$; $OB_3 = OC_3$; $A_1$ is the foot of the perpendicular from $A$ to
%            $BC$; $A_2$ is the foot of the perpendicular from $A_1$ to $AC$; $A_3$ is the foot of the
%            perpendicular from $A_1$ to $AB$; $B_1$ is the foot of the perpendicular from $B$ to $AC$; $B_2$
%            is the foot of the perpendicular from $B_1$ to $BC$; $B_3$ is the foot of the perpendicular from
%            $B_1$ to $AB$; $C_1$ is the foot of the perpendicular from $C$ to $AB$; $C_2$ is the foot of the
%            perpendicular from $C_1$ to $BC$; $C_3$ is the foot of the perpendicular from $C_1$ to $AC$.
%            Non-degeneracy: $A$, $B$, $A_1$ are not collinear, $A$, $C$, $A_1$ are not collinear, $A$, $A_1$,
%            $A_2$ are not collinear, \ldots (28 in all). Then $OC_2 = OB_3$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0702_SixPointsCircle.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: not proved as a whole (proved in parts).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 100 s, 48-core server: casc --cores 0 27.456 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 26.947 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 80.791 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 47.216 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 27.404 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 27.012 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 7.4 s / 7.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   13
%            Number of premises      :   39 (  11 main;   28 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, foot, not_collinear, not_equal
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 20; point B 90 20; point C 70 70; line ac A C; line ab A B;
%            line bc B C; foot A_1 A bc; foot B_1 B ac; foot C_1 C ab; foot C_2 C_1 bc; foot C_3 C_1 ac;
%            foot A_2 A_1 ac; foot A_3 A_1 ab; foot B_2 B_1 bc; foot B_3 B_1 ab; med p B_3 A_3; med q B_3 C_3;
%            intersec O p q
%          : Translated automatically.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 345 -> 75. Cutting premises makes the conjecture stronger.
%          : 2026-11-25 ground premise cut with the needed axioms (points as constants, each premise a
%            hypothesis): all 75 premises used.
%          : Moved: 2026-12-02 from Unknown/vampire_proved_in_parts to Theorems (proved as a whole by casc with the full point-only library).
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 75 -> 66.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 66 -> 39.
fof(gclc_thm_0702_sixpointscircle,conjecture,
    ! [O,B_3,A_3,C_3,A_1,A,B,C,A_2,B_1,B_2,C_1,C_2] :
      ( ( congruent(O,B_3,O,A_3)
        & congruent(O,B_3,O,C_3)
        & foot(A_1,A,B,C)
        & foot(A_2,A_1,A,C)
        & foot(A_3,A_1,A,B)
        & foot(B_1,B,A,C)
        & foot(B_2,B_1,B,C)
        & foot(B_3,B_1,A,B)
        & foot(C_1,C,A,B)
        & foot(C_2,C_1,B,C)
        & foot(C_3,C_1,A,C)
        & not_collinear(A,B,A_1)
        & not_collinear(A,C,A_1)
        & not_collinear(A,A_1,A_2)
        & not_collinear(B,B_1,B_3)
        & not_collinear(C,C_1,C_2)
        & not_collinear(A_1,B_1,A_2)
        & not_collinear(C_2,A_2,B_2)
        & not_collinear(C_2,A_3,B_3)
        & not_collinear(C_3,A_3,B_3)
        & not_collinear(A_2,A_3,B_2)
        & not_equal(B,C)
        & not_equal(A,C)
        & not_equal(A,B)
        & not_equal(A,B_1)
        & not_equal(A,C_1)
        & not_equal(A,A_3)
        & not_equal(B,B_2)
        & not_equal(C,C_3)
        & not_equal(A_1,C_2)
        & not_equal(A_1,A_3)
        & not_equal(A_1,B_2)
        & not_equal(B_1,B_2)
        & not_equal(C_1,C_3)
        & not_equal(C_1,A_3)
        & not_equal(C_2,C_3)
        & not_equal(C_3,A_2)
        & not_equal(C_3,O)
        & not_equal(B_2,B_3) )
     => ( congruent(O,C_2,O,B_3) ) ) ).
