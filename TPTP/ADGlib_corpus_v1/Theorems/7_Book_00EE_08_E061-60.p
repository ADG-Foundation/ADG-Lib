%------------------------------------------------------------------------------
% File     : 7_Book_00EE_08_E061-60 (original name: 7_Book/00EE/08/E061-60.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/08/E061-60
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the midpoint of $CB$; $D$, $E$, $A$ are collinear; $E$, $F$, $C$ are
%            collinear; $B$, $F$, $A$ are collinear; $E$, $G$, $B$ are collinear; $C$, $G$, $A$ are collinear;
%            $D$ is the midpoint of $IE$. Non-degeneracy: $B \neq E$, $C \neq E$, $D \neq E$, \ldots (6 in
%            all). Order and orientation: $BCI$ and $EFG$ have the same orientation; \ldots (3 in all). Then
%            $BC \parallel FG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/08/E061-60.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 31.151 s, urr 45.219 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 38.228 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 50.046 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 36.016 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 14.248 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 15.060 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 12.083 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.3 s / 1.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    8
%            Number of premises      :   16 (   7 main;    6 non-degeneracy;    3 order/orientation)
%            Predicates used         : midpoint, collinear, sameOrientation, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; TRIANGLE A B C; MIDPOINT D C B; LINE A D;
%            ON_LINE E A D; LINE B E; LINE C E; ON_LINE F C E; ON_LINE F A B; ON_LINE G B E; ON_LINE G A C;
%            LINE F G; ON_LINE H A D; ON_LINE H F G; REFLECTION I E D
%          : JGEX goal: SHOW: PARALLEL B C F G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the ADGlib restricted to the 120
%            most used axioms: 118 -> 33; proved again with the full ADGlib (17.718 s). Cutting premises makes
%            the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 33 -> 30.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 30 -> 14.
fof(c_7_book_00ee_08_e061_60,conjecture,
    ! [D,C,B,E,A,F,G,I] :
      ( ( midpoint(D,C,B)
        & collinear(D,E,A)
        & collinear(E,F,C)
        & collinear(B,F,A)
        & collinear(E,G,B)
        & collinear(C,G,A)
        & midpoint(D,I,E)
        & sameOrientation(B,C,I,E,F,G)
        & sameOrientation(A,B,I,A,F,E)
        & sameOrientation(A,C,I,A,G,E)
        & not_equal(B,E)
        & not_equal(C,E)
        & not_equal(D,E)
        & not_equal(E,I)
        & not_equal(B,C)
        & not_equal(F,G) )
     => ( parallel(B,C,F,G) ) ) ).
