%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L096-3 (original name: 7_Book/LLL/L096-3.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L096-3
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DA = CB$; $DC \parallel AB$; $E$ is the midpoint of $CD$; $F$ is the midpoint of
%            $BA$. Non-degeneracy: $AD \nparallel BC$, $B$, $C$, $D$ are not collinear, $A \neq C$, \ldots (7
%            in all). Order and orientation: $ADE$ and $BEC$ have the same orientation. Then $AB \perp EF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L096-3.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 19.255 s, urr 5.168 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 5.524 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 5.113 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 12.536 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 4.832 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.522 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.230 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 94.7 s / 96.1 s; tuned 24-strategy portfolio, 24 cores: 7.6 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   12 (   4 main;    7 non-degeneracy;    1 order/orientation)
%            Predicates used         : congruent, parallel, midpoint, sameOrientation, not_parallel,
%                                      not_collinear, not_equal, perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; EQDISTANCE D A C B; ON_PLINE D C A B; MIDPOINT E C D;
%            MIDPOINT F B A
%          : JGEX goal: SHOW: PERPENDICULAR A B E F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 21 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 21 -> 20.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 12.
fof(c_7_book_lll_l096_3,conjecture,
    ! [D,A,C,B,E,F] :
      ( ( congruent(D,A,C,B)
        & parallel(D,C,A,B)
        & midpoint(E,C,D)
        & midpoint(F,B,A)
        & sameOrientation(A,D,E,B,E,C)
        & not_parallel(A,D,B,C)
        & not_collinear(B,C,D)
        & not_equal(A,C)
        & not_equal(E,F)
        & not_equal(C,D)
        & not_equal(A,B)
        & not_equal(A,F) )
     => ( perpendicular(A,B,E,F) ) ) ).
