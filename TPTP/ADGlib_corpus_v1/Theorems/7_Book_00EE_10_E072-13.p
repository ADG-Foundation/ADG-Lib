%------------------------------------------------------------------------------
% File     : 7_Book_00EE_10_E072-13 (original name: 7_Book/00EE/10/E072-13.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/10/E072-13
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $FB \perp DE$; $D$ is the foot of the perpendicular from $B$ to $AC$; $E$ is the foot
%            of the perpendicular from $A$ to $BC$. Non-degeneracy: $A$, $D$, $E$ are not collinear,
%            $E \neq B$, $A \neq C$, \ldots (8 in all). Then $\angle[BA,BD] = \angle[BC,BF]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/10/E072-13.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 7.507 s, urr 9.754 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.863 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 2.834 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.108 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.853 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.313 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.753 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            51.3 s / 50.5 s; 24 / 48 cores: 2.9 s / 1.8 s; tuned 24-strategy portfolio, 24 cores: 0.9 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   11 (   3 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, foot, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; TRIANGLE A B C; FOOT D B A C; FOOT E A B C; LINE D E;
%            FOOT F B D E
%          : JGEX goal: SHOW: EQANGLE A B D C B F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 4 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 all 11 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 11 -> 8.
fof(c_7_book_00ee_10_e072_13,conjecture,
    ! [F,B,D,E,A,C] :
      ( ( perpendicular(F,B,D,E)
        & foot(D,B,A,C)
        & foot(E,A,B,C)
        & not_collinear(A,D,E)
        & not_equal(E,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(F,B)
        & not_equal(D,E)
        & not_equal(B,A) )
     => ( fullAngle(B,A,B,D) = fullAngle(B,C,B,F) ) ) ).
