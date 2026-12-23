%------------------------------------------------------------------------------
% File     : gclc_thm_0030_harmonic2 (original name: thm_0030_harmonic2.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Harmonic Points 2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_area_method.ax).
% English  : Assume that $L$, $A$, $B$ are collinear; $L$, $C$, $D$ are collinear; $K$, $A$, $D$ are
%            collinear; $K$, $B$, $C$ are collinear; $F$, $B$, $D$ are collinear; $F$, $K$, $L$ are collinear;
%            $G$, $A$, $C$ are collinear; $G$, $K$, $L$ are collinear. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $D$ are not collinear, $A$, $B$, $K$ are not collinear, \ldots (74 in all).
%            Then \texttt{harmonic(L,K,F,G)}.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0030_harmonic2.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   82 (   8 main;   74 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, not_collinear, not_equal, harmonic
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 30 32; point B 40 40; point C 48 28; point D 40 25; line AB A B;
%            line CD C D; intersec L AB CD; line AD A D; line BC B C; intersec K AD BC; line BD B D;
%            line KL K L; intersec F BD KL; line AC A C; intersec G AC KL; line lkfg L K
%          : Translated automatically.
%          : Goal: 2026-11-14 GCLC's goal with signed ratios (signedRatio, negate) or harmonic, faithful and
%            a single atom.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0030_harmonic2,conjecture,
    ! [L,A,B,C,D,K,F,G] :
      ( ( collinear(L,A,B)
        & collinear(L,C,D)
        & collinear(K,A,D)
        & collinear(K,B,C)
        & collinear(F,B,D)
        & collinear(F,K,L)
        & collinear(G,A,C)
        & collinear(G,K,L)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,K)
        & not_collinear(A,B,F)
        & not_collinear(A,B,G)
        & not_collinear(A,C,D)
        & not_collinear(A,C,L)
        & not_collinear(A,C,K)
        & not_collinear(A,C,F)
        & not_collinear(A,D,L)
        & not_collinear(A,D,F)
        & not_collinear(A,D,G)
        & not_collinear(A,L,K)
        & not_collinear(A,L,F)
        & not_collinear(A,L,G)
        & not_collinear(A,K,F)
        & not_collinear(A,K,G)
        & not_collinear(A,F,G)
        & not_collinear(B,C,D)
        & not_collinear(B,C,L)
        & not_collinear(B,C,F)
        & not_collinear(B,C,G)
        & not_collinear(B,D,L)
        & not_collinear(B,D,K)
        & not_collinear(B,D,G)
        & not_collinear(B,L,K)
        & not_collinear(B,L,F)
        & not_collinear(B,L,G)
        & not_collinear(B,K,F)
        & not_collinear(B,K,G)
        & not_collinear(B,F,G)
        & not_collinear(C,D,K)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,L,K)
        & not_collinear(C,L,F)
        & not_collinear(C,L,G)
        & not_collinear(C,K,F)
        & not_collinear(C,K,G)
        & not_collinear(C,F,G)
        & not_collinear(D,L,K)
        & not_collinear(D,L,F)
        & not_collinear(D,L,G)
        & not_collinear(D,K,F)
        & not_collinear(D,K,G)
        & not_collinear(D,F,G)
        & not_equal(A,B)
        & not_equal(C,D)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(K,L)
        & not_equal(A,C)
        & not_equal(A,L)
        & not_equal(A,K)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(B,L)
        & not_equal(B,K)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(C,L)
        & not_equal(C,K)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(D,L)
        & not_equal(D,K)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(L,F)
        & not_equal(L,G)
        & not_equal(K,F)
        & not_equal(K,G)
        & not_equal(F,G) )
     => ( harmonic(L,K,F,G) ) ) ).
