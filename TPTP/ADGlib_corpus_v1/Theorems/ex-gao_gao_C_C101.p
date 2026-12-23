%------------------------------------------------------------------------------
% File     : ex-gao_gao_C_C101 (original name: ex-gao/gao/C/C101.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/gao/C/C101
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DA = DC$; $DA = DB$; $F$, $G$, $C$ are collinear; $E$, $G$, $A$ are collinear; $F$,
%            $H$, $C$ are collinear; $DH = DC$; $E$ is the foot of the perpendicular from $A$ to $BC$; $F$ is
%            the foot of the perpendicular from $C$ to $AB$. Non-degeneracy: $A$, $B$, $H$ are not collinear,
%            $A$, $G$, $H$ are not collinear, $E \neq B$, \ldots (18 in all). Then $GF = FH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/gao/C/C101.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 0.6 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 18.2 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   26 (   8 main;   18 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, foot, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; EQDISTANCE D A D C; EQDISTANCE D A D B; FOOT E A B C;
%            FOOT F C A B; ON_LINE G C F; ON_LINE G A E; ON_LINE H C F; ON_CIRCLE H D C
%          : JGEX goal: SHOW: EQDISTANCE G F F H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation/betweenness premises from the diagram: the facts Newclid's proof
%            checks numerically (sameclock -> sameOrientation, sameside -> sameBetweenness, nperp ->
%            not_perpendicular); each holds in JGEX's drawing.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 88 -> 26.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(ex_gao_gao_c_c101,conjecture,
    ! [D,A,C,B,F,G,E,H] :
      ( ( congruent(D,A,D,C)
        & congruent(D,A,D,B)
        & collinear(F,G,C)
        & collinear(E,G,A)
        & collinear(F,H,C)
        & congruent(D,H,D,C)
        & foot(E,A,B,C)
        & foot(F,C,A,B)
        & not_collinear(A,B,H)
        & not_collinear(A,G,H)
        & not_equal(E,B)
        & not_equal(G,C)
        & not_equal(G,A)
        & not_equal(H,C)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,H)
        & not_equal(F,G)
        & not_equal(G,H) )
     => ( congruent(G,F,F,H) ) ) ).
