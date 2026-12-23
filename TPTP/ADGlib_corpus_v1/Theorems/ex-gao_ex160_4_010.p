%------------------------------------------------------------------------------
% File     : ex-gao_ex160_4_010 (original name: ex-gao/ex160/4/010.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/4/010
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \parallel CD$; $AD \parallel BC$; $AB \perp BC$; $AB = BC$; $BC = CD$; $CD = DA$;
%            $AC = BD$; $AC \perp BD$; $B$, $E$, $A$ are collinear; $F$ is the midpoint of $BA$;
%            $FG \perp DF$; $\angle[BG,BC] = \angle[BE,BG]$; $H$ is the foot of the perpendicular from $G$ to
%            $AB$. Non-degeneracy: $BD \nparallel BG$, $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not
%            collinear, \ldots (29 in all). Then $DF = GF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/4/010.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 14.0 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 5.6 s / 12.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 92.9 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   42 (  13 main;   29 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, perpendicular, congruent, collinear, midpoint, fullAngle = ...,
%                                      not_parallel, foot, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; SQUARE A B C D; ON_LINE E A B; MIDPOINT F B A;
%            LINE D F; ON_TLINE F G D F; LINE B G; EQANGLE G B C E B G; FOOT H G A B
%          : JGEX goal: SHOW: EQDISTANCE D F G F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 88 -> 42.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(ex_gao_ex160_4_010,conjecture,
    ! [A,B,C,D,E,F,G,H] :
      ( ( parallel(A,B,C,D)
        & parallel(A,D,B,C)
        & perpendicular(A,B,B,C)
        & congruent(A,B,B,C)
        & congruent(B,C,C,D)
        & congruent(C,D,D,A)
        & congruent(A,C,B,D)
        & perpendicular(A,C,B,D)
        & collinear(B,E,A)
        & midpoint(F,B,A)
        & perpendicular(F,G,D,F)
        & fullAngle(B,G,B,C) = fullAngle(B,E,B,G)
        & not_parallel(B,D,B,G)
        & foot(H,G,A,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,C,F)
        & not_collinear(A,D,F)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,G,H)
        & not_collinear(C,D,F)
        & not_collinear(F,G,H)
        & not_equal(E,A)
        & not_equal(H,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(B,H)
        & not_equal(C,D)
        & not_equal(C,F)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(F,G)
        & not_equal(F,H)
        & not_equal(G,H) )
     => ( congruent(D,F,G,F) ) ) ).
