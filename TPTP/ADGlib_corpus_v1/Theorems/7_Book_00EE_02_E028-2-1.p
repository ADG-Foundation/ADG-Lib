%------------------------------------------------------------------------------
% File     : 7_Book_00EE_02_E028-2-1 (original name: 7_Book/00EE/02/E028-2-1.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/02/E028-2-1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CE \parallel AD$; $CA \perp AD$; $CA = AD$; $CA \parallel DE$; $CB \parallel FG$;
%            $CG \parallel BF$; $CB \perp BF$; $CB = BF$; $H$ is the midpoint of $AE$; $I$ is the midpoint of
%            $BG$; $J$ is the midpoint of $AB$. Non-degeneracy: $A \neq B$, $A \neq C$, $B \neq C$, \ldots (11
%            in all). Order and orientation: $ACG$ and $BEC$ have the same orientation. Then $HJ \perp JI$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/02/E028-2-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 15.898 s, urr 2.055 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 7.091 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 4.295 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 8.982 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.613 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.662 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.165 s (one run of all 548 Theorems, 2026-12-06).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library a2814fc with cgt_of_pgram moved from ADGlib_GM.ax to ADGlib.ax, 400 s, 48-core server: 1.712 s (reformulated, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.4 s / 2.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 28.5 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   23 (  11 main;   11 non-degeneracy;    1 order/orientation)
%            Predicates used         : parallel, perpendicular, congruent, midpoint, not_equal,
%                                      sameOrientation
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I J; TRIANGLE A B C; SQUARE C A D E; SQUARE C B F G;
%            MIDPOINT H A E; MIDPOINT I B G; MIDPOINT J A B; LINE H J; LINE I J
%          : JGEX goal: SHOW: PERPENDICULAR H J J I
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation premises from the diagram: sameOrientation facts that Newclid's
%            proof checks numerically (sameclock), and those JGEX's GDD prover reads off its drawing in
%            triangle congruence/similarity steps; each holds in JGEX's drawing.
%          : Reduced: 2026-11-13 premises cut to those used in Vampire's proofs of Newclid's proof steps
%            (chain) plus Newclid's dependencies: 184 -> 52 (sameOrientation premises kept: 5)
%          : Rerun: 2026-11-17 premises cut 52 -> 25.
%          : Reformulated: 2026-12-06 squares CADE and CBFG stated as parallelograms with a right angle and two equal adjacent sides: congruent(A,D,D,E), congruent(D,E,E,C), congruent(B,F,F,G), congruent(F,G,G,C) replaced by parallel(C,A,D,E), not_collinear(C,A,D), parallel(C,B,F,G), not_collinear(C,B,F); the removed premises follow from the new ones (cgt_of_pgram); conversely, the original premises imply the new ones
%            (with ncoll_of_perp): equivalent, both directions checked with Vampire. The Proved lines
%            before the last are for the earlier formulation.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 25 -> 19.
fof(c_7_book_00ee_02_e028_2_1,conjecture,
    ! [C,A,D,E,B,F,G,H,I,J] :
      ( ( parallel(C,E,A,D)
        & perpendicular(C,A,A,D)
        & congruent(C,A,A,D)
        & parallel(C,A,D,E)
        & parallel(C,B,F,G)
        & parallel(C,G,B,F)
        & perpendicular(C,B,B,F)
        & congruent(C,B,B,F)
        & midpoint(H,A,E)
        & midpoint(I,B,G)
        & midpoint(J,A,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(C,E)
        & not_equal(C,G)
        & not_equal(H,J)
        & not_equal(I,J)
        & sameOrientation(A,C,G,B,E,C)
        & not_equal(A,D)
        & not_equal(D,E)
        & not_equal(F,G)
        & not_equal(B,F) )
     => ( perpendicular(H,J,J,I) ) ) ).
