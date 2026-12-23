%------------------------------------------------------------------------------
% File     : ex-gao_gao_M_M021-62 (original name: ex-gao/gao/M/M021-62.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/gao/M/M021-62
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AD = AB$; $DC \perp AC$; $C$, $E$, $D$ are collinear; $AE = AD$; $FD \perp AF$;
%            $AF = AC$; $F$, $G$, $D$ are collinear; $AG = AD$; $H$ is the midpoint of $EG$. Non-degeneracy:
%            $A$, $C$, $D$ are not collinear, $A$, $C$, $E$ are not collinear, $A$, $C$, $F$ are not
%            collinear, \ldots (37 in all). Order and orientation: $C$ lies between $D$ and $E$ exactly when
%            $H$ lies between $E$ and $G$. Then $GH = FC$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/gao/M/M021-62.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 1.0 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.2 s / 2.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 52.7 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   47 (   9 main;   37 non-degeneracy;    1 order/orientation)
%            Predicates used         : congruent, perpendicular, collinear, midpoint, not_collinear,
%                                      not_equal, sameBetweenness
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; ON_CIRCLE D A B; ON_TLINE D C A C; ON_LINE E D C;
%            ON_CIRCLE E A D; ON_TLINE F D A F; ON_CIRCLE F A C; ON_LINE G D F; ON_CIRCLE G A D;
%            MIDPOINT H E G
%          : JGEX goal: SHOW: EQDISTANCE G H F C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation/betweenness premises from the diagram: the facts Newclid's proof
%            checks numerically (sameclock -> sameOrientation, sameside -> sameBetweenness, nperp ->
%            not_perpendicular); each holds in JGEX's drawing.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 95 -> 47.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(ex_gao_gao_m_m021_62,conjecture,
    ! [A,D,B,C,E,F,G,H] :
      ( ( congruent(A,D,A,B)
        & perpendicular(D,C,A,C)
        & collinear(C,E,D)
        & congruent(A,E,A,D)
        & perpendicular(F,D,A,F)
        & congruent(A,F,A,C)
        & collinear(F,G,D)
        & congruent(A,G,A,D)
        & midpoint(H,E,G)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,D,G)
        & not_collinear(A,E,G)
        & not_collinear(A,E,H)
        & not_collinear(A,F,G)
        & not_collinear(A,G,H)
        & not_collinear(B,D,E)
        & not_collinear(B,D,G)
        & not_collinear(C,D,F)
        & not_collinear(C,D,H)
        & not_collinear(C,E,H)
        & not_equal(E,D)
        & not_equal(G,D)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(A,H)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,G)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,H)
        & not_equal(D,F)
        & not_equal(E,G)
        & not_equal(E,H)
        & not_equal(F,G)
        & not_equal(F,H)
        & not_equal(G,H)
        & sameBetweenness(D,C,E,E,H,G) )
     => ( congruent(G,H,F,C) ) ) ).
