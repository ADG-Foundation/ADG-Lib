%------------------------------------------------------------------------------
% File     : 7_Book_00EE_04_E048-10 (original name: 7_Book/00EE/04/E048-10.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/04/E048-10
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \parallel CD$; $AD \parallel BC$; $AB = BC$; $AC = BD$; $E$ is the midpoint of
%            $BA$; $B$, $F$, $A$ are collinear; $EG \perp DE$; $\angle[BC,BG] = \angle[BG,BF]$.
%            Non-degeneracy: $B$, $D$, $G$ are not collinear, $A \neq B$, $A \neq D$, \ldots (10 in all).
%            Order and orientation: $ABD$ and $ACD$ have the same orientation. Then $DE = EG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/04/E048-10.gex
%
% Status   : Theorem
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.0 s / 2.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    7
%            Number of premises      :   19 (   8 main;   10 non-degeneracy;    1 order/orientation)
%            Predicates used         : parallel, perpendicular, congruent, midpoint, collinear, fullAngle = ...,
%                                      sameOrientation, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; SQUARE A B C D; MIDPOINT E B A; LINE D E; ON_LINE F A B;
%            ON_TLINE E G D E; ANGLE_BISECTOR G C B F
%          : JGEX goal: SHOW: EQDISTANCE D E E G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 65 -> 18.
fof(c_7_book_00ee_04_e048_10,conjecture,
    ! [A,B,C,D,E,F,G] :
      ( ( parallel(A,B,C,D)
        & parallel(A,D,B,C)
        & congruent(A,B,B,C)
        & congruent(A,C,B,D)
        & midpoint(E,B,A)
        & collinear(B,F,A)
        & perpendicular(E,G,D,E)
        & fullAngle(B,C,B,G) = fullAngle(B,G,B,F)
        & sameOrientation(A,B,D,A,C,D)
        & not_collinear(B,D,G)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(D,E)
        & not_equal(E,G)
        & not_equal(B,G) )
     => ( congruent(D,E,E,G) ) ) ).
