%------------------------------------------------------------------------------
% File     : 7_Book_00EE_07_E057-42 (original name: 7_Book/00EE/07/E057-42.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/07/E057-42
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the midpoint of $AC$; $E$ is the midpoint of $BA$; $F$ is the midpoint of
%            $CB$; $B$, $G$, $A$ are collinear; $DH \parallel FG$; $B$, $H$, $A$ are collinear.
%            Non-degeneracy: $D \neq H$, $F \neq G$, $A \neq B$, \ldots (5 in all). Order and orientation:
%            $ADE$ and $BEF$ have the same orientation; \ldots (2 in all). Then $HA = GE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/07/E057-42.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 14.192 s, urr 3.644 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 15.425 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 12.963 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 11.765 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.802 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.072 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.960 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.5 s / 1.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    8
%            Number of premises      :   13 (   6 main;    5 non-degeneracy;    2 order/orientation)
%            Predicates used         : midpoint, collinear, parallel, sameOrientation, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; TRIANGLE A B C; MIDPOINT D A C; MIDPOINT E B A;
%            MIDPOINT F C B; ON_LINE G A B; LINE F G; ON_PLINE D H F G; ON_LINE H A B
%          : JGEX goal: SHOW: EQDISTANCE H A G E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 all 25 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 25 -> 13.
fof(c_7_book_00ee_07_e057_42,conjecture,
    ! [D,A,C,E,B,F,G,H] :
      ( ( midpoint(D,A,C)
        & midpoint(E,B,A)
        & midpoint(F,C,B)
        & collinear(B,G,A)
        & parallel(D,H,F,G)
        & collinear(B,H,A)
        & sameOrientation(A,D,E,B,E,F)
        & sameOrientation(A,D,H,E,F,G)
        & not_equal(D,H)
        & not_equal(F,G)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C) )
     => ( congruent(H,A,G,E) ) ) ).
