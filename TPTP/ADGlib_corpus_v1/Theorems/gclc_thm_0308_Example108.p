%------------------------------------------------------------------------------
% File     : gclc_thm_0308_Example108 (original name: thm_0308_Example108.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 108 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $OA = OB$; $OC = OA$; $CA = CB$; $OD = OA$; $E$, $A$, $B$ are collinear; $E$, $C$,
%            $D$ are collinear. Non-degeneracy: $A$, $C$, $D$ are not collinear, $A \neq B$, $A \neq O$,
%            \ldots (5 in all). Then $\frac{CA}{CE} = \frac{CD}{CA}$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0308_Example108.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 25.112 s (2026-11-25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 23.420 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 23.566 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 22.911 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.783 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.991 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.047 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 112.8 s / 102.3 s; tuned 24-strategy portfolio, 24 cores: 3.4 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   11 (   6 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, not_collinear, not_equal, ratio = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 30; point B 90 30; point X 25 34; line ab A B; line ax A X;
%            med c A B; intersec O c ax; intersec M c ab; circle k O A; intersec2 C C1 k c; oncircle D O A;
%            line cd C D; intersec E ab cd
%          : Translated automatically.
%          : 2026-11-25 proved as a whole (Vampire casc, 48 cores, full library, 186.044 s on a 48-core server);
%            premises: ground cut (points as constants, each premise a hypothesis) 121 -> 27. Cutting premises
%            makes the conjecture stronger.
%          : 2026-11-25 the ground-cut conjecture (27 premises) proved as a whole on the same server in 25.112 s;
%            moved from Unknown/gclc.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 27 -> 25.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 25 -> 22.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 22 -> 11.
fof(gclc_thm_0308_example108,conjecture,
    ! [O,A,B,C,D,E] :
      ( ( congruent(O,A,O,B)
        & congruent(O,C,O,A)
        & congruent(C,A,C,B)
        & congruent(O,D,O,A)
        & collinear(E,A,B)
        & collinear(E,C,D)
        & not_collinear(A,C,D)
        & not_equal(A,B)
        & not_equal(A,O)
        & not_equal(A,E)
        & not_equal(C,E) )
     => ( ratio(length(C,A),length(C,E)) = ratio(length(C,D),length(C,A)) ) ) ).
