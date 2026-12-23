%------------------------------------------------------------------------------
% File     : ex-gao_ex160_204 (original name: ex-gao/ex160/204.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/204
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the circumcenter of $ABC$; $DE = DA$; $B$, $F$, $A$ are collinear; $E$, $F$,
%            $C$ are collinear; $E$, $G$, $A$ are collinear; $C$, $G$, $B$ are collinear; $C$, $H$, $B$ are
%            collinear; $B$, $I$, $A$ are collinear; $\angle[FA,FH] = \angle[FH,FC]$;
%            $\angle[GI,GA] = \angle[GB,GI]$; $H$, $J$, $F$ are collinear; $I$, $J$, $G$ are collinear; $E$,
%            $K$, $A$ are collinear; $H$, $K$, $F$ are collinear. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $E$ are not collinear, $G$, $H$, $J$ are not collinear, \ldots (37 in all).
%            Then $GI \perp FH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/204.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 3.7 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.5 s / 2.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   11
%            Number of premises      :   51 (  14 main;   37 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, collinear, fullAngle = ..., not_collinear,
%                                      not_equal, perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I J K; CIRCUMCENTER D A B C; LINE A B; LINE B C;
%            ON_CIRCLE E D A; LINE C E; LINE E A; ON_LINE F A B; ON_LINE F C E; ON_LINE G A E; ON_LINE G B C;
%            ON_LINE H B C; LINE F H; ON_LINE I A B; LINE G I; EQANGLE A F H H F C; EQANGLE I G A B G I;
%            ON_LINE J F H; ON_LINE J G I; ON_LINE K A E; ON_LINE K F H
%          : JGEX goal: SHOW: PERPENDICULAR G I F H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 216 -> 51.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(ex_gao_ex160_204,conjecture,
    ! [D,A,B,C,E,F,G,H,I,J,K] :
      ( ( circumcenter(D,A,B,C)
        & congruent(D,E,D,A)
        & collinear(B,F,A)
        & collinear(E,F,C)
        & collinear(E,G,A)
        & collinear(C,G,B)
        & collinear(C,H,B)
        & collinear(B,I,A)
        & fullAngle(F,A,F,H) = fullAngle(F,H,F,C)
        & fullAngle(G,I,G,A) = fullAngle(G,B,G,I)
        & collinear(H,J,F)
        & collinear(I,J,G)
        & collinear(E,K,A)
        & collinear(H,K,F)
        & not_collinear(A,B,C)
        & not_collinear(A,B,E)
        & not_collinear(G,H,J)
        & not_collinear(G,H,K)
        & not_equal(F,A)
        & not_equal(F,C)
        & not_equal(G,A)
        & not_equal(G,B)
        & not_equal(H,B)
        & not_equal(I,A)
        & not_equal(J,F)
        & not_equal(J,G)
        & not_equal(K,A)
        & not_equal(K,F)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,G)
        & not_equal(C,H)
        & not_equal(D,E)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(E,K)
        & not_equal(F,H)
        & not_equal(G,H)
        & not_equal(G,I)
        & not_equal(G,K)
        & not_equal(H,J)
        & not_equal(H,K)
        & not_equal(I,J)
        & not_equal(J,K) )
     => ( perpendicular(G,I,F,H) ) ) ).
