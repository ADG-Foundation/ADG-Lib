%------------------------------------------------------------------------------
% File     : 7_Book_00EE_03_E041-1 (original name: 7_Book/00EE/03/E041-1.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/03/E041-1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC \perp CD$; $AC = CD$; $BC \perp CF$; $BC = CF$; $H$, $I$, $C$ are collinear; $F$,
%            $I$, $D$ are collinear; $H$ is the foot of the perpendicular from $C$ to $AB$; $J$ is the foot of
%            the perpendicular from $D$ to $CH$; $K$ is the foot of the perpendicular from $F$ to $CH$.
%            Non-degeneracy: $H \neq A$, $J \neq C$, $K \neq C$, \ldots (14 in all). Then $DI = IF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/03/E041-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 20.391 s, urr 53.409 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 12.920 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 23.317 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 17.061 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 4.568 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.965 s (2026-12-05, after removing an unused quantified point).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.026 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.0 s / 1.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    9
%            Number of premises      :   23 (   9 main;   14 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, foot, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I J K; TRIANGLE A B C; SQUARE A C D E; SQUARE B C F G;
%            LINE D F; FOOT H C A B; ON_LINE I C H; ON_LINE I D F; FOOT J D C H; FOOT K F C H
%          : JGEX goal: SHOW: EQDISTANCE D I I F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation premises from the diagram: sameOrientation facts that Newclid's
%            proof checks numerically (sameclock), and those JGEX's GDD prover reads off its drawing in
%            triangle congruence/similarity steps; each holds in JGEX's drawing.
%          : Reduced: 2026-11-13 premises cut to those used in Vampire's proofs of Newclid's proof steps
%            (chain) plus Newclid's dependencies: 232 -> 36 (sameOrientation premises kept: 3)
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 36 -> 34.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 34 -> 30.
%          : 2026-12-05: point E, no longer occurring after the premise cut, removed from the quantifier.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 30 -> 23.
fof(c_7_book_00ee_03_e041_1,conjecture,
    ! [A,C,D,B,F,H,I,J,K] :
      ( ( perpendicular(A,C,C,D)
        & congruent(A,C,C,D)
        & perpendicular(B,C,C,F)
        & congruent(B,C,C,F)
        & collinear(H,I,C)
        & collinear(F,I,D)
        & foot(H,C,A,B)
        & foot(J,D,C,H)
        & foot(K,F,C,H)
        & not_equal(H,A)
        & not_equal(J,C)
        & not_equal(K,C)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(B,H)
        & not_equal(C,D)
        & not_equal(C,F)
        & not_equal(C,H)
        & not_equal(D,J)
        & not_equal(F,K)
        & not_equal(I,J)
        & not_equal(I,K) )
     => ( congruent(D,I,I,F) ) ) ).
