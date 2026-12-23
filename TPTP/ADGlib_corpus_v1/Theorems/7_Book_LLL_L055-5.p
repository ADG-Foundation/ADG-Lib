%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L055-5 (original name: 7_Book/LLL/L055-5.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L055-5
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[BD,BC] = \angle[BC,BA]$; $\angle[AD,AC] = \angle[AC,AB]$; $E$ is the foot of
%            the perpendicular from $D$ to $BC$; $F$ is the foot of the perpendicular from $D$ to $AC$.
%            Non-degeneracy: $A$, $B$, $D$ are not collinear, $D$, $E$, $F$ are not collinear, $A \neq C$,
%            \ldots (10 in all). Then $EF \parallel AB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L055-5.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 55.986 s, urr 9.352 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 7.356 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 8.815 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 17.831 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 4.222 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.350 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.338 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 13.1 s / 8.8 s; tuned 24-strategy portfolio, 24 cores: 1.4 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   14 (   4 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., foot, not_collinear, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; ON_ALINE D B C C B A; ON_ALINE D A C C A B; FOOT E D B C;
%            FOOT F D A C
%          : JGEX goal: SHOW: PARALLEL E F A B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 18 premises used.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 18 -> 17.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 17 -> 10.
fof(c_7_book_lll_l055_5,conjecture,
    ! [B,D,C,A,E,F] :
      ( ( fullAngle(B,D,B,C) = fullAngle(B,C,B,A)
        & fullAngle(A,D,A,C) = fullAngle(A,C,A,B)
        & foot(E,D,B,C)
        & foot(F,D,A,C)
        & not_collinear(A,B,D)
        & not_collinear(D,E,F)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(B,D)
        & not_equal(B,A)
        & not_equal(A,D)
        & not_equal(E,F) )
     => ( parallel(E,F,A,B) ) ) ).
