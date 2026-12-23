%------------------------------------------------------------------------------
% File     : incenter_excenter (original name: incenter_excenter, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Incenter excenter
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AC,CD] = \angle[CD,BC]$; $\angle[AC,CE] = \angle[CE,BC]$. Non-degeneracy:
%            $C$, $D$, $E$ are not collinear, $A \neq C$, $C \neq D$, \ldots (5 in all). Then $CD \perp CE$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry incenter_excenter
%
% Status   : Theorem
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            8.6 s / 8.5 s; 24 / 48 cores: 0.4 s / 0.4 s; tuned 24-strategy portfolio, 24 cores: 0.4 s.
% Syntax   : Number of points        :    5
%            Number of premises      :    7 (   2 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., perpendicular, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: a b c = triangle a b c; d1 d2 d3 d = incenter2 d1 d2 d3 d a b c; e1 e2 e3 e =
%            excenter2 e1 e2 e3 e a b c ? perp d c c e
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-02 translation artefact $TRUE removed (a premise atom and a variable TRUE).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 9 -> 3.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 229 -> 9.
fof(incenter_excenter,conjecture,
    ! [A,B,C,D,E] :
      ( ( fullAngle(A,C,C,D) = fullAngle(C,D,B,C)
        & fullAngle(A,C,C,E) = fullAngle(C,E,B,C)
        & not_collinear(C,D,E)
        & not_equal(A,C)
        & not_equal(C,D)
        & not_equal(B,C)
        & not_equal(C,E) )
     => ( perpendicular(C,D,C,E) ) ) ).
