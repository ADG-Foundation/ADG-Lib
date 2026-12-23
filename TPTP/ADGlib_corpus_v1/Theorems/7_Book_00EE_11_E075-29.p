%------------------------------------------------------------------------------
% File     : 7_Book_00EE_11_E075-29 (original name: 7_Book/00EE/11/E075-29.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/11/E075-29
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $B$, $C$, $A$ are collinear; $D$ is the midpoint of $BA$; $E$ is the midpoint of
%            $CA$; $DF = AD$; $FD \perp FC$; $BG \perp AB$; $EG = AE$. Non-degeneracy: $A$, $B$, $F$ are not
%            collinear, $A$, $B$, $G$ are not collinear, $A$, $C$, $F$ are not collinear, \ldots (22 in all).
%            Then $\angle[FC,FG] = \angle[GF,GC]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/11/E075-29.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, SInE -e3), 40 s, one core: 2.0 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 36.3 s / 49.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 45.8 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   29 (   7 main;   22 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, midpoint, congruent, perpendicular, not_collinear, not_equal,
%                                      fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; LINE A B; ON_LINE C A B; MIDPOINT D B A; MIDPOINT E C A;
%            ON_RCIRCLE F D A D; R_TRIANGLE F D C; ON_TLINE B G A B; ON_RCIRCLE G E A E; LINE G F; LINE G C
%          : JGEX goal: SHOW: EQANGLE C F G F G C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 53 -> 29.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_11_e075_29,conjecture,
    ! [B,C,A,D,E,F,G] :
      ( ( collinear(B,C,A)
        & midpoint(D,B,A)
        & midpoint(E,C,A)
        & congruent(D,F,A,D)
        & perpendicular(F,D,F,C)
        & perpendicular(B,G,A,B)
        & congruent(E,G,A,E)
        & not_collinear(A,B,F)
        & not_collinear(A,B,G)
        & not_collinear(A,C,F)
        & not_collinear(A,C,G)
        & not_collinear(C,F,G)
        & not_equal(C,A)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(D,F)
        & not_equal(E,G)
        & not_equal(F,G) )
     => ( fullAngle(F,C,F,G) = fullAngle(G,F,G,C) ) ) ).
