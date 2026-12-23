%------------------------------------------------------------------------------
% File     : ar_example_paper_distance_chasing (original name: ar_example_paper_distance_chasing, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Ar example paper distance chasing
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $B$, $C$ are collinear; $J$, $B$, $C$ are collinear;
%            $\angle[AB,BD] = \angle[BD,BC]$; $\angle[AB,BH] = \angle[BH,BC]$;
%            $\angle[AC,CD] = \angle[CD,BC]$; $\angle[AC,CH] = \angle[CH,BC]$; $BC \perp DF$; $BC \perp HJ$.
%            Non-degeneracy: $B$, $D$, $H$ are not collinear, $C$, $D$, $H$ are not collinear, $C$, $H$, $J$
%            are not collinear, \ldots (12 in all). Order and orientation: $BEF$ and $HIJ$ have the same
%            orientation. Then $BF = CJ$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry ar_example_paper_distance_chasing
%
% Status   : Theorem
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 9.5 s / 12.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 123.9 s; tuned 24-strategy portfolio, 24 cores: 33.9 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   21 (   8 main;   12 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., perpendicular,
%                                      sameOrientation, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: a b c = triangle a b c; f g e d = incenter2 f g e d a b c; j k i h = excenter2
%            j k i h a b c ? cong c j f b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameside(F,B,C,J,B,C)
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 21 -> 15.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 239 -> 21.
fof(ar_example_paper_distance_chasing,conjecture,
    ! [E,A,B,I,C,F,J,D,H] :
      ( ( collinear(F,B,C)
        & collinear(J,B,C)
        & fullAngle(A,B,B,D) = fullAngle(B,D,B,C)
        & fullAngle(A,B,B,H) = fullAngle(B,H,B,C)
        & fullAngle(A,C,C,D) = fullAngle(C,D,B,C)
        & fullAngle(A,C,C,H) = fullAngle(C,H,B,C)
        & perpendicular(B,C,D,F)
        & perpendicular(B,C,H,J)
        & sameOrientation(B,E,F,H,I,J)
        & not_collinear(B,D,H)
        & not_collinear(C,D,H)
        & not_collinear(C,H,J)
        & not_equal(B,C)
        & not_equal(D,F)
        & not_equal(H,J)
        & not_equal(A,B)
        & not_equal(B,D)
        & not_equal(B,H)
        & not_equal(A,C)
        & not_equal(C,D)
        & not_equal(C,H) )
     => ( congruent(B,F,C,J) ) ) ).
