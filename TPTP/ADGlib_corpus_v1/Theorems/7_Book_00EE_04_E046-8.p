%------------------------------------------------------------------------------
% File     : 7_Book_00EE_04_E046-8 (original name: 7_Book/00EE/04/E046-8.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/04/E046-8
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the midpoint of $CB$; $\angle[AB,AE] = \angle[AE,AC]$; $C$, $E$, $B$ are
%            collinear; $F$ is the circumcenter of $DEA$; $B$, $G$, $A$ are collinear; $FG = FA$; $C$, $H$,
%            $A$ are collinear; $FH = FA$. Non-degeneracy: $A$, $B$, $D$ are not collinear, $A$, $C$, $D$ are
%            not collinear, $A$, $D$, $E$ are not collinear, \ldots (13 in all). Then $BG = HC$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/04/E046-8.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 310.829 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 300.116 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 956.359 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 timeout (1000 s).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4 with 7 constant facts moved to unused, 1000 s, 48-core server: 64.442 s (premise-cut version, final round of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 64.572 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 64.779 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 81.9 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   21 (   8 main;   13 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, fullAngle = ..., collinear, circumcenter, congruent,
%                                      not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; TRIANGLE A B C; MIDPOINT D C B;
%            ANGLE_BISECTOR E B A C; ON_LINE E B C; CIRCLE F D E A; ON_LINE G A B; ON_CIRCLE G F A;
%            ON_LINE H A C; ON_CIRCLE H F A
%          : JGEX goal: SHOW: EQDISTANCE B G H C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-19: premises cut from 98 to 39, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 39 -> 34.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 34 -> 30.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 19 -> 18.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 30 -> 19.
fof(c_7_book_00ee_04_e046_8,conjecture,
    ! [D,C,B,A,E,F,G,H] :
      ( ( midpoint(D,C,B)
        & fullAngle(A,B,A,E) = fullAngle(A,E,A,C)
        & collinear(C,E,B)
        & circumcenter(F,D,E,A)
        & collinear(B,G,A)
        & congruent(F,G,F,A)
        & collinear(C,H,A)
        & congruent(F,H,F,A)
        & not_collinear(A,B,D)
        & not_collinear(A,C,D)
        & not_collinear(A,D,E)
        & not_collinear(A,E,G)
        & not_equal(E,B)
        & not_equal(H,A)
        & not_equal(B,C)
        & not_equal(B,G)
        & not_equal(C,E)
        & not_equal(C,H)
        & not_equal(A,B)
        & not_equal(A,E)
        & not_equal(A,C) )
     => ( congruent(B,G,H,C) ) ) ).
