%------------------------------------------------------------------------------
% File     : ex-gao_ex160_4_e08 (original name: ex-gao/ex160/4/e08.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/4/e08
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$, $D$, $B$ are collinear; $\angle[AD,AB] = \angle[AC,AD]$; $DE \parallel AC$; $B$,
%            $E$, $A$ are collinear; $EF \parallel BC$; $C$, $F$, $A$ are collinear. Non-degeneracy: $A$, $B$,
%            $C$ are not collinear, $A$, $E$, $F$ are not collinear, $C$, $D$, $E$ are not collinear, \ldots
%            (17 in all). Then $EA = FC$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/4/e08.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 0.2 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 124.6 s / 46.8 s; tuned 24-strategy portfolio, 24 cores: 4.7 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   23 (   6 main;   17 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, fullAngle = ..., parallel, not_collinear, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; TRIANGLE A B C; ON_LINE D B C; LINE A D;
%            EQANGLE D A B C A D; ON_PLINE D E A C; ON_LINE E A B; ON_PLINE E F B C; ON_LINE F A C
%          : JGEX goal: SHOW: EQDISTANCE E A F C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 38 -> 23.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(ex_gao_ex160_4_e08,conjecture,
    ! [C,D,B,A,E,F] :
      ( ( collinear(C,D,B)
        & fullAngle(A,D,A,B) = fullAngle(A,C,A,D)
        & parallel(D,E,A,C)
        & collinear(B,E,A)
        & parallel(E,F,B,C)
        & collinear(C,F,A)
        & not_collinear(A,B,C)
        & not_collinear(A,E,F)
        & not_collinear(C,D,E)
        & not_collinear(C,E,F)
        & not_equal(D,B)
        & not_equal(E,A)
        & not_equal(F,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,E)
        & not_equal(E,F) )
     => ( congruent(E,A,F,C) ) ) ).
