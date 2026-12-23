%------------------------------------------------------------------------------
% File     : 7_Book_00EE_10_E074-24 (original name: 7_Book/00EE/10/E074-24.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/10/E074-24
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC \perp AB$; $E$ is the midpoint of $DA$; $E$, $F$, $B$ are collinear; $H$ is the
%            midpoint of $CA$; $HI = AH$; $D$ is the foot of the perpendicular from $A$ to $BC$; $F$ is the
%            foot of the perpendicular from $I$ to $AC$; $G$ is the foot of the perpendicular from $F$ to
%            $BC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear, $A$, $B$,
%            $G$ are not collinear, \ldots (37 in all). Then $FI = FG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/10/E074-24.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, SInE -e3), 40 s, one core: 17.9 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 139.0 s / 73.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    9
%            Number of premises      :   45 (   8 main;   37 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, midpoint, collinear, congruent, foot, not_collinear,
%                                      not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; ON_TLINE A C A B; FOOT D A B C; MIDPOINT E D A;
%            ON_LINE F B E; ON_LINE F A C; FOOT G F B C; MIDPOINT H C A; ON_TLINE F I A C; ON_RCIRCLE I H A H
%          : JGEX goal: SHOW: EQDISTANCE F I F G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Moved: 2026-12-16 from Unknown/newclid_proved_vampire_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 127 -> 45.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_10_e074_24,conjecture,
    ! [A,C,B,E,D,F,H,I,G] :
      ( ( perpendicular(A,C,A,B)
        & midpoint(E,D,A)
        & collinear(E,F,B)
        & midpoint(H,C,A)
        & congruent(H,I,A,H)
        & foot(D,A,B,C)
        & foot(F,I,A,C)
        & foot(G,F,B,C)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,G)
        & not_collinear(A,D,I)
        & not_collinear(A,E,H)
        & not_collinear(B,D,E)
        & not_collinear(B,F,G)
        & not_collinear(C,D,I)
        & not_collinear(C,F,I)
        & not_collinear(F,G,I)
        & not_equal(D,B)
        & not_equal(F,B)
        & not_equal(F,A)
        & not_equal(G,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,G)
        & not_equal(A,H)
        & not_equal(A,I)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(C,H)
        & not_equal(C,I)
        & not_equal(D,E)
        & not_equal(D,H)
        & not_equal(E,F)
        & not_equal(E,H)
        & not_equal(F,G)
        & not_equal(F,I)
        & not_equal(G,H)
        & not_equal(G,I)
        & not_equal(H,I) )
     => ( congruent(F,I,F,G) ) ) ).
