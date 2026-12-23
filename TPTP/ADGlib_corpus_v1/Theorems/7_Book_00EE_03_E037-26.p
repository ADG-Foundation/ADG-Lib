%------------------------------------------------------------------------------
% File     : 7_Book_00EE_03_E037-26 (original name: 7_Book/00EE/03/E037-26.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/03/E037-26
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \parallel CD$; $AB \perp BC$; $AB = BC$; $BC = CD$; $C$, $E$, $B$ are collinear;
%            $D$, $F$, $B$ are collinear; $E$, $F$, $A$ are collinear; $C$, $G$, $D$ are collinear; $E$, $G$,
%            $A$ are collinear; $H$ is the circumcenter of $GEC$. Non-degeneracy: $C$, $E$, $G$ are not
%            collinear, $E \neq B$, $A \neq B$, \ldots (7 in all). Order and orientation: $ABF$ and $BCF$ have
%            the same orientation. Then $FC \perp CH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/03/E037-26.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 22.783 s, urr 1.772 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 6.917 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 10.41 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 11.162 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.501 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.294 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.346 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.2 s / 1.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 133.6 s; tuned 24-strategy portfolio, 24 cores: 71.1 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   18 (  10 main;    7 non-degeneracy;    1 order/orientation)
%            Predicates used         : parallel, perpendicular, congruent, collinear, circumcenter,
%                                      sameOrientation, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; SQUARE A B C D; LINE B D; ON_LINE E B C; LINE A E;
%            ON_LINE F B D; ON_LINE F A E; ON_LINE G D C; ON_LINE G A E; CIRCLE H G E C; LINE F C
%          : JGEX goal: SHOW: PERPENDICULAR F C C H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 28 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 28 -> 16.
fof(c_7_book_00ee_03_e037_26,conjecture,
    ! [A,B,C,D,E,F,G,H] :
      ( ( parallel(A,B,C,D)
        & perpendicular(A,B,B,C)
        & congruent(A,B,B,C)
        & congruent(B,C,C,D)
        & collinear(C,E,B)
        & collinear(D,F,B)
        & collinear(E,F,A)
        & collinear(C,G,D)
        & collinear(E,G,A)
        & circumcenter(H,G,E,C)
        & sameOrientation(A,B,F,B,C,F)
        & not_collinear(C,E,G)
        & not_equal(E,B)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(F,C)
        & not_equal(C,H) )
     => ( perpendicular(F,C,C,H) ) ) ).
