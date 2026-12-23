%------------------------------------------------------------------------------
% File     : ex-gao_ex160_002 (original name: ex-gao/ex160/002.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/002
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the midpoint of $CB$; $E$ is the midpoint of $CA$; $F$ is the midpoint of
%            $BA$; $G$ is the circumcenter of $ABC$; $H$ is the circumcenter of $FDE$. Non-degeneracy: $A$,
%            $B$, $C$ are not collinear, $D$, $E$, $F$ are not collinear, $A \neq G$, \ldots (4 in all). Then
%            $AG \parallel HD$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/002.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.574 s, urr 1.648 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.299 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.359 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.327 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.406 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.394 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.394 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.3 s / 2.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            89.2 s / 89.1 s; 24 / 48 cores: 3.3 s / 1.3 s; tuned 24-strategy portfolio, 24 cores: 7.4 s.
% Syntax   : Number of points        :    8
%            Number of premises      :    9 (   5 main;    4 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, circumcenter, not_collinear, parallel, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; TRIANGLE A B C; MIDPOINT D C B; MIDPOINT E C A;
%            MIDPOINT F B A; TRIANGLE F E D; CIRCUMCENTER G A B C; CIRCUMCENTER H F D E; LINE D H; LINE G A
%          : JGEX goal: SHOW: PARALLEL A G H D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 14 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 14 -> 7.
fof(ex_gao_ex160_002,conjecture,
    ! [D,C,B,E,A,F,G,H] :
      ( ( midpoint(D,C,B)
        & midpoint(E,C,A)
        & midpoint(F,B,A)
        & circumcenter(G,A,B,C)
        & circumcenter(H,F,D,E)
        & not_collinear(A,B,C)
        & not_collinear(D,E,F)
        & not_equal(A,G)
        & not_equal(H,D) )
     => ( parallel(A,G,H,D) ) ) ).
