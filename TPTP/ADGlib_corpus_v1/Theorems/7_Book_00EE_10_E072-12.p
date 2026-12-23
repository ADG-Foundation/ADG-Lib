%------------------------------------------------------------------------------
% File     : 7_Book_00EE_10_E072-12 (original name: 7_Book/00EE/10/E072-12.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/10/E072-12
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AD = AB$; $CD = CB$; $DE \perp BD$; $AE = AB$; $CF = CD$; $E$, $F$, $D$ are
%            collinear; $CG = CB$; $E$, $G$, $B$ are collinear; $AH = AB$; $F$, $H$, $B$ are collinear.
%            Non-degeneracy: $F \neq D$, $G \neq B$, $H \neq B$, \ldots (9 in all). Then
%            $\angle[DH,DB] = \angle[DB,DG]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/10/E072-12.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 7.123 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 5.936 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 6.169 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 6.899 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4 with 7 constant facts moved to unused, 1000 s, 48-core server: 0.596 s (premise-cut version, final round of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.749 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.646 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.7 s / 1.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 39.2 s; tuned 24-strategy portfolio, 24 cores: 9.6 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   19 (  10 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, perpendicular, collinear, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; CIRCLE A B; CIRCLE C B; ON_CIRCLE D A B;
%            ON_CIRCLE D C B; LINE D B; ON_TLINE D E B D; ON_CIRCLE E A B; ON_CIRCLE F C D; ON_LINE F D E;
%            LINE E B; LINE B F; ON_CIRCLE G C B; ON_LINE G B E; ON_CIRCLE H A B; ON_LINE H B F; LINE D H;
%            LINE D G
%          : JGEX goal: SHOW: EQANGLE H D B B D G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-24 ground cut (Vampire with only the axioms of its proof): all 31 premises used.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 31 -> 30.
%          : Premises: 2026-12-04 (final round) premises not used by the portfolio proof of the cut version removed: 30 -> 28.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 19 -> 17.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 28 -> 19.
fof(c_7_book_00ee_10_e072_12,conjecture,
    ! [A,D,B,C,E,F,G,H] :
      ( ( congruent(A,D,A,B)
        & congruent(C,D,C,B)
        & perpendicular(D,E,B,D)
        & congruent(A,E,A,B)
        & congruent(C,F,C,D)
        & collinear(E,F,D)
        & congruent(C,G,C,B)
        & collinear(E,G,B)
        & congruent(A,H,A,B)
        & collinear(F,H,B)
        & not_equal(F,D)
        & not_equal(G,B)
        & not_equal(H,B)
        & not_equal(A,B)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(D,E)
        & not_equal(D,H)
        & not_equal(D,G) )
     => ( fullAngle(D,H,D,B) = fullAngle(D,B,D,G) ) ) ).
