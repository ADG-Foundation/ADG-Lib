%------------------------------------------------------------------------------
% File     : gclc_thm_0323_Example123 (original name: thm_0323_Example123.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 123 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the midpoint of $AB$; $OD = OA$; $CB = CD$; $OC = OA$; $OP = OA$; $E$, $C$,
%            $A$ are collinear; $E$, $P$, $B$ are collinear; $F$, $A$, $D$ are collinear; $F$, $P$, $C$ are
%            collinear. Non-degeneracy: $B$, $C$, $P$ are not collinear, $P$, $E$, $F$ are not collinear,
%            $C \neq A$, \ldots (10 in all). Then $EF \perp AD$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0323_Example123.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 17.3 s, urr 29.718 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 5.172 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 22.28 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 18.374 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 4.510 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 7.677 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 8.092 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.3 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 139.6 s / not proved; tuned 24-strategy portfolio, 24 cores: 42.2 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   19 (   9 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, congruent, collinear, not_collinear, not_equal, perpendicular
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 55; point B 90 55; midpoint O A B; circle k O A; oncircle D O A;
%            med p B D; intersec2 C C1 p k; oncircle P O A; line pb P B; line ca C A; intersec E ca pb;
%            line ad A D; line pc P C; intersec F ad pc
%          : Translated automatically.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 125 -> 34. Cutting premises makes the conjecture stronger.
%          : 2026-11-18: premises cut from 34 to 32, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 32 -> 29.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 29 -> 18.
fof(gclc_thm_0323_example123,conjecture,
    ! [O,A,B,D,C,P,E,F] :
      ( ( midpoint(O,A,B)
        & congruent(O,D,O,A)
        & congruent(C,B,C,D)
        & congruent(O,C,O,A)
        & congruent(O,P,O,A)
        & collinear(E,C,A)
        & collinear(E,P,B)
        & collinear(F,A,D)
        & collinear(F,P,C)
        & not_collinear(B,C,P)
        & not_collinear(P,E,F)
        & not_equal(C,A)
        & not_equal(A,D)
        & not_equal(A,B)
        & not_equal(A,O)
        & not_equal(A,P)
        & not_equal(A,F)
        & not_equal(B,D)
        & not_equal(E,F) )
     => ( perpendicular(E,F,A,D) ) ) ).
