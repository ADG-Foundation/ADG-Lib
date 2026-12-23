%------------------------------------------------------------------------------
% File     : 7_Book_00EE_04_E051-2 (original name: 7_Book/00EE/04/E051-2.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/04/E051-2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $B$, $D$, $A$ are collinear; $DE \parallel BC$; $C$, $E$, $A$ are collinear; $D$,
%            $F$, $C$ are collinear; $E$, $F$, $B$ are collinear; $F$, $G$, $A$ are collinear; $C$, $G$, $B$
%            are collinear. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $F$ are not collinear,
%            $A$, $C$, $F$ are not collinear, \ldots (21 in all). Then $G$ is the midpoint of $BC$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/04/E051-2.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 3.7 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.1 s / 2.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 53.9 s; tuned 24-strategy portfolio, 24 cores: 31.5 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   28 (   7 main;   21 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, parallel, not_collinear, not_equal, midpoint
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRIANGLE A B C; ON_LINE D A B; ON_PLINE D E B C;
%            ON_LINE E A C; LINE D C; LINE B E; ON_LINE F C D; ON_LINE F B E; LINE A F; ON_LINE G A F;
%            ON_LINE G B C
%          : JGEX goal: SHOW: MIDPOINT G B C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 81 -> 28.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_04_e051_2,conjecture,
    ! [B,D,A,E,C,F,G] :
      ( ( collinear(B,D,A)
        & parallel(D,E,B,C)
        & collinear(C,E,A)
        & collinear(D,F,C)
        & collinear(E,F,B)
        & collinear(F,G,A)
        & collinear(C,G,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,F)
        & not_collinear(A,C,F)
        & not_collinear(B,C,D)
        & not_collinear(B,C,F)
        & not_collinear(B,D,F)
        & not_equal(D,A)
        & not_equal(E,A)
        & not_equal(F,C)
        & not_equal(F,B)
        & not_equal(G,A)
        & not_equal(G,B)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,G)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(E,F) )
     => ( midpoint(G,B,C) ) ) ).
