%------------------------------------------------------------------------------
% File     : 7_Book_00EE_02_E023-15 (original name: 7_Book/00EE/02/E023-15.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/02/E023-15
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$, $E$, $A$ are collinear; $EG \parallel AB$; $EF \parallel AD$; $D$, $F$, $C$ are
%            collinear; $C$, $G$, $B$ are collinear. Non-degeneracy: $C$, $E$, $F$ are not collinear, $C$,
%            $E$, $G$ are not collinear, $A \neq B$, \ldots (9 in all). Order and orientation: $BCD$ and $CFG$
%            have the same orientation. Then $BD \parallel GF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/02/E023-15.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 189.681 s, urr 373.996 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 58.352 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 95.99 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 252.404 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 61.800 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 60.941 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 60.940 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 36.9 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   15 (   5 main;    9 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, parallel, sameOrientation, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; QUADRANGLE A B C D; ON_LINE E A C; ON_PLINE E G A B;
%            ON_PLINE E F A D; ON_LINE F C D; ON_LINE G B C
%          : JGEX goal: SHOW: PARALLEL B D G F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 61 -> 23; proved
%            again with the full ADGlib (225.710 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 23 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 13.
fof(c_7_book_00ee_02_e023_15,conjecture,
    ! [C,E,A,G,B,F,D] :
      ( ( collinear(C,E,A)
        & parallel(E,G,A,B)
        & parallel(E,F,A,D)
        & collinear(D,F,C)
        & collinear(C,G,B)
        & sameOrientation(B,C,D,C,F,G)
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(B,D)
        & not_equal(G,F) )
     => ( parallel(B,D,G,F) ) ) ).
