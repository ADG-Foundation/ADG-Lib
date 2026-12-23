%------------------------------------------------------------------------------
% File     : 7_Book_00EE_06_E051-29 (original name: 7_Book/00EE/06/E051-29.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/06/E051-29
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC = AB$; $AD = AB$; $AE = AB$; $E$, $F$, $B$ are collinear; $D$, $F$, $C$ are
%            collinear; $FG \parallel BC$; $E$, $G$, $D$ are collinear; $AH = AB$; $HA \perp HG$.
%            Non-degeneracy: $B$, $C$, $D$ are not collinear, $B$, $C$, $E$ are not collinear, $B$, $D$, $F$
%            are not collinear, \ldots (30 in all). Then $FG = GH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/06/E051-29.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, SInE -e3), 40 s, one core: 8.1 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 53.1 s / 76.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 82.8 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   39 (   9 main;   30 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, parallel, perpendicular, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; CIRCLE A B; ON_CIRCLE C A B; LINE B C;
%            ON_CIRCLE D A B; ON_CIRCLE E A B; LINE D E; LINE B E; LINE D C; ON_LINE F B E; ON_LINE F C D;
%            ON_PLINE F G B C; ON_LINE G D E; ON_CIRCLE H A B; R_TRIANGLE H A G
%          : JGEX goal: SHOW: EQDISTANCE F G G H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation/betweenness premises from the diagram: the facts Newclid's proof
%            checks numerically (sameclock -> sameOrientation, sameside -> sameBetweenness, nperp ->
%            not_perpendicular); each holds in JGEX's drawing.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 98 -> 39.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_06_e051_29,conjecture,
    ! [A,C,B,D,E,F,G,H] :
      ( ( congruent(A,C,A,B)
        & congruent(A,D,A,B)
        & congruent(A,E,A,B)
        & collinear(E,F,B)
        & collinear(D,F,C)
        & parallel(F,G,B,C)
        & collinear(E,G,D)
        & congruent(A,H,A,B)
        & perpendicular(H,A,H,G)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,D,F)
        & not_collinear(C,D,E)
        & not_collinear(C,D,H)
        & not_collinear(D,F,G)
        & not_collinear(D,G,H)
        & not_collinear(F,G,H)
        & not_equal(F,B)
        & not_equal(F,C)
        & not_equal(G,D)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,H)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,H)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(E,H)
        & not_equal(F,G)
        & not_equal(F,H)
        & not_equal(G,H) )
     => ( congruent(F,G,G,H) ) ) ).
