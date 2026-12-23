%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_more_E023-19 (original name: 6_GDD_FULL/more/E023-19.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/more/E023-19
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA \perp CB$; $D$, $E$, $C$ are collinear; $B$, $F$, $A$ are collinear;
%            $\angle[AB,AE] = \angle[AE,AC]$; $\angle[CD,CF] = \angle[CF,CB]$; $C$, $G$, $B$ are collinear;
%            $E$, $G$, $A$ are collinear; $D$ is the foot of the perpendicular from $C$ to $AB$.
%            Non-degeneracy: $AE \nparallel CF$, $D \neq A$, $E \neq C$, \ldots (13 in all). Then
%            $EF \parallel CB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/more/E023-19.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 5.8 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.7 s / 2.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 8.3 s; tuned 24-strategy portfolio, 24 cores: 17.9 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   21 (   8 main;   13 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, collinear, fullAngle = ..., not_parallel, foot,
%                                      not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; R_TRIANGLE C A B; FOOT D C A B; ON_LINE E C D;
%            ON_LINE F A B; EQANGLE B A E E A C; EQANGLE D C F F C B; ON_LINE G B C; ON_LINE G A E
%          : JGEX goal: SHOW: PARALLEL E F C B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 58 -> 21.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_6_gdd_full_more_e023_19,conjecture,
    ! [C,A,B,D,E,F,G] :
      ( ( perpendicular(C,A,C,B)
        & collinear(D,E,C)
        & collinear(B,F,A)
        & fullAngle(A,B,A,E) = fullAngle(A,E,A,C)
        & fullAngle(C,D,C,F) = fullAngle(C,F,C,B)
        & collinear(C,G,B)
        & collinear(E,G,A)
        & not_parallel(A,E,C,F)
        & foot(D,C,A,B)
        & not_equal(D,A)
        & not_equal(E,C)
        & not_equal(F,A)
        & not_equal(G,B)
        & not_equal(G,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(C,F)
        & not_equal(E,F) )
     => ( parallel(E,F,C,B) ) ) ).
