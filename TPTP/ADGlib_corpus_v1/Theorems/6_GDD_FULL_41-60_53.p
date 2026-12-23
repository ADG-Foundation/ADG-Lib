%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_41-60_53 (original name: 6_GDD_FULL/41-60/53.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/41-60/53
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $OB = OA$; $BE \perp OB$; $AD \perp OA$; $B$, $C$, $A$ are collinear; $CE \perp OC$;
%            $E$, $D$, $C$ are collinear. Non-degeneracy: $O$, $C$, $D$ are not collinear, $C \neq A$,
%            $O \neq A$, \ldots (9 in all). Then $OE = OD$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/41-60/53.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 17.182 s, urr 32.448 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.014 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.01 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.172 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.154 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.152 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.113 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 27.8 s / 15.1 s; tuned 24-strategy portfolio, 24 cores: 11.4 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   15 (   6 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, perpendicular, collinear, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT O A B C E D; CIRCLE O A; ON_CIRCLE B O A; LINE A B; LINE B O;
%            ON_TLINE B E O B; LINE O A; ON_TLINE A D O A; ON_LINE C A B; LINE O C; ON_TLINE C E O C;
%            ON_LINE D C E
%          : JGEX goal: SHOW: EQDISTANCE O E O D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 20 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 20 -> 19.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 19 -> 18.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 18 -> 14.
fof(c_6_gdd_full_41_60_53,conjecture,
    ! [O,B,A,E,D,C] :
      ( ( congruent(O,B,O,A)
        & perpendicular(B,E,O,B)
        & perpendicular(A,D,O,A)
        & collinear(B,C,A)
        & perpendicular(C,E,O,C)
        & collinear(E,D,C)
        & not_collinear(O,C,D)
        & not_equal(C,A)
        & not_equal(O,A)
        & not_equal(O,B)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(C,E)
        & not_equal(O,C) )
     => ( congruent(O,E,O,D) ) ) ).
