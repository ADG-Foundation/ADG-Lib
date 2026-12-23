%------------------------------------------------------------------------------
% File     : 7_Book_00EE_10_E072-8 (original name: 7_Book/00EE/10/E072-8.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/10/E072-8
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AD] = \angle[AD,AC]$; $C$, $D$, $B$ are collinear; $FA = FD$; $C$, $F$,
%            $B$ are collinear. Non-degeneracy: $A \neq D$, $A \neq F$, $B \neq C$, \ldots (6 in all). Then
%            $\angle[AB,AF] = \angle[CF,CA]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/10/E072-8.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.203 s, urr 0.662 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.453 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.216 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.302 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.395 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.343 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.394 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.4 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            5.1 s / 5.1 s; 24 / 48 cores: 0.4 s / 0.2 s; tuned 24-strategy portfolio, 24 cores: 0.3 s.
% Syntax   : Number of points        :    5
%            Number of premises      :   10 (   4 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., collinear, congruent, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; TRIANGLE A B C; ANGLE_BISECTOR D B A C; ON_LINE D B C;
%            ON_BLINE E A D; ON_BLINE F A D; ON_LINE E A D; ON_LINE F B C; LINE A F
%          : JGEX goal: SHOW: EQANGLE B A F A C F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 12 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 12 -> 11.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 11 -> 8.
fof(c_7_book_00ee_10_e072_8,conjecture,
    ! [A,B,D,C,F] :
      ( ( fullAngle(A,B,A,D) = fullAngle(A,D,A,C)
        & collinear(C,D,B)
        & congruent(F,A,F,D)
        & collinear(C,F,B)
        & not_equal(A,D)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(C,F)
        & not_equal(A,B)
        & not_equal(A,C) )
     => ( fullAngle(A,B,A,F) = fullAngle(C,F,C,A) ) ) ).
