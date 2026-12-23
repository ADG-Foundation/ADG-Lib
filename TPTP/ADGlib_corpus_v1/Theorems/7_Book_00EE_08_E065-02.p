%------------------------------------------------------------------------------
% File     : 7_Book_00EE_08_E065-02 (original name: 7_Book/00EE/08/E065-02.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/08/E065-02
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$ is the midpoint of $BA$; $E$ is the midpoint of $AD$; $CF = AC$; $EG = ED$;
%            $GB \perp GE$; $H$, $I$, $B$ are collinear; $CI = CF$; $D$ is the foot of the perpendicular from
%            $F$ to $AB$; $H$ is the foot of the perpendicular from $B$ to $FG$. Non-degeneracy: $A$, $B$, $F$
%            are not collinear, $A$, $B$, $G$ are not collinear, $A$, $B$, $I$ are not collinear, \ldots (40
%            in all). Order and orientation: $BFG$ and $BFG$ have the same orientation; \ldots (3 in all).
%            Then $\angle[IF,IH] = \angle[IH,IG]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/08/E065-02.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, SInE -e3), 40 s, one core: 17.6 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 123.5 s / 63.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    9
%            Number of premises      :   52 (   9 main;   40 non-degeneracy;    3 order/orientation)
%            Predicates used         : midpoint, congruent, perpendicular, collinear, foot, not_collinear,
%                                      not_equal, sameOrientation, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; LINE A B; MIDPOINT C B A; ON_LINE D A B;
%            MIDPOINT E A D; ON_TLINE D F A B; ON_RCIRCLE F C A C; ON_RCIRCLE G E E D; R_TRIANGLE G B E;
%            LINE F G; FOOT H B F G; ON_LINE I B H; ON_CIRCLE I C F; LINE I G; LINE I F
%          : JGEX goal: SHOW: EQANGLE F I H H I G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation/betweenness premises from the diagram: the facts Newclid's proof
%            checks numerically (sameclock -> sameOrientation, sameside -> sameBetweenness, nperp ->
%            not_perpendicular); each holds in JGEX's drawing.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 127 -> 52.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_08_e065_02,conjecture,
    ! [C,B,A,E,D,F,G,H,I] :
      ( ( midpoint(C,B,A)
        & midpoint(E,A,D)
        & congruent(C,F,A,C)
        & congruent(E,G,E,D)
        & perpendicular(G,B,G,E)
        & collinear(H,I,B)
        & congruent(C,I,C,F)
        & foot(D,F,A,B)
        & foot(H,B,F,G)
        & not_collinear(A,B,F)
        & not_collinear(A,B,G)
        & not_collinear(A,B,I)
        & not_collinear(A,D,F)
        & not_collinear(A,D,G)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,F,G)
        & not_collinear(B,F,H)
        & not_collinear(B,F,I)
        & not_collinear(F,H,I)
        & not_collinear(G,H,I)
        & not_equal(D,A)
        & not_equal(H,F)
        & not_equal(I,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(A,I)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(B,H)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,I)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(D,H)
        & not_equal(E,G)
        & not_equal(F,G)
        & not_equal(F,I)
        & not_equal(G,H)
        & not_equal(G,I)
        & not_equal(H,I)
        & sameOrientation(B,F,G,B,F,G)
        & sameOrientation(A,B,F,F,I,H)
        & sameOrientation(B,F,I,B,I,G) )
     => ( fullAngle(I,F,I,H) = fullAngle(I,H,I,G) ) ) ).
