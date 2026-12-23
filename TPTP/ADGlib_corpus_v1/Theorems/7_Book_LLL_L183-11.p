%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L183-11 (original name: 7_Book/LLL/L183-11.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L183-11
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$ is the midpoint of $BA$; $F$ is the midpoint of $CD$; $G$ is the midpoint of
%            $AD$; $H$ is the midpoint of $BC$; $I$ is the midpoint of $BD$; $J$ is the midpoint of $CA$; $H$,
%            $K$, $G$ are collinear; $F$, $K$, $E$ are collinear. Non-degeneracy: $B$, $C$, $D$ are not
%            collinear, $E$, $G$, $K$ are not collinear, $G$, $H$, $I$ are not collinear, \ldots (7 in all).
%            Order and orientation: $GIK$ and $HJK$ have the same orientation; \ldots (2 in all). Then $I$,
%            $J$, $K$ are collinear.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L183-11.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 206.134 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 157.625 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 276.628 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 947.703 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 100.604 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 122.194 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 107.363 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.7 s / 2.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 25.5 s.
% Syntax   : Number of points        :   11
%            Number of premises      :   17 (   8 main;    7 non-degeneracy;    2 order/orientation)
%            Predicates used         : midpoint, collinear, sameOrientation, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I J K; MIDPOINT E B A; MIDPOINT F C D; MIDPOINT G A D;
%            MIDPOINT H B C; MIDPOINT I B D; MIDPOINT J C A; ON_LINE K G H; ON_LINE K E F
%          : JGEX goal: SHOW: COLLINEAR J K I
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 227 -> 42. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 445.631 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 40 axioms used) 42 -> 41.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 18 -> 17.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 41 -> 18.
fof(c_7_book_lll_l183_11_needed_axioms,conjecture,
    ! [E,B,A,F,C,D,G,H,I,J,K] :
      ( ( midpoint(E,B,A)
        & midpoint(F,C,D)
        & midpoint(G,A,D)
        & midpoint(H,B,C)
        & midpoint(I,B,D)
        & midpoint(J,C,A)
        & collinear(H,K,G)
        & collinear(F,K,E)
        & sameOrientation(G,I,K,H,J,K)
        & sameOrientation(A,B,D,A,E,G)
        & not_collinear(B,C,D)
        & not_collinear(E,G,K)
        & not_collinear(G,H,I)
        & not_equal(A,C)
        & not_equal(B,H)
        & not_equal(F,H)
        & not_equal(G,J) )
     => ( collinear(I,J,K) ) ) ).
