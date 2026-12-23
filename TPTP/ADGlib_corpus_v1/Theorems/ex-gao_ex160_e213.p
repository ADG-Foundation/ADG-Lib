%------------------------------------------------------------------------------
% File     : ex-gao_ex160_e213 (original name: ex-gao/ex160/e213.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/e213
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the midpoint of $AB$; $E$ is the midpoint of $CA$; $E$, $F$, $D$ are
%            collinear; $\angle[BC,BF] = \angle[BF,BA]$. Non-degeneracy: $A$, $B$, $F$ are not collinear, $B$,
%            $D$, $F$ are not collinear, $F \neq D$, \ldots (11 in all). Then $AF \perp BF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/e213.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 0.3 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 50.4 s / 35.9 s; tuned 24-strategy portfolio, 24 cores: 6.5 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   15 (   4 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, collinear, fullAngle = ..., not_collinear, not_equal,
%                                      perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; TRIANGLE A B C; MIDPOINT D A B; MIDPOINT E C A; LINE D E;
%            ON_LINE F D E; LINE B F; EQANGLE C B F F B A; LINE F A
%          : JGEX goal: SHOW: PERPENDICULAR A F B F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 36 -> 15.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(ex_gao_ex160_e213,conjecture,
    ! [D,A,B,E,C,F] :
      ( ( midpoint(D,A,B)
        & midpoint(E,C,A)
        & collinear(E,F,D)
        & fullAngle(B,C,B,F) = fullAngle(B,F,B,A)
        & not_collinear(A,B,F)
        & not_collinear(B,D,F)
        & not_equal(F,D)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,F)
        & not_equal(D,E) )
     => ( perpendicular(A,F,B,F) ) ) ).
