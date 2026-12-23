%------------------------------------------------------------------------------
% File     : gclc_thm_0292_Example92 (original name: thm_0292_Example92.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 92 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $OA = OB$; $O$, $X$, $Y$ are collinear; $OD = OA$; $D$, $O$, $Z$ are collinear;
%            $OC = OA$; $C$, $O$, $Z$ are collinear; $E$ is the foot of the perpendicular from $C$ to $AB$;
%            $F$ is the foot of the perpendicular from $D$ to $AB$. Order and orientation: $AEO$ and $BOF$
%            have the same orientation. Non-degeneracy: $A$, $B$, $D$ are not collinear, $A$, $B$, $C$ are
%            not collinear, $A$, $O$, $D$ are not collinear, \ldots (26 in all). Then $OE = OF$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0292_Example92.gcl
%
% Status   : Theorem
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 5.5 s / 5.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 104.6 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   35 (   8 main;   26 non-degeneracy;    1 order/orientation)
%            Predicates used         : congruent, collinear, foot, sameOrientation, not_collinear, not_equal
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 25 30; point B 105 30; point X 100 100; point Y 92 90; line xy X Y;
%            med m A B; intersec O m xy; circle k O A; point Z 80 80; line cd O Z; intersec2 D C k cd;
%            line ab A B; foot E C ab; foot F D ab
%          : Translated automatically.
%          : Fixed: 2026-12-21 added sameOrientation(A,E,O,B,O,F): the triangles AEO and BFO are mirror images
%            in the perpendicular bisector of AB, so the premise holds in every configuration (found in the
%            diagram-premise experiment of 2026-11-13); without it, Larus/geo gives up (ResourceOut, 119 s).
%          : Moved: 2026-12-21 from Unknown/gclc to Theorems: proved by Larus/geo (default strategy) in 2.7 s.
%          : Reduced: 2026-12-21 premise cut by ADGlibProver -cut, main premises kept: 164 -> 35.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0292_example92,conjecture,
    ! [O,A,B,X,Y,D,Z,C,E,F] :
      ( ( congruent(O,A,O,B)
        & collinear(O,X,Y)
        & congruent(O,D,O,A)
        & collinear(D,O,Z)
        & congruent(O,C,O,A)
        & collinear(C,O,Z)
        & foot(E,C,A,B)
        & foot(F,D,A,B)
        & sameOrientation(A,E,O,B,O,F)
        & not_collinear(A,B,D)
        & not_collinear(A,B,C)
        & not_collinear(A,O,D)
        & not_collinear(A,D,C)
        & not_collinear(A,D,F)
        & not_collinear(B,C,E)
        & not_equal(X,Y)
        & not_equal(O,Z)
        & not_equal(A,B)
        & not_equal(A,O)
        & not_equal(A,D)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(B,O)
        & not_equal(B,D)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(O,D)
        & not_equal(O,C)
        & not_equal(O,E)
        & not_equal(O,F)
        & not_equal(D,C)
        & not_equal(D,F)
        & not_equal(C,E) )
     => ( congruent(O,E,O,F) ) ) ).
