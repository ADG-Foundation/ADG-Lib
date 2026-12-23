%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_81-109_84 (original name: 6_GDD_FULL/81-109/84.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/81-109/84
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the midpoint of $BA$; $E$ is the midpoint of $CB$; $F$ is the midpoint of
%            $AC$; $G$ is the circumcenter of $DEF$; $EH \perp EG$; $B$, $H$, $A$ are collinear; $H$, $I$, $E$
%            are collinear; $C$, $I$, $A$ are collinear. Non-degeneracy: $B$, $C$, $H$ are not collinear, $D$,
%            $E$, $F$ are not collinear, $A \neq B$, \ldots (9 in all). Then $I$, $B$, $H$, $C$ are concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/81-109/84.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 1.146 s, urr 0.555 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.818 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.923 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.902 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.543 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.543 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.584 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.9 s / 4.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 107.8 s / 40.8 s; tuned 24-strategy portfolio, 24 cores: 7.9 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   17 (   8 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, circumcenter, perpendicular, collinear, not_collinear,
%                                      not_equal, concyclic
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; TRIANGLE A B C; MIDPOINT D B A; MIDPOINT E C B;
%            MIDPOINT F A C; CIRCLE G D E F; LINE G E; ON_TLINE E H E G; ON_LINE H A B; ON_LINE I E H;
%            ON_LINE I A C
%          : JGEX goal: SHOW: CYCLIC B H C I
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 24 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 24 -> 22.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 22 -> 17.
fof(c_6_gdd_full_81_109_84,conjecture,
    ! [D,B,A,E,C,F,G,H,I] :
      ( ( midpoint(D,B,A)
        & midpoint(E,C,B)
        & midpoint(F,A,C)
        & circumcenter(G,D,E,F)
        & perpendicular(E,H,E,G)
        & collinear(B,H,A)
        & collinear(H,I,E)
        & collinear(C,I,A)
        & not_collinear(B,C,H)
        & not_collinear(D,E,F)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,I)
        & not_equal(C,I)
        & not_equal(E,G)
        & not_equal(E,H)
        & not_equal(H,I) )
     => ( concyclic(I,B,H,C) ) ) ).
