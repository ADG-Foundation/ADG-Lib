%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_41-60_42 (original name: 6_GDD_FULL/41-60/42.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/41-60/42
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AD] = \angle[AD,AC]$; $\angle[BA,BD] = \angle[BD,BC]$;
%            $\angle[CA,CD] = \angle[CD,CB]$; $H$ is the midpoint of $CB$; $E$ is the foot of the
%            perpendicular from $A$ to $BC$; $F$ is the foot of the perpendicular from $B$ to $AD$; $G$ is the
%            foot of the perpendicular from $C$ to $AD$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$,
%            $B$, $D$ are not collinear, $A$, $B$, $E$ are not collinear, \ldots (76 in all). Then $H$, $E$,
%            $F$, $G$ are concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/41-60/42.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   83 (   7 main;   76 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., midpoint, foot, not_collinear, not_equal, concyclic
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; TRIANGLE A B C; INCENTER D A B C; FOOT E A B C;
%            LINE A D; FOOT F B A D; FOOT G C A D; MIDPOINT H C B
%          : JGEX goal: SHOW: CYCLIC E F G H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_6_gdd_full_41_60_42,conjecture,
    ! [A,B,D,C,H,E,F,G] :
      ( ( fullAngle(A,B,A,D) = fullAngle(A,D,A,C)
        & fullAngle(B,A,B,D) = fullAngle(B,D,B,C)
        & fullAngle(C,A,C,D) = fullAngle(C,D,C,B)
        & midpoint(H,C,B)
        & foot(E,A,B,C)
        & foot(F,B,A,D)
        & foot(G,C,A,D)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,B,G)
        & not_collinear(A,B,H)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,C,G)
        & not_collinear(A,C,H)
        & not_collinear(A,D,E)
        & not_collinear(A,D,H)
        & not_collinear(A,E,F)
        & not_collinear(A,E,G)
        & not_collinear(A,E,H)
        & not_collinear(A,F,H)
        & not_collinear(A,G,H)
        & not_collinear(B,C,D)
        & not_collinear(B,C,F)
        & not_collinear(B,C,G)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,D,H)
        & not_collinear(B,E,F)
        & not_collinear(B,E,G)
        & not_collinear(B,F,G)
        & not_collinear(B,F,H)
        & not_collinear(B,G,H)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,D,H)
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_collinear(C,F,G)
        & not_collinear(C,F,H)
        & not_collinear(C,G,H)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_collinear(D,E,H)
        & not_collinear(D,F,H)
        & not_collinear(D,G,H)
        & not_collinear(E,F,G)
        & not_collinear(E,F,H)
        & not_collinear(E,G,H)
        & not_collinear(F,G,H)
        & not_equal(E,B)
        & not_equal(F,A)
        & not_equal(G,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,H)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(B,H)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(C,H)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(D,H)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(E,H)
        & not_equal(F,G)
        & not_equal(F,H)
        & not_equal(G,H) )
     => ( (concyclic(H,E,F,G)) ) ) ).
