%------------------------------------------------------------------------------
% File     : 7_Book_00EE_01_E022-10 (original name: 7_Book/00EE/01/E022-10.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/01/E022-10
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC = AB$; $AD = AB$; $AE = AB$; $E$, $F$, $C$ are collinear; $D$, $F$, $B$ are
%            collinear; $G$ is the circumcenter of $EFB$; $FH \perp FG$. Non-degeneracy: $B$, $E$, $F$ are not
%            collinear, $C$, $D$, $E$ are not collinear, $A \neq C$, \ldots (7 in all). Then
%            $HF \parallel CD$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/01/E022-10.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 2.293 s, urr 96.89 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.752 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.011 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.195 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.594 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.542 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.542 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.9 s / 1.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            57.6 s / 57.6 s; 24 / 48 cores: 6.4 s / 3.2 s; tuned 24-strategy portfolio, 24 cores: 2.6 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   14 (   7 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, circumcenter, perpendicular, not_collinear, not_equal,
%                                      parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; CIRCLE A B; ON_CIRCLE C A B; ON_CIRCLE D A B;
%            ON_CIRCLE E A B; ON_LINE F C E; ON_LINE F B D; CIRCUMCENTER G E F B; ON_TLINE F H F G
%          : JGEX goal: SHOW: PARALLEL H F C D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 23 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 23 -> 21.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 21 -> 13.
fof(c_7_book_00ee_01_e022_10,conjecture,
    ! [A,C,B,D,E,F,G,H] :
      ( ( congruent(A,C,A,B)
        & congruent(A,D,A,B)
        & congruent(A,E,A,B)
        & collinear(E,F,C)
        & collinear(D,F,B)
        & circumcenter(G,E,F,B)
        & perpendicular(F,H,F,G)
        & not_collinear(B,E,F)
        & not_collinear(C,D,E)
        & not_equal(A,C)
        & not_equal(B,D)
        & not_equal(F,G)
        & not_equal(F,H)
        & not_equal(C,D) )
     => ( parallel(H,F,C,D) ) ) ).
