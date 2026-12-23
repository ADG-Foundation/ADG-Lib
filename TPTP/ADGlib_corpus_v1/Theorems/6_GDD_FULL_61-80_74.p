%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_61-80_74 (original name: 6_GDD_FULL/61-80/74.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/61-80/74
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $GC \perp AB$; $G$, $D$, $C$ are collinear; $E$ is the foot of the perpendicular from
%            $D$ to $AC$; $F$ is the foot of the perpendicular from $D$ to $BC$. Non-degeneracy: $A$, $E$, $F$
%            are not collinear, $D$, $E$, $F$ are not collinear, $F \neq B$, \ldots (10 in all). Then $B$,
%            $A$, $E$, $F$ are concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/61-80/74.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 19.802 s, urr 17.98 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 4.347 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 9.609 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 4.158 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.613 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.461 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.409 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 102.3 s / 124.8 s; tuned 24-strategy portfolio, 24 cores: 5.3 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   4 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, collinear, foot, not_collinear, not_equal, concyclic
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O G D E F; TRIANGLE A B C; CIRCLE O A B C; FOOT G C A B;
%            ON_CIRCLE D O C; ON_LINE D C G; FOOT E D A C; FOOT F D B C
%          : JGEX goal: SHOW: CYCLIC A E F B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 19 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 19 -> 14.
fof(c_6_gdd_full_61_80_74,conjecture,
    ! [G,C,A,B,D,E,F] :
      ( ( perpendicular(G,C,A,B)
        & collinear(G,D,C)
        & foot(E,D,A,C)
        & foot(F,D,B,C)
        & not_collinear(A,E,F)
        & not_collinear(D,E,F)
        & not_equal(F,B)
        & not_equal(A,B)
        & not_equal(B,E)
        & not_equal(A,C)
        & not_equal(C,E)
        & not_equal(B,C)
        & not_equal(C,F)
        & not_equal(C,G) )
     => ( (concyclic(B,A,E,F)) ) ) ).
