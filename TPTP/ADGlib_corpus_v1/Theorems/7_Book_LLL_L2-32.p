%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L2-32 (original name: 7_Book/LLL/L2-32.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L2-32
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CB \perp BA$; $CB = BA$; $DA \perp AB$; $DA = AB$; $E$ is the midpoint of $AB$.
%            Non-degeneracy: $A \neq B$, $A \neq D$, $B \neq C$, \ldots (7 in all). Order and orientation:
%            $ACE$ and $BED$ have the same orientation. Then $\angle[BE,EC] = \angle[DE,EA]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L2-32.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 28.804 s, urr 58.395 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.485 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 17.711 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 3.617 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.151 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.043 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.085 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.3 s / 0.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 88.8 s / 20.4 s; tuned 24-strategy portfolio, 24 cores: 1.2 s.
% Syntax   : Number of points        :    5
%            Number of premises      :   13 (   5 main;    7 non-degeneracy;    1 order/orientation)
%            Predicates used         : perpendicular, congruent, midpoint, sameOrientation, not_equal, fullAngle
%                                      = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; NSQUARE C B A; PSQUARE D A B; MIDPOINT E A B;
%            FOOT F B C E; ON_LINE G A C; ON_LINE G B F; ON_LINE H A D; ON_LINE H B F
%          : JGEX goal: SHOW: EQANGLE B E E C D E E A
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 89 -> 18; proved
%            again with the full ADGlib (27.677 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 18 premises used.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 10 -> 9.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 18 -> 10.
fof(c_7_book_lll_l2_32,conjecture,
    ! [C,B,A,D,E] :
      ( ( perpendicular(C,B,B,A)
        & congruent(C,B,B,A)
        & perpendicular(D,A,A,B)
        & congruent(D,A,A,B)
        & midpoint(E,A,B)
        & sameOrientation(A,C,E,B,E,D)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(E,C)
        & not_equal(D,E)
        & not_equal(E,A) )
     => ( fullAngle(B,E,E,C) = fullAngle(D,E,E,A) ) ) ).
