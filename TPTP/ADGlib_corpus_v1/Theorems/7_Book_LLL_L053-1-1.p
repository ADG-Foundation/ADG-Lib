%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L053-1-1 (original name: 7_Book/LLL/L053-1-1.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L053-1-1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[BD,BC] = \angle[BC,BA]$; $\angle[AD,AC] = \angle[AC,AB]$; $E$ is the foot of
%            the perpendicular from $D$ to $BC$; $F$ is the foot of the perpendicular from $D$ to $AC$.
%            Non-degeneracy: $A$, $B$, $D$ are not collinear, $C$, $E$, $F$ are not collinear, $A \neq C$,
%            \ldots (10 in all). Then $EF \parallel AB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L053-1-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 10.946 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 25.806 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 35.546 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 13.016 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.967 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.866 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.019 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 79.4 s / 32.0 s; tuned 24-strategy portfolio, 24 cores: 5.3 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   14 (   4 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., foot, not_collinear, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; ON_ALINE D B C C B A; ON_ALINE D A C C A B;
%            FOOT E D B C; FOOT F D A C; ON_LINE G A B; ON_LINE G D E; ON_LINE H A B; ON_LINE H D F
%          : JGEX goal: SHOW: PARALLEL E F A B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 84 -> 24; proved
%            again with the full ADGlib (17.398 s). Cutting premises makes the conjecture stronger.
%          : 2026-11-18: premises cut from 24 to 23, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 23 -> 19.
%          : Premises: 2026-12-04 other premises not used by the 24-strategy portfolio proof removed: 19 -> 17; points no longer occurring removed: G, H.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 17 -> 10.
fof(c_7_book_lll_l053_1_1,conjecture,
    ! [B,D,C,A,E,F] :
      ( ( fullAngle(B,D,B,C) = fullAngle(B,C,B,A)
        & fullAngle(A,D,A,C) = fullAngle(A,C,A,B)
        & foot(E,D,B,C)
        & foot(F,D,A,C)
        & not_collinear(A,B,D)
        & not_collinear(C,E,F)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(B,D)
        & not_equal(B,A)
        & not_equal(A,D)
        & not_equal(E,F) )
     => ( parallel(E,F,A,B) ) ) ).
