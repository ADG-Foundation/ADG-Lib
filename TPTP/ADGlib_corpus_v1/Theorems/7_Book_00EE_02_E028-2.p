%------------------------------------------------------------------------------
% File     : 7_Book_00EE_02_E028-2 (original name: 7_Book/00EE/02/E028-2.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/02/E028-2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC \perp CD$; $AC = CD$; $BC \perp CF$; $BC = CF$. Non-degeneracy: $A \neq C$,
%            $B \neq C$, $C \neq D$, \ldots (6 in all). Order and orientation: $ACF$ and $BDC$ have the same
%            orientation. Then $DB \perp FA$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/02/E028-2.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 5.803 s, urr 5.117 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 2.641 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 2.961 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.308 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.110 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.106 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.205 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 15.8 s / 6.4 s; tuned 24-strategy portfolio, 24 cores: 2.1 s.
% Syntax   : Number of points        :    5
%            Number of premises      :   11 (   4 main;    6 non-degeneracy;    1 order/orientation)
%            Predicates used         : perpendicular, congruent, not_equal, sameOrientation
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRIANGLE A B C; SQUARE A C D E; SQUARE B C F G;
%            LINE D B; LINE A F
%          : JGEX goal: SHOW: PERPENDICULAR D B F A
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation premises from the diagram: sameOrientation facts that Newclid's
%            proof checks numerically (sameclock), and those JGEX's GDD prover reads off its drawing in
%            triangle congruence/similarity steps; each holds in JGEX's drawing.
%          : Reduced: 2026-11-13 premises cut to those used in Vampire's proofs of Newclid's proof steps
%            (chain) plus Newclid's dependencies: 73 -> 14 (sameOrientation premises kept: 1)
%          : Rerun: 2026-11-17 premises cut 14 -> 11.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 11 -> 9.
fof(c_7_book_00ee_02_e028_2,conjecture,
    ! [A,C,D,B,F] :
      ( ( perpendicular(A,C,C,D)
        & congruent(A,C,C,D)
        & perpendicular(B,C,C,F)
        & congruent(B,C,C,F)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(C,F)
        & sameOrientation(A,C,F,B,D,C)
        & not_equal(D,B)
        & not_equal(F,A) )
     => ( perpendicular(D,B,F,A) ) ) ).
