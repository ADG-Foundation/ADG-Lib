%------------------------------------------------------------------------------
% File     : 7_Book_00EE_09_E071-1 (original name: 7_Book/00EE/09/E071-1.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/09/E071-1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AD] = \angle[AD,AC]$; $C$, $D$, $B$ are collinear; $B$, $E$, $A$ are
%            collinear; $AE = AC$; $EF \parallel BC$. Non-degeneracy: $C \neq E$, $A \neq B$, $B \neq C$,
%            \ldots (7 in all). Order and orientation: $ACD$ and $ADE$ have the same orientation. Then
%            $\angle[ED,EC] = \angle[EC,EF]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/09/E071-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 16.632 s, urr 2.521 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.380 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 3.365 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 3.305 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.333 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.546 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.648 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 137.5 s; tuned 24-strategy portfolio, 24 cores: 10.1 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   13 (   5 main;    7 non-degeneracy;    1 order/orientation)
%            Predicates used         : fullAngle = ..., collinear, congruent, parallel, sameOrientation,
%                                      not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; TRIANGLE A B C; ANGLE_BISECTOR D B A C; ON_LINE D B C;
%            ON_LINE E A B; EQDISTANCE A E A C; ON_PLINE E F B C; ON_LINE F A C; LINE E C; LINE E D
%          : JGEX goal: SHOW: EQANGLE D E C C E F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 all 15 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 15 -> 9.
fof(c_7_book_00ee_09_e071_1,conjecture,
    ! [A,B,D,C,E,F] :
      ( ( fullAngle(A,B,A,D) = fullAngle(A,D,A,C)
        & collinear(C,D,B)
        & collinear(B,E,A)
        & congruent(A,E,A,C)
        & parallel(E,F,B,C)
        & sameOrientation(A,C,D,A,D,E)
        & not_equal(C,E)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(A,D)
        & not_equal(A,C)
        & not_equal(E,F)
        & not_equal(E,D) )
     => ( fullAngle(E,D,E,C) = fullAngle(E,C,E,F) ) ) ).
