%------------------------------------------------------------------------------
% File     : 7_Book_00EE_06_E057-37 (original name: 7_Book/00EE/06/E057-37.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/06/E057-37
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DA = DB$; $DA = AB$; $EC = EA$; $EC = CA$; $CE \parallel DF$; $CE = DF$; $CF = ED$.
%            Non-degeneracy: $C \neq E$, $D \neq F$. Order and orientation: $DAB$ and $EAC$ have the same
%            orientation; \ldots (2 in all). Then $BF = FC$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/06/E057-37.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 36.636 s, urr 44.898 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 12.867 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 18.757 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 12.646 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 9.394 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.270 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.276 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 47.9 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   11 (   7 main;    2 non-degeneracy;    2 order/orientation)
%            Predicates used         : congruent, parallel, sameOrientation, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; TRIANGLE A B C; EQ_TRIANGLE D A B; EQ_TRIANGLE E C A;
%            PARALLELOGRAM C E D F; LINE F B
%          : JGEX goal: SHOW: EQDISTANCE B F F C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation premises from the diagram: sameOrientation facts that Newclid's
%            proof checks numerically (sameclock), and those JGEX's GDD prover reads off its drawing in
%            triangle congruence/similarity steps; each holds in JGEX's drawing.
%          : Reduced: 2026-11-13 premises cut to those used in Vampire's proofs of Newclid's proof steps
%            (chain) plus Newclid's dependencies: 47 -> 18 (sameOrientation premises kept: 2)
%          : Rerun: 2026-11-17 all 18 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 18 -> 11.
fof(c_7_book_00ee_06_e057_37,conjecture,
    ! [D,A,B,E,C,F] :
      ( ( congruent(D,A,D,B)
        & congruent(D,A,A,B)
        & congruent(E,C,E,A)
        & congruent(E,C,C,A)
        & parallel(C,E,D,F)
        & congruent(C,E,D,F)
        & congruent(C,F,E,D)
        & sameOrientation(D,A,B,E,A,C)
        & not_equal(C,E)
        & not_equal(D,F)
        & sameOrientation(A,D,E,B,F,D) )
     => ( congruent(B,F,F,C) ) ) ).
