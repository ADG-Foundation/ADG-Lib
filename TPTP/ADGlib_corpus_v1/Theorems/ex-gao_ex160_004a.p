%------------------------------------------------------------------------------
% File     : ex-gao_ex160_004a (original name: ex-gao/ex160/004a.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/004a
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$, $D$, $A$ are collinear; $B$, $E$, $A$ are collinear;
%            $\angle[BC,BD] = \angle[BD,BA]$; $\angle[CB,CE] = \angle[CE,CA]$; $F$, $H$, $A$ are collinear;
%            $C$, $H$, $B$ are collinear; $G$, $I$, $A$ are collinear; $C$, $I$, $B$ are collinear; $F$ is the
%            foot of the perpendicular from $A$ to $CE$; $G$ is the foot of the perpendicular from $A$ to
%            $BD$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $D \neq A$, $E \neq A$, \ldots (21 in
%            all). Then $BC \parallel FG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/004a.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 1.2 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 1.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 162.5 s / 183.2 s; tuned 24-strategy portfolio, 24 cores: 18.8 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   31 (  10 main;   21 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, fullAngle = ..., foot, not_collinear, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; TRIANGLE A B C; ON_LINE D A C; LINE B D;
%            ON_LINE E A B; LINE C E; EQANGLE C B D D B A; EQANGLE B C E E C A; FOOT F A C E; FOOT G A B D;
%            LINE F G; ON_LINE H A F; ON_LINE H B C; ON_LINE I A G; ON_LINE I B C
%          : JGEX goal: SHOW: PARALLEL B C F G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 120 -> 31.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(ex_gao_ex160_004a,conjecture,
    ! [C,D,A,B,E,F,H,G,I] :
      ( ( collinear(C,D,A)
        & collinear(B,E,A)
        & fullAngle(B,C,B,D) = fullAngle(B,D,B,A)
        & fullAngle(C,B,C,E) = fullAngle(C,E,C,A)
        & collinear(F,H,A)
        & collinear(C,H,B)
        & collinear(G,I,A)
        & collinear(C,I,B)
        & foot(F,A,C,E)
        & foot(G,A,B,D)
        & not_collinear(A,B,C)
        & not_equal(D,A)
        & not_equal(E,A)
        & not_equal(G,B)
        & not_equal(H,A)
        & not_equal(H,B)
        & not_equal(I,A)
        & not_equal(I,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,H)
        & not_equal(C,I)
        & not_equal(D,G)
        & not_equal(F,G)
        & not_equal(H,I) )
     => ( parallel(B,C,F,G) ) ) ).
