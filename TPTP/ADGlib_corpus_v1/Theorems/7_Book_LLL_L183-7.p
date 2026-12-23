%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L183-7 (original name: 7_Book/LLL/L183-7.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L183-7
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the midpoint of $CB$; $E$ is the midpoint of $AC$; $F$ is the midpoint of
%            $BA$; $GE \parallel AB$; $GF \parallel BE$. Non-degeneracy: $A \neq B$, $A \neq C$, $B \neq C$,
%            \ldots (6 in all). Order and orientation: $AFG$ and $BEF$ have the same orientation; \ldots (2 in
%            all). Then $AG = DC$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L183-7.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 37.245 s, urr 39.537 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 41.453 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 60.214 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 38.141 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 33.714 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 24.446 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 35.450 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 4.2 s / 4.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 39.0 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   13 (   5 main;    6 non-degeneracy;    2 order/orientation)
%            Predicates used         : midpoint, parallel, sameOrientation, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; MIDPOINT D C B; MIDPOINT E A C; MIDPOINT F B A;
%            ON_PLINE G E A B; ON_PLINE G F B E
%          : JGEX goal: SHOW: EQDISTANCE A G D C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 38 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 23 -> 22; proved
%            again with the full ADGlib (21.484 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 22 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 22 -> 21.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 21 -> 20.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 13.
fof(c_7_book_lll_l183_7,conjecture,
    ! [D,C,B,E,A,F,G] :
      ( ( midpoint(D,C,B)
        & midpoint(E,A,C)
        & midpoint(F,B,A)
        & parallel(G,E,A,B)
        & parallel(G,F,B,E)
        & sameOrientation(A,F,G,B,E,F)
        & sameOrientation(B,D,F,D,E,F)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(E,G)
        & not_equal(F,G) )
     => ( congruent(A,G,D,C) ) ) ).
