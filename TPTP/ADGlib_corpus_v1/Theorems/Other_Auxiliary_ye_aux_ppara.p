%------------------------------------------------------------------------------
% File     : Other_Auxiliary_ye_aux_ppara (original name: Other/Auxiliary/ye_aux/ppara.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/Auxiliary/ye_aux/ppara
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \parallel CD$; $DA = BC$; $BE \parallel AD$; $D$, $E$, $C$ are collinear.
%            Non-degeneracy: $A$, $B$, $E$ are not collinear, $E \neq C$, $A \neq B$, \ldots (9 in all). Then
%            $\angle[AD,AB] = \angle[BA,BC]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/Auxiliary/ye_aux/ppara.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 0.1 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.4 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 79.9 s / 80.0 s; tuned 24-strategy portfolio, 24 cores: 1.2 s.
% Syntax   : Number of points        :    5
%            Number of premises      :   13 (   4 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, congruent, collinear, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E; TRAPEZOID A B C D; EQDISTANCE D A B C; ON_PLINE B E A D;
%            ON_LINE E C D
%          : JGEX goal: SHOW: EQANGLE D A B A B C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 23 -> 13.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(other_auxiliary_ye_aux_ppara,conjecture,
    ! [A,B,C,D,E] :
      ( ( parallel(A,B,C,D)
        & congruent(D,A,B,C)
        & parallel(B,E,A,D)
        & collinear(D,E,C)
        & not_collinear(A,B,E)
        & not_equal(E,C)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(D,E) )
     => ( fullAngle(A,D,A,B) = fullAngle(B,A,B,C) ) ) ).
