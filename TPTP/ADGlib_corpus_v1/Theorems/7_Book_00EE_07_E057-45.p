%------------------------------------------------------------------------------
% File     : 7_Book_00EE_07_E057-45 (original name: 7_Book/00EE/07/E057-45.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/07/E057-45
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA = CB$; $CA = AB$; $EA = ED$; $EA = AD$. Order and orientation: $CAB$ and $AED$
%            have the same orientation; \ldots (2 in all). Then $CD = BE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/07/E057-45.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 44.784 s, urr 140.911 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 20.753 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 22.807 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 8.939 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.722 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 7.322 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 7.460 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.3 s / 0.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 184.6 s / 123.6 s; tuned 24-strategy portfolio, 24 cores: 22.5 s.
% Syntax   : Number of points        :    5
%            Number of premises      :    6 (   4 main;    0 non-degeneracy;    2 order/orientation)
%            Predicates used         : congruent, sameOrientation
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E; EQ_TRIANGLE C A B; EQ_TRIANGLE E A D; LINE C D; LINE E B
%          : JGEX goal: SHOW: EQDISTANCE C D B E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Fixed: 2026-11-12 added sameOrientation(C,A,B,A,E,D): triangles CAB and AED have the same
%            orientation (JGEX takes it from its drawing); without it the goal is false in some diagram
%            (numerical check, conj_check_1111)
%          : Added: 2026-11-13 orientation premises from the diagram: sameOrientation facts that Newclid's
%            proof checks numerically (sameclock), and those JGEX's GDD prover reads off its drawing in
%            triangle congruence/similarity steps; each holds in JGEX's drawing.
%          : Reduced: 2026-11-13 premises cut to those used in Vampire's proofs of Newclid's proof steps
%            (chain) plus Newclid's dependencies: 26 -> 14 (sameOrientation premises kept: 2)
%          : Rerun: 2026-11-17 all 14 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 14 -> 6.
fof(c_7_book_00ee_07_e057_45,conjecture,
    ! [C,A,B,E,D] :
      ( ( congruent(C,A,C,B)
        & congruent(C,A,A,B)
        & congruent(E,A,E,D)
        & congruent(E,A,A,D)
        & sameOrientation(C,A,B,A,E,D)
        & sameOrientation(A,B,E,A,C,D) )
     => ( congruent(C,D,B,E) ) ) ).
