%------------------------------------------------------------------------------
% File     : 7_Book_00EE_01_E022-11 (original name: 7_Book/00EE/01/E022-11.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/01/E022-11
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the circumcenter of $ABC$; $CE \perp CD$; $BE \perp BD$; $FD \perp AB$; $F$,
%            $G$, $D$ are collinear; $C$, $G$, $A$ are collinear. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $B$, $D$, $E$ are not collinear, $D$, $E$, $G$ are not collinear, \ldots (11 in all).
%            Then $GE \parallel AB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/01/E022-11.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 46.134 s, urr 33.92 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 6.248 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 6.073 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 6.199 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 4.816 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.242 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.139 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 63.8 s / 36.5 s; tuned 24-strategy portfolio, 24 cores: 6.8 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   17 (   6 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, perpendicular, collinear, not_collinear, not_equal,
%                                      parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRIANGLE A B C; CIRCUMCENTER D A B C; ON_TLINE C E C D;
%            ON_TLINE B E B D; FOOT F D A B; ON_LINE G D F; ON_LINE G A C
%          : JGEX goal: SHOW: PARALLEL G E A B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 22 -> 21.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 21 -> 15.
fof(c_7_book_00ee_01_e022_11,conjecture,
    ! [D,A,B,C,E,F,G] :
      ( ( circumcenter(D,A,B,C)
        & perpendicular(C,E,C,D)
        & perpendicular(B,E,B,D)
        & perpendicular(F,D,A,B)
        & collinear(F,G,D)
        & collinear(C,G,A)
        & not_collinear(A,B,C)
        & not_collinear(B,D,E)
        & not_collinear(D,E,G)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,G)
        & not_equal(D,F)
        & not_equal(A,B)
        & not_equal(B,E)
        & not_equal(G,E) )
     => ( parallel(G,E,A,B) ) ) ).
