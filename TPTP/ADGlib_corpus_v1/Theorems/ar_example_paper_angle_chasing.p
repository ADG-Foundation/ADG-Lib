%------------------------------------------------------------------------------
% File     : ar_example_paper_angle_chasing (original name: ar_example_paper_angle_chasing, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Ar example paper angle chasing
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $A$, $B$ are collinear; $E$, $A$, $D$ are collinear; $E$, $B$, $C$ are
%            collinear; $F$, $C$, $D$ are collinear; $D$, $A$, $B$, $C$ are concyclic;
%            $\angle[AE,EX] = \angle[EX,BE]$; $\angle[AF,FX] = \angle[FX,DF]$. Non-degeneracy: $A$, $B$, $C$
%            are not collinear, $B$, $C$, $D$ are not collinear, $E$, $F$, $X$ are not collinear, \ldots (10
%            in all). Then $EX \perp FX$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry ar_example_paper_angle_chasing
%
% Status   : Theorem
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.1 s / 2.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 135.4 s / 63.7 s; tuned 24-strategy portfolio, 24 cores: 33.1 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   17 (   7 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, concyclic, fullAngle = ..., not_collinear, not_equal,
%                                      perpendicular
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: a b c = triangle a b c; d = on_circum d a b c; e = on_line e a d, on_line e b
%            c; f = on_line f a b, on_line f c d; x = angle_bisector x a e b, angle_bisector x a f d ? perp e
%            x x f
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 59 -> 15.
fof(ar_example_paper_angle_chasing,conjecture,
    ! [F,A,B,E,D,C,X] :
      ( ( collinear(F,A,B)
        & collinear(E,A,D)
        & collinear(E,B,C)
        & collinear(F,C,D)
        & concyclic(D,A,B,C)
        & fullAngle(A,E,E,X) = fullAngle(E,X,B,E)
        & fullAngle(A,F,F,X) = fullAngle(F,X,D,F)
        & not_collinear(A,B,C)
        & not_collinear(B,C,D)
        & not_collinear(E,F,X)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(B,E)
        & not_equal(D,F)
        & not_equal(E,X)
        & not_equal(F,X) )
     => ( perpendicular(E,X,F,X) ) ) ).
