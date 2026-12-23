%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_61-80_63f (original name: 6_GDD_FULL/61-80/63f.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/61-80/63f
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$, $D$, $B$ are collinear; $E$ is the circumcenter of $ADC$; $F$ is the
%            circumcenter of $ADB$; $G$ is the circumcenter of $BAC$. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $D$ are not collinear, $A$, $C$, $D$ are not collinear, \ldots (6 in all).
%            Then $E$, $A$, $F$, $G$ are concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/61-80/63f.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 23.089 s, urr 23.813 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 7.008 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 7.098 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 7.034 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.633 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.685 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.774 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.2 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 13.1 s / 7.5 s; tuned 24-strategy portfolio, 24 cores: 5.8 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   10 (   4 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, circumcenter, not_collinear, not_equal, concyclic
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; LINE B C; ON_LINE D B C; CIRCLE E A D C; CIRCLE F A D B;
%            CIRCLE G B A C
%          : JGEX goal: SHOW: CYCLIC A F G E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 premises cut 25 -> 24.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 24 -> 22.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 22 -> 10.
fof(c_6_gdd_full_61_80_63f,conjecture,
    ! [C,D,B,E,A,F,G] :
      ( ( collinear(C,D,B)
        & circumcenter(E,A,D,C)
        & circumcenter(F,A,D,B)
        & circumcenter(G,B,A,C)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,C,D)
        & not_collinear(A,F,G)
        & not_equal(E,F)
        & not_equal(E,G) )
     => ( concyclic(E,A,F,G) ) ) ).
