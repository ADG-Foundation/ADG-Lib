%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L196-3-1 (original name: 7_Book/LLL/L196-3-1.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L196-3-1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DA = CB$; $DC \parallel AB$; $E$ is the midpoint of $CD$; $F$ is the midpoint of
%            $BA$; $B$, $G$, $A$ are collinear; $GE \parallel AD$; $B$, $H$, $A$ are collinear;
%            $HE \parallel BC$. Non-degeneracy: $A \neq B$, $A \neq D$, $A \neq F$, \ldots (9 in all). Order
%            and orientation: $AEG$ and $BHE$ have the same orientation; \ldots (2 in all). Then
%            $AB \perp EF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L196-3-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 24.327 s, urr 17.367 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 16.185 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 16.39 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 19.033 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 9.505 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 9.341 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 21.404 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.4 s / 1.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    8
%            Number of premises      :   19 (   8 main;    9 non-degeneracy;    2 order/orientation)
%            Predicates used         : congruent, parallel, midpoint, collinear, sameOrientation,
%                                      not_equal, perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; EQDISTANCE D A C B; ON_PLINE D C A B; MIDPOINT E C D;
%            MIDPOINT F B A; ON_LINE G A B; ON_PLINE G E A D; ON_LINE H A B; ON_PLINE H E B C
%          : JGEX goal: SHOW: PERPENDICULAR A B E F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 48 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 38 -> 37; proved
%            again with the full ADGlib (150.159 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 37 -> 36.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 36 -> 19.
fof(c_7_book_lll_l196_3_1,conjecture,
    ! [D,A,C,B,E,F,G,H] :
      ( ( congruent(D,A,C,B)
        & parallel(D,C,A,B)
        & midpoint(E,C,D)
        & midpoint(F,B,A)
        & collinear(B,G,A)
        & parallel(G,E,A,D)
        & collinear(B,H,A)
        & parallel(H,E,B,C)
        & sameOrientation(A,E,G,B,H,E)
        & sameOrientation(C,E,H,D,G,E)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(E,H)
        & not_equal(G,H) )
     => ( perpendicular(A,B,E,F) ) ) ).
