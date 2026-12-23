%------------------------------------------------------------------------------
% File     : 7_Book_00EE_11_E076-33 (original name: 7_Book/00EE/11/E076-33.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/11/E076-33
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $B$, $D$, $A$ are collinear; $BC = BD$; $AE \parallel BC$; $AD = AE$; $F$ is the
%            midpoint of $CE$. Non-degeneracy: $C$, $D$, $E$ are not collinear, $A \neq B$, $A \neq E$, \ldots
%            (6 in all). Then $\angle[BC,BF] = \angle[BF,BA]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/11/E076-33.gex
%
% Status   : Theorem
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.2 s / 1.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 6.7 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   11 (   5 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, parallel, midpoint, not_collinear, not_equal,
%                                      fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; LINE A B; LINE B C; ON_LINE D A B; EQDISTANCE B C B D;
%            ON_PLINE A E B C; EQDISTANCE A D A E; LINE E C; MIDPOINT F C E; LINE A F; LINE B F
%          : JGEX goal: SHOW: EQANGLE C B F F B A
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 41 -> 11.
fof(c_7_book_00ee_11_e076_33,conjecture,
    ! [B,D,A,C,E,F] :
      ( ( collinear(B,D,A)
        & congruent(B,C,B,D)
        & parallel(A,E,B,C)
        & congruent(A,D,A,E)
        & midpoint(F,C,E)
        & not_collinear(C,D,E)
        & not_equal(A,B)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,F)
        & not_equal(C,F) )
     => ( fullAngle(B,C,B,F) = fullAngle(B,F,B,A) ) ) ).
