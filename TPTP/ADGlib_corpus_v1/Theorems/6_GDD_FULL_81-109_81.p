%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_81-109_81 (original name: 6_GDD_FULL/81-109/81.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/81-109/81
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA \perp CB$; $AC = BC$; $B$, $D$, $A$ are collinear;
%            $\angle[CE,CA] = \angle[CA,CD]$; $B$, $E$, $A$ are collinear; $F$ is the midpoint of $DE$; $E$,
%            $G$, $C$ are collinear; $FG = FE$; $D$, $H$, $C$ are collinear; $FH = FE$. Non-degeneracy: $D$,
%            $E$, $H$ are not collinear, $D \neq A$, $E \neq A$, \ldots (22 in all). Then $DG = DH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/81-109/81.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 0.6 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 22.4 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   32 (  10 main;   22 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, fullAngle = ..., midpoint,
%                                      not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; R_TRIANGLE C A B; EQDISTANCE A C B C; ON_LINE D A B;
%            LINE C D; ON_ALINE E C A A C D; ON_LINE E A B; MIDPOINT F D E; CIRCLE F E; ON_LINE G C E;
%            ON_CIRCLE G F E; ON_LINE H C D; ON_CIRCLE H F E; LINE D G; LINE H A; LINE H E; LINE G A
%          : JGEX goal: SHOW: EQDISTANCE D G D H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation/betweenness premises from the diagram: the facts Newclid's proof
%            checks numerically (sameclock -> sameOrientation, sameside -> sameBetweenness, nperp ->
%            not_perpendicular); each holds in JGEX's drawing.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 84 -> 32.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_6_gdd_full_81_109_81,conjecture,
    ! [C,A,B,D,E,F,G,H] :
      ( ( perpendicular(C,A,C,B)
        & congruent(A,C,B,C)
        & collinear(B,D,A)
        & fullAngle(C,E,C,A) = fullAngle(C,A,C,D)
        & collinear(B,E,A)
        & midpoint(F,D,E)
        & collinear(E,G,C)
        & congruent(F,G,F,E)
        & collinear(D,H,C)
        & congruent(F,H,F,E)
        & not_collinear(D,E,H)
        & not_equal(D,A)
        & not_equal(E,A)
        & not_equal(G,C)
        & not_equal(H,C)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(D,H)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(F,G)
        & not_equal(F,H)
        & not_equal(G,H) )
     => ( congruent(D,G,D,H) ) ) ).
