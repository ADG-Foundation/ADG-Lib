%------------------------------------------------------------------------------
% File     : ex-gao_ex160_4_e12 (original name: ex-gao/ex160/4/e12.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/4/e12
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$ is the midpoint of $CB$; $F$ is the midpoint of $DC$; $G$ is the midpoint of
%            $AD$; $H$ is the midpoint of $BA$; $G$, $I$, $E$ are collinear; $H$, $I$, $F$ are collinear.
%            Non-degeneracy: $A \neq C$, $B \neq D$, $A \neq B$, \ldots (6 in all). Order and orientation:
%            $EFH$ and $FGH$ have the same orientation; \ldots (2 in all). Then $I$ is the midpoint of $HF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/4/e12.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 69.547 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 13.936 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 6.565 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 11.704 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 4.260 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.904 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.854 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 10.6 s; tuned 24-strategy portfolio, 24 cores: 12.5 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   14 (   6 main;    6 non-degeneracy;    2 order/orientation)
%            Predicates used         : midpoint, collinear, sameOrientation, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; QUADRANGLE A B C D; MIDPOINT E C B; MIDPOINT F D C;
%            MIDPOINT G A D; MIDPOINT H B A; LINE E G; LINE F H; ON_LINE I E G; ON_LINE I F H
%          : JGEX goal: SHOW: MIDPOINT I H F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 24 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 14.
fof(ex_gao_ex160_4_e12,conjecture,
    ! [E,C,B,F,D,G,A,H,I] :
      ( ( midpoint(E,C,B)
        & midpoint(F,D,C)
        & midpoint(G,A,D)
        & midpoint(H,B,A)
        & collinear(G,I,E)
        & collinear(H,I,F)
        & sameOrientation(E,F,H,F,G,H)
        & sameOrientation(E,F,I,G,H,I)
        & not_equal(A,C)
        & not_equal(B,D)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(A,D)
        & not_equal(C,D) )
     => ( midpoint(I,H,F) ) ) ).
