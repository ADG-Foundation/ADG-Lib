%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_41-60_57 (original name: 6_GDD_FULL/41-60/57.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/41-60/57
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the midpoint of $AD$; $B$, $E$, $A$ are collinear; $OE = OD$; $C$, $F$, $A$
%            are collinear; $OF = OD$; $D$ is the foot of the perpendicular from $A$ to $BC$. Non-degeneracy:
%            $A$, $D$, $E$ are not collinear, $B$, $C$, $E$ are not collinear, $F \neq A$, \ldots (8 in all).
%            Then $F$, $B$, $C$, $E$ are concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/41-60/57.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 16.001 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.244 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.362 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 4.773 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.645 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.594 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.544 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.6 s / 1.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 103.5 s / 163.0 s; tuned 24-strategy portfolio, 24 cores: 13.2 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   6 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, collinear, congruent, foot, not_collinear, not_equal, concyclic
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D O E F; TRIANGLE A B C; FOOT D A B C; MIDPOINT O A D;
%            CIRCLE O D; ON_LINE E A B; ON_CIRCLE E O D; ON_LINE F A C; ON_CIRCLE F O D
%          : JGEX goal: SHOW: CYCLIC B C E F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-24 ground cut (Vampire with only the axioms of its proof): all 22 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 22 -> 14.
fof(c_6_gdd_full_41_60_57,conjecture,
    ! [O,A,D,B,E,C,F] :
      ( ( midpoint(O,A,D)
        & collinear(B,E,A)
        & congruent(O,E,O,D)
        & collinear(C,F,A)
        & congruent(O,F,O,D)
        & foot(D,A,B,C)
        & not_collinear(A,D,E)
        & not_collinear(B,C,E)
        & not_equal(F,A)
        & not_equal(B,C)
        & not_equal(B,F)
        & not_equal(O,E)
        & not_equal(E,F)
        & not_equal(C,F) )
     => ( (concyclic(F,B,C,E)) ) ) ).
