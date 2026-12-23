%------------------------------------------------------------------------------
% File     : ex-gao_ex160_102A (original name: ex-gao/ex160/102A.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/102A
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the midpoint of $AC$; $E$ is the midpoint of $AB$; $D$, $G$, $B$ are
%            collinear; $E$, $G$, $C$ are collinear; $C$, $M$, $B$ are collinear; $G$, $M$, $A$ are collinear.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $G$ are not collinear, $A$, $C$, $G$
%            are not collinear, \ldots (21 in all). Then $M$ is the midpoint of $BC$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/102A.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 1.5 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.9 s / 1.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 15.6 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   27 (   6 main;   21 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, collinear, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E G M; MIDPOINT D A C; MIDPOINT E A B;
%            INTERSECTION_LL G B D C E; INTERSECTION_LL M B C A G
%          : JGEX goal: SHOW: MIDPOINT M B C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 56 -> 27.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(ex_gao_ex160_102a,conjecture,
    ! [D,A,C,E,B,G,M] :
      ( ( midpoint(D,A,C)
        & midpoint(E,A,B)
        & collinear(D,G,B)
        & collinear(E,G,C)
        & collinear(C,M,B)
        & collinear(G,M,A)
        & not_collinear(A,B,C)
        & not_collinear(A,B,G)
        & not_collinear(A,C,G)
        & not_collinear(A,D,E)
        & not_collinear(A,D,G)
        & not_collinear(B,C,G)
        & not_collinear(D,E,G)
        & not_equal(G,B)
        & not_equal(G,C)
        & not_equal(M,B)
        & not_equal(M,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,M)
        & not_equal(D,E)
        & not_equal(D,G) )
     => ( midpoint(M,B,C) ) ) ).
