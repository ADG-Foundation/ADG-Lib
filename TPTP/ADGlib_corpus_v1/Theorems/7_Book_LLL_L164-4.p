%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L164-4 (original name: 7_Book/LLL/L164-4.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L164-4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA \perp BC$; $DA \perp AC$; $DA = AC$; $EC \perp CA$; $EC = CA$; $FB \perp BC$;
%            $FB = BC$; $GC \perp CB$; $GC = CB$; $C$, $H$, $A$ are collinear; $D$, $H$, $B$ are collinear;
%            $C$, $I$, $B$ are collinear; $F$, $I$, $A$ are collinear. Non-degeneracy: $A$, $F$, $G$ are not
%            collinear, $B$, $C$, $G$ are not collinear, $B$, $C$, $H$ are not collinear, \ldots (28 in all).
%            Order and orientation: $ACE$ and $AED$ have the same orientation; \ldots (6 in all). Then
%            $CH = CI$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L164-4.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 1.7 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.1 s / 4.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    9
%            Number of premises      :   47 (  13 main;   28 non-degeneracy;    6 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, not_collinear, not_equal,
%                                      sameOrientation
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; ON_TLINE C A B C; PSQUARE D A C; NSQUARE E C A;
%            NSQUARE F B C; PSQUARE G C B; ON_LINE H A C; ON_LINE H B D; ON_LINE I B C; ON_LINE I A F
%          : JGEX goal: SHOW: EQDISTANCE C H C I
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation/betweenness premises from the diagram: the facts Newclid's proof
%            checks numerically (sameclock -> sameOrientation, sameside -> sameBetweenness, nperp ->
%            not_perpendicular); each holds in JGEX's drawing.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 132 -> 47.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_lll_l164_4,conjecture,
    ! [C,A,B,D,E,F,G,H,I] :
      ( ( perpendicular(C,A,B,C)
        & perpendicular(D,A,A,C)
        & congruent(D,A,A,C)
        & perpendicular(E,C,C,A)
        & congruent(E,C,C,A)
        & perpendicular(F,B,B,C)
        & congruent(F,B,B,C)
        & perpendicular(G,C,C,B)
        & congruent(G,C,C,B)
        & collinear(C,H,A)
        & collinear(D,H,B)
        & collinear(C,I,B)
        & collinear(F,I,A)
        & not_collinear(A,F,G)
        & not_collinear(B,C,G)
        & not_collinear(B,C,H)
        & not_collinear(B,D,E)
        & not_equal(H,A)
        & not_equal(H,B)
        & not_equal(I,B)
        & not_equal(I,A)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(C,H)
        & not_equal(C,I)
        & not_equal(D,E)
        & not_equal(D,H)
        & not_equal(F,G)
        & not_equal(F,I)
        & sameOrientation(A,C,E,A,E,D)
        & sameOrientation(B,F,G,C,E,D)
        & sameOrientation(B,C,G,C,D,E)
        & sameOrientation(B,C,F,C,D,E)
        & sameOrientation(A,D,E,A,D,E)
        & sameOrientation(A,D,E,C,D,E) )
     => ( congruent(C,H,C,I) ) ) ).
