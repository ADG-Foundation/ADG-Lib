%------------------------------------------------------------------------------
% File     : 7_Book_00EE_05_E051-17 (original name: 7_Book/00EE/05/E051-17.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/05/E051-17
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB = BC$; $AB \parallel CD$; $AD \parallel BC$; $AB \perp BC$; $D$, $E$, $B$ are
%            collinear; $F$ is the foot of the perpendicular from $E$ to $BC$; $G$ is the foot of the
%            perpendicular from $E$ to $DC$. Non-degeneracy: $A \neq D$, $C \neq D$, $B \neq C$, \ldots (5 in
%            all). Order and orientation: $AEG$ and $DFG$ have the same orientation; \ldots (2 in all). Then
%            $AE = GF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/05/E051-17.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 179.132 s, urr 66.897 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 243.521 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 91.938 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 41.455 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 24.615 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 200.273 s (constructive form 12-06 (square/parallelogram given by its defining properties only)).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 199.257 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 185.2 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   7 main;    5 non-degeneracy;    2 order/orientation)
%            Predicates used         : congruent, parallel, perpendicular, collinear, sameOrientation,
%                                      foot, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; SQUARE A B C D; LINE D B; ON_LINE E B D; FOOT F E B C;
%            FOOT G E D C; LINE A E; LINE G F
%          : JGEX goal: SHOW: EQDISTANCE A E G F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 36 -> 30. Cutting
%            premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 30 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 30 -> 29.
%          : Premises: 2026-12-06 (agreed) the JGEX construction(s) kept in constructive form only (the translator expands them into
%            more properties than needed): SQUARE ABCD: removed congruent(C,D,D,A), congruent(A,C,B,D), perpendicular(A,C,B,D); added congruent(A,B,B,C).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 27 -> 13.
fof(c_7_book_00ee_05_e051_17_needed_axioms,conjecture,
    ! [A,B,C,D,E,G,F] :
      ( ( congruent(A,B,B,C)
        & parallel(A,B,C,D)
        & parallel(A,D,B,C)
        & perpendicular(A,B,B,C)
        & collinear(D,E,B)
        & sameOrientation(A,E,G,D,F,G)
        & sameOrientation(A,C,G,B,F,D)
        & foot(F,E,B,C)
        & foot(G,E,D,C)
        & not_equal(A,D)
        & not_equal(C,D)
        & not_equal(B,C)
        & not_equal(E,F)
        & not_equal(A,B) )
     => ( congruent(A,E,G,F) ) ) ).
