%------------------------------------------------------------------------------
% File     : gclc_thm_0930_NinePointsCircleExists (original name: thm_0930_NinePointsCircleExists.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Nine Points Circle
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $G$ is the midpoint of $AB$; $J$ is the midpoint of $BC$; $H$, $B$, $E$ are
%            collinear; $K$ is the midpoint of $AH$; $M$ is the midpoint of $CH$; $O$, $K$, $J$ are collinear;
%            $O$, $G$, $M$ are collinear; $E$ is the foot of the perpendicular from $B$ to $AC$.
%            Non-degeneracy: $G$, $K$, $O$ are not collinear, $J$, $K$, $M$ are not collinear, $B \neq C$,
%            \ldots (10 in all). Then $OG = OK$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0930_NinePointsCircleExists.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 2.628 s (2026-11-25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 4.711 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 2.719 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 4.75 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.308 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.206 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.205 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.2 s / 1.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 145.8 s / 41.7 s; tuned 24-strategy portfolio, 24 cores: 9.3 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   18 (   8 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, collinear, foot, not_collinear, not_equal, congruent
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 20; point B 90 20; point C 80 100; line ab A B; line ac A C;
%            line bc B C; foot D A bc; foot E B ac; foot F C ab; midpoint G A B; midpoint J B C;
%            midpoint I C A; line ad A D; line be B E; intersec H ad be; midpoint K A H; midpoint L B H;
%            midpoint M C H; line kj K J; line gm G M; intersec O kj gm; circle k O G
%          : Translated automatically.
%          : 2026-11-25 proved as a whole (Vampire casc, 48 cores, full library, 575.527 s on a 48-core server);
%            premises: ground cut (points as constants, each premise a hypothesis) 441 -> 24. Cutting premises
%            makes the conjecture stronger.
%          : 2026-11-25 the ground-cut conjecture (24 premises) proved as a whole on the same server in 2.628 s;
%            moved from Unknown/gclc.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 24 -> 23.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 18.
fof(gclc_thm_0930_ninepointscircleexists,conjecture,
    ! [G,A,B,J,C,H,E,K,M,O] :
      ( ( midpoint(G,A,B)
        & midpoint(J,B,C)
        & collinear(H,B,E)
        & midpoint(K,A,H)
        & midpoint(M,C,H)
        & collinear(O,K,J)
        & collinear(O,G,M)
        & foot(E,B,A,C)
        & not_collinear(G,K,O)
        & not_collinear(J,K,M)
        & not_equal(B,C)
        & not_equal(A,C)
        & not_equal(A,B)
        & not_equal(B,E)
        & not_equal(A,H)
        & not_equal(B,H)
        & not_equal(C,H)
        & not_equal(G,J) )
     => ( congruent(O,G,O,K) ) ) ).
