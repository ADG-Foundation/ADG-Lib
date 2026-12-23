%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L182-6 (original name: 7_Book/LLL/L182-6.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L182-6
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $B$, $D$, $A$ are collinear; $E$ is the midpoint of $BC$; $F$ is the midpoint of
%            $DC$; $G$ is the midpoint of $BA$; $H$ is the midpoint of $GF$; $B$, $I$, $A$ are collinear; $H$,
%            $I$, $E$ are collinear. Non-degeneracy: $D \neq A$, $I \neq A$, $A \neq B$, \ldots (5 in all).
%            Order and orientation: $BCD$ and $CFE$ have the same orientation; \ldots (2 in all). Then
%            $AI = ID$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L182-6.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 55.295 s, urr 53.172 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 80.892 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 38.47 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 25.369 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 6.295 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.331 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.237 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.1 s / 3.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 85.5 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   14 (   7 main;    5 non-degeneracy;    2 order/orientation)
%            Predicates used         : collinear, midpoint, sameOrientation, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; ON_LINE D A B; MIDPOINT E B C; MIDPOINT F D C;
%            MIDPOINT G B A; MIDPOINT H G F; ON_LINE I A B; ON_LINE I E H
%          : JGEX goal: SHOW: EQDISTANCE A I I D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 85 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 all 32 premises are used by Vampire's proof with the full ADGlib.
%          : Rerun: 2026-11-17 all 32 premises used.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 17 -> 14.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 32 -> 17.
fof(c_7_book_lll_l182_6,conjecture,
    ! [B,D,A,E,C,F,G,H,I] :
      ( ( collinear(B,D,A)
        & midpoint(E,B,C)
        & midpoint(F,D,C)
        & midpoint(G,B,A)
        & midpoint(H,G,F)
        & collinear(B,I,A)
        & collinear(H,I,E)
        & sameOrientation(B,C,D,C,F,E)
        & sameOrientation(E,F,H,G,H,I)
        & not_equal(D,A)
        & not_equal(I,A)
        & not_equal(A,B)
        & not_equal(D,I)
        & not_equal(F,G) )
     => ( congruent(A,I,I,D) ) ) ).
