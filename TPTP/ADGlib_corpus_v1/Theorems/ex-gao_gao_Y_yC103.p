%------------------------------------------------------------------------------
% File     : ex-gao_gao_Y_yC103 (original name: ex-gao/gao/Y/yC103.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/gao/Y/yC103
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DA = DC$; $DA = DB$; $F$, $G$, $C$ are collinear; $E$, $G$, $B$ are collinear; $H$
%            is the midpoint of $CA$; $I$ is the midpoint of $BC$; $I$, $J$, $A$ are collinear; $H$, $J$, $B$
%            are collinear; $E$ is the foot of the perpendicular from $B$ to $AC$; $F$ is the foot of the
%            perpendicular from $C$ to $AB$. Non-degeneracy: $A$, $B$, $G$ are not collinear, $A$, $B$, $J$
%            are not collinear, $E \neq A$, \ldots (32 in all). Order and orientation: $AGJ$ and $DJI$ have
%            the same orientation. Then $G$, $D$, $J$ are collinear.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/gao/Y/yC103.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 2.8 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 4.8 s / 4.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   10
%            Number of premises      :   43 (  10 main;   32 non-degeneracy;    1 order/orientation)
%            Predicates used         : congruent, collinear, midpoint, foot, not_collinear, not_equal,
%                                      sameOrientation
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I J; EQDISTANCE D A D C; EQDISTANCE D A D B;
%            FOOT E B A C; FOOT F C A B; ON_LINE G C F; ON_LINE G B E; MIDPOINT H C A; MIDPOINT I B C;
%            ON_LINE J A I; ON_LINE J B H
%          : JGEX goal: SHOW: COLLINEAR D J G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation/betweenness premises from the diagram: the facts Newclid's proof
%            checks numerically (sameclock -> sameOrientation, sameside -> sameBetweenness, nperp ->
%            not_perpendicular); each holds in JGEX's drawing.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 170 -> 43.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(ex_gao_gao_y_yc103,conjecture,
    ! [D,A,C,B,F,G,E,H,I,J] :
      ( ( congruent(D,A,D,C)
        & congruent(D,A,D,B)
        & collinear(F,G,C)
        & collinear(E,G,B)
        & midpoint(H,C,A)
        & midpoint(I,B,C)
        & collinear(I,J,A)
        & collinear(H,J,B)
        & foot(E,B,A,C)
        & foot(F,C,A,B)
        & not_collinear(A,B,G)
        & not_collinear(A,B,J)
        & not_equal(E,A)
        & not_equal(F,A)
        & not_equal(G,C)
        & not_equal(G,B)
        & not_equal(J,A)
        & not_equal(J,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,G)
        & not_equal(A,H)
        & not_equal(A,I)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,I)
        & not_equal(C,D)
        & not_equal(C,F)
        & not_equal(C,H)
        & not_equal(C,I)
        & not_equal(D,H)
        & not_equal(D,I)
        & not_equal(D,J)
        & not_equal(E,G)
        & not_equal(E,H)
        & not_equal(G,J)
        & not_equal(H,I)
        & not_equal(H,J)
        & not_equal(I,J)
        & sameOrientation(A,G,J,D,J,I) )
     => ( collinear(G,D,J) ) ) ).
