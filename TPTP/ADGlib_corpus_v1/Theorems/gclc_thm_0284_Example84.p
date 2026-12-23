%------------------------------------------------------------------------------
% File     : gclc_thm_0284_Example84 (original name: thm_0284_Example84.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 84 from [Cho88] (part 1 of 2)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_area_method.ax, ADGlib_constants.ax).
% English  : Assume that $DC \parallel AB$; $DA \parallel BC$; $H$, $B$, $C$ are collinear; $O$, $A$, $C$ are
%            collinear; $O$, $B$, $D$ are collinear; $F$, $O$, $H$ are collinear; $FC \parallel AB$; $G$, $O$,
%            $H$ are collinear; $G$, $A$, $B$ are collinear; $E$, $O$, $H$ are collinear; $EA \parallel BC$.
%            Non-degeneracy: $A$, $B$, $D$ are not collinear, $A$, $D$, $O$ are not collinear, $A$, $O$, $G$
%            are not collinear, \ldots (13 in all). Then $\mathit{signedRatio(E,F,G,H)} = 1$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0284_Example84.gcl
%
% Status   : Theorem
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.9 s / 1.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 13.2 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   24 (  11 main;   13 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, collinear, not_collinear, not_equal, signedRatio = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 30 30; point B 110 30; point C 90 80; line ab A B; line bc B C;
%            parallel cd C ab; parallel ad A bc; intersec D cd ad; online H B C; line bd B D; line ac A C;
%            intersec O ac bd; line oh O H; intersec F oh cd; intersec G oh ab; intersec E oh ad
%          : Translated automatically.
%          : Part: 1 of 2: the goal of thm_0284_Example84 split into single atoms
%          : Goal: 2026-11-14 GCLC's goal with signed ratios (signedRatio, negate) or harmonic, faithful and
%            a single atom.
%          : 2026-11-23 proved in parts (the steps of a hand-reconstructed area-method proof) and as a whole with
%            only the needed axioms (see _needed_axioms); not proved with ADGlib + ADGlib_area_method (casc, 600
%            s); moved from Unknown/gclc; premises cut via the step proofs: 115 -> 41.
%          : 2026-11-25 premises: ground cut with the needed axioms (points as constants, each premise a
%            hypothesis) 41 -> 38.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 38 -> 23.
fof(gclc_thm_0284_example84,conjecture,
    ! [D,C,A,B,H,O,F,G,E] :
      ( ( parallel(D,C,A,B)
        & parallel(D,A,B,C)
        & collinear(H,B,C)
        & collinear(O,A,C)
        & collinear(O,B,D)
        & collinear(F,O,H)
        & parallel(F,C,A,B)
        & collinear(G,O,H)
        & collinear(G,A,B)
        & collinear(E,O,H)
        & parallel(E,A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,D,O)
        & not_collinear(A,O,G)
        & not_collinear(B,H,O)
        & not_equal(B,C)
        & not_equal(A,C)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(C,F)
        & not_equal(D,E)
        & not_equal(H,G)
        & not_equal(D,C) )
     => ( signedRatio(E,F,G,H) = one ) ) ).
