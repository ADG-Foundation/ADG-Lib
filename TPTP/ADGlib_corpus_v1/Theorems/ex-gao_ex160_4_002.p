%------------------------------------------------------------------------------
% File     : ex-gao_ex160_4_002 (original name: ex-gao/ex160/4/002.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/4/002
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DA = DB$; $DA = AB$; $EA = EC$; $EA = AC$; $F$ is the midpoint of $BD$; $G$ is the
%            midpoint of $CB$; $H$ is the midpoint of $EC$. Non-degeneracy: $A$, $B$, $D$ are not collinear,
%            $A \neq B$, $A \neq C$, \ldots (13 in all). Order and orientation: $ABD$ and $AEC$ have the same
%            orientation; \ldots (2 in all). Then $FG = HG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/4/002.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 0.9 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 121.3 s; tuned 24-strategy portfolio, 24 cores: 8.8 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   22 (   7 main;   13 non-degeneracy;    2 order/orientation)
%            Predicates used         : congruent, midpoint, not_collinear, not_equal, sameOrientation
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; TRIANGLE A B C; EQ_TRIANGLE D A B; EQ_TRIANGLE E A C;
%            MIDPOINT F B D; MIDPOINT G C B; MIDPOINT H E C; LINE F G; LINE G H; LINE H F
%          : JGEX goal: SHOW: EQDISTANCE F G H G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation premises from the diagram: sameOrientation facts that Newclid's
%            proof checks numerically (sameclock), and those JGEX's GDD prover reads off its drawing in
%            triangle congruence/similarity steps; each holds in JGEX's drawing.
%          : 2026-11-28: added sameOrientation(A,B,D,A,E,C) (ABD and AEC have the same orientation): a
%            configuration left to JGEX's drawing (numerical validation).
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 94 -> 22.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(ex_gao_ex160_4_002,conjecture,
    ! [D,A,B,E,C,F,G,H] :
      ( ( congruent(D,A,D,B)
        & congruent(D,A,A,B)
        & congruent(E,A,E,C)
        & congruent(E,A,A,C)
        & midpoint(F,B,D)
        & midpoint(G,C,B)
        & midpoint(H,E,C)
        & sameOrientation(A,B,D,A,E,C)
        & not_collinear(A,B,D)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,H)
        & not_equal(D,F)
        & not_equal(E,H)
        & sameOrientation(A,B,E,A,D,C) )
     => ( congruent(F,G,H,G) ) ) ).
