%------------------------------------------------------------------------------
% File     : 7_Book_LLL_yL251-1 (original name: 7_Book/LLL/yL251-1.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/yL251-1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$, $E$, $A$ are collinear; $B$, $F$, $A$ are collinear; $C$, $G$, $A$ are
%            collinear; $D$, $H$, $A$ are collinear; $C$, $I$, $A$ are collinear; $IH \parallel EG$; $B$, $J$,
%            $A$ are collinear; $JI \parallel FG$. Non-degeneracy: $A$, $E$, $G$ are not collinear, $A$, $F$,
%            $G$ are not collinear, $H \neq A$, \ldots (14 in all). Order and orientation: $EFG$ and $HJI$
%            have the same orientation. Then $EF \parallel HJ$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/yL251-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 11.984 s, urr 451.563 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 105.848 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 130.626 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 121.514 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 70.913 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 71.270 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 72.313 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.6 s / 1.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 87.9 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   23 (   8 main;   14 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, parallel, sameOrientation, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I J; ON_LINE E A D; ON_LINE F A B; ON_LINE G A C;
%            ON_LINE H A D; ON_LINE I A C; ON_PLINE I H E G; ON_LINE J A B; ON_PLINE J I F G
%          : JGEX goal: SHOW: PARALLEL E F H J
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 164 -> 34.
%            Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 34 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 34 -> 30.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 30 -> 29.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 29 -> 21.
fof(c_7_book_lll_yl251_1_needed_axioms,conjecture,
    ! [D,E,A,B,F,C,G,H,I,J] :
      ( ( collinear(D,E,A)
        & collinear(B,F,A)
        & collinear(C,G,A)
        & collinear(D,H,A)
        & collinear(C,I,A)
        & parallel(I,H,E,G)
        & collinear(B,J,A)
        & parallel(J,I,F,G)
        & sameOrientation(E,F,G,H,J,I)
        & not_collinear(A,E,G)
        & not_collinear(A,F,G)
        & not_equal(H,A)
        & not_equal(I,A)
        & not_equal(J,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(E,G)
        & not_equal(F,G)
        & not_equal(H,I)
        & not_equal(I,J)
        & not_equal(E,F)
        & not_equal(H,J) )
     => ( parallel(E,F,H,J) ) ) ).
