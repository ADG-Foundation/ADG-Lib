%------------------------------------------------------------------------------
% File     : 7_Book_00EE_09_E066-04 (original name: 7_Book/00EE/09/E066-04.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/09/E066-04
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CB \perp BA$; $D$ is the midpoint of $BC$; $AE = AB$; $E$, $F$, $D$ are collinear;
%            $AF = AB$. Non-degeneracy: $B$, $D$, $E$ are not collinear, $B$, $E$, $F$ are not collinear, $C$,
%            $D$, $E$ are not collinear, \ldots (16 in all). Then $\angle[EC,CD] = \angle[DF,FC]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/09/E066-04.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 0.4 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 6.9 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   21 (   5 main;   16 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, midpoint, congruent, collinear, not_collinear,
%                                      not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; CIRCLE A B; LC_TANGENT C B A; LC_TANGENT C B A;
%            MIDPOINT D B C; ON_CIRCLE E A B; ON_LINE F D E; ON_CIRCLE F A B
%          : JGEX goal: SHOW: EQANGLE E C C D D F F C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation/betweenness premises from the diagram: the facts Newclid's proof
%            checks numerically (sameclock -> sameOrientation, sameside -> sameBetweenness, nperp ->
%            not_perpendicular); each holds in JGEX's drawing.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 43 -> 21.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_09_e066_04,conjecture,
    ! [C,B,A,D,E,F] :
      ( ( perpendicular(C,B,B,A)
        & midpoint(D,B,C)
        & congruent(A,E,A,B)
        & collinear(E,F,D)
        & congruent(A,F,A,B)
        & not_collinear(B,D,E)
        & not_collinear(B,E,F)
        & not_collinear(C,D,E)
        & not_equal(F,D)
        & not_equal(A,B)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,E)
        & not_equal(E,F) )
     => ( fullAngle(E,C,C,D) = fullAngle(D,F,F,C) ) ) ).
