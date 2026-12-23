%------------------------------------------------------------------------------
% File     : gclc_thm_0237_Example37 (original name: thm_0237_Example37.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 37 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the midpoint of $AB$; $OT = OA$; $PB \perp AB$; $PT \perp OT$; $I$, $T$, $H$
%            are collinear; $I$, $A$, $P$ are collinear; $H$ is the foot of the perpendicular from $T$ to
%            $AB$. Non-degeneracy: $B$, $T$, $P$ are not collinear, $T$, $P$, $I$ are not collinear,
%            $A \neq B$, \ldots (9 in all). Then $I$ is the midpoint of $TH$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0237_Example37.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 123.602 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 45.250 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 57.367 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 223.467 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 7.014 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 14.668 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 14.708 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 143.1 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   16 (   7 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, congruent, perpendicular, collinear, foot, not_collinear,
%                                      not_equal
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 30 50; point B 90 50; midpoint O A B; circle k O A; oncircle T O A;
%            line ab A B; perp bp B ab; line ot O T; perp tp T ot; intersec P bp tp; foot H T ab; line th T H;
%            line ap A P; intersec I th ap
%          : Translated automatically.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 57 -> 26. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 646.952 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 30 axioms used) 26 -> 23.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 15.
fof(gclc_thm_0237_example37,conjecture,
    ! [O,A,B,T,P,I,H] :
      ( ( midpoint(O,A,B)
        & congruent(O,T,O,A)
        & perpendicular(P,B,A,B)
        & perpendicular(P,T,O,T)
        & collinear(I,T,H)
        & collinear(I,A,P)
        & foot(H,T,A,B)
        & not_collinear(B,T,P)
        & not_collinear(T,P,I)
        & not_equal(A,B)
        & not_equal(T,H)
        & not_equal(A,H)
        & not_equal(B,P)
        & not_equal(O,T)
        & not_equal(H,I)
        & not_equal(P,T) )
     => ( midpoint(I,T,H) ) ) ).
