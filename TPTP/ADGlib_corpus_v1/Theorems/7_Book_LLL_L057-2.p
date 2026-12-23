%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L057-2 (original name: 7_Book/LLL/L057-2.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L057-2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$, $F$, $A$ are collinear; $FE \parallel AB$; $E$ is the foot of the perpendicular
%            from $C$ to $AD$; $\angle[AC,AD] = \angle[AD,AB]$. Non-degeneracy: $A$, $E$, $F$ are not
%            collinear, $C$, $E$, $F$ are not collinear, $E \neq A$, \ldots (10 in all). Then $FE = FC$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L057-2.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 0.2 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 27.2 s / 8.4 s; tuned 24-strategy portfolio, 24 cores: 4.3 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   14 (   4 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, parallel, foot, not_collinear, not_equal, fullAngle = ...,
%                                      congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; FOOT E C A D; INTERSECTION_LP F A C E A B
%          : JGEX goal: SHOW: EQDISTANCE F E F C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Fixed: 2026-11-12 added fullAngle(A,C,A,D) = fullAngle(A,D,A,B): AD bisects angle CAB; the
%            hypothesis was missing; without it the goal is false in some diagram (numerical check,
%            conj_check_1111)
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 37 -> 14.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_lll_l057_2,conjecture,
    ! [C,F,A,E,B,D] :
      ( ( collinear(C,F,A)
        & parallel(F,E,A,B)
        & foot(E,C,A,D)
        & not_collinear(A,E,F)
        & not_collinear(C,E,F)
        & not_equal(E,A)
        & not_equal(F,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(E,F)
        & fullAngle(A,C,A,D) = fullAngle(A,D,A,B) )
     => ( congruent(F,E,F,C) ) ) ).
