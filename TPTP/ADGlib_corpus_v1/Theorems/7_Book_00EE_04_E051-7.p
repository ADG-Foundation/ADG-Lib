%------------------------------------------------------------------------------
% File     : 7_Book_00EE_04_E051-7 (original name: 7_Book/00EE/04/E051-7.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/04/E051-7
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $B$, $D$, $A$ are collinear; $\angle[BC,BE] = \angle[BE,BA]$;
%            $\angle[BC,BG] = \angle[BG,BD]$; $EF \parallel AB$; $C$, $F$, $B$ are collinear; $F$, $G$, $E$
%            are collinear. Non-degeneracy: $B$, $E$, $F$ are not collinear, $B$, $F$, $G$ are not collinear,
%            $A \neq B$, \ldots (8 in all). Then $EF = FG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/04/E051-7.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.126 s, urr 5.028 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.649 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.63 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.507 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.392 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.341 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.332 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            58.1 s / 56.9 s; 24 / 48 cores: 3.7 s / 4.3 s; tuned 24-strategy portfolio, 24 cores: 3.7 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   6 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, fullAngle = ..., parallel, not_collinear, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRIANGLE A B C; ON_LINE D A B; ANGLE_BISECTOR E C B A;
%            ANGLE_BISECTOR G C B D; ON_LINE E A C; ON_PLINE E F A B; ON_LINE F B C; ON_LINE G E F
%          : JGEX goal: SHOW: EQDISTANCE E F F G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 17 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 17 -> 12.
fof(c_7_book_00ee_04_e051_7,conjecture,
    ! [B,D,A,C,E,G,F] :
      ( ( collinear(B,D,A)
        & fullAngle(B,C,B,E) = fullAngle(B,E,B,A)
        & fullAngle(B,C,B,G) = fullAngle(B,G,B,D)
        & parallel(E,F,A,B)
        & collinear(C,F,B)
        & collinear(F,G,E)
        & not_collinear(B,E,F)
        & not_collinear(B,F,G)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(E,F)
        & not_equal(B,E)
        & not_equal(B,G) )
     => ( congruent(E,F,F,G) ) ) ).
