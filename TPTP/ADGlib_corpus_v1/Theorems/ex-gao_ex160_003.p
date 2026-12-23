%------------------------------------------------------------------------------
% File     : ex-gao_ex160_003 (original name: ex-gao/ex160/003.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/003
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $BC \perp AB$; $CD = CB$; $DC \perp DA$; $CE = CB$; $E$, $F$, $A$ are collinear;
%            $CF = CB$; $G$ is the midpoint of $FE$; $CH = CB$; $G$, $H$, $B$ are collinear. Non-degeneracy:
%            $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear, $A$, $C$, $D$ are not
%            collinear, \ldots (31 in all). Then $AE \parallel DH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/003.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 0.9 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.5 s / 1.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 27.0 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   40 (   9 main;   31 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, midpoint, not_collinear,
%                                      not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; LINE A B; ON_TLINE B C A B; CIRCLE C B;
%            ON_CIRCLE D C B; R_TRIANGLE D C A; ON_CIRCLE E C B; LINE A E; ON_LINE F A E; ON_CIRCLE F C B;
%            MIDPOINT G F E; LINE B G; ON_CIRCLE H C B; ON_LINE H B G; LINE D H
%          : JGEX goal: SHOW: PARALLEL A E D H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation/betweenness premises from the diagram: the facts Newclid's proof
%            checks numerically (sameclock -> sameOrientation, sameside -> sameBetweenness, nperp ->
%            not_perpendicular); each holds in JGEX's drawing.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 93 -> 40.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(ex_gao_ex160_003,conjecture,
    ! [B,C,A,D,E,F,G,H] :
      ( ( perpendicular(B,C,A,B)
        & congruent(C,D,C,B)
        & perpendicular(D,C,D,A)
        & congruent(C,E,C,B)
        & collinear(E,F,A)
        & congruent(C,F,C,B)
        & midpoint(G,F,E)
        & congruent(C,H,C,B)
        & collinear(G,H,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,C,D)
        & not_collinear(A,C,G)
        & not_collinear(B,D,E)
        & not_collinear(C,D,G)
        & not_collinear(D,G,H)
        & not_equal(F,A)
        & not_equal(H,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,G)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,G)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(C,H)
        & not_equal(D,E)
        & not_equal(D,G)
        & not_equal(D,H)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(E,H)
        & not_equal(F,G)
        & not_equal(G,H) )
     => ( parallel(A,E,D,H) ) ) ).
