%------------------------------------------------------------------------------
% File     : 7_Book_00EE_06_E051-31 (original name: 7_Book/00EE/06/E051-31.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/06/E051-31
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \parallel CD$; $AD \parallel BC$; $AB = CD$; $AD = BC$; $EA = EB$; $EA = AB$;
%            $FB = FC$; $FB = BC$. Non-degeneracy: $A \neq B$, $A \neq D$, $B \neq C$, \ldots (4 in all).
%            Order and orientation: $EAB$ and $FBC$ have the same orientation; \ldots (3 in all). Then
%            $DE = DF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/06/E051-31.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 84.699 s, urr 122.286 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 38.488 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 36.696 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 99.917 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 36.335 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 38.111 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 18.186 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 4.7 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   15 (   8 main;    4 non-degeneracy;    3 order/orientation)
%            Predicates used         : parallel, congruent, sameOrientation, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; PARALLELOGRAM A B C D; EQ_TRIANGLE E A B;
%            EQ_TRIANGLE F B C; LINE D E; LINE D F; LINE F E
%          : JGEX goal: SHOW: EQDISTANCE D E D F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation premises from the diagram: sameOrientation facts that Newclid's
%            proof checks numerically (sameclock), and those JGEX's GDD prover reads off its drawing in
%            triangle congruence/similarity steps; each holds in JGEX's drawing.
%          : Reduced: 2026-11-13 premises cut to those used in Vampire's proofs of Newclid's proof steps
%            (chain) plus Newclid's dependencies: 47 -> 22 (sameOrientation premises kept: 3)
%          : Rerun: 2026-11-17 all 22 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 22 -> 15.
fof(c_7_book_00ee_06_e051_31,conjecture,
    ! [A,B,C,D,E,F] :
      ( ( parallel(A,B,C,D)
        & parallel(A,D,B,C)
        & congruent(A,B,C,D)
        & congruent(A,D,B,C)
        & congruent(E,A,E,B)
        & congruent(E,A,A,B)
        & congruent(F,B,F,C)
        & congruent(F,B,B,C)
        & sameOrientation(E,A,B,F,B,C)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(C,D)
        & sameOrientation(A,D,E,B,F,E)
        & sameOrientation(B,E,F,C,D,F) )
     => ( congruent(D,E,D,F) ) ) ).
