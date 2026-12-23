%------------------------------------------------------------------------------
% File     : imo_sl_2018_g4 (original name: imo_sl_2018_g4, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2018, G4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $A1B1C1$; $X$, $A$, $A2$ are collinear; $T$, $A1$, $A2$
%            are collinear; $T$, $B1$, $B2$ are collinear; $AB1 = AT$; $AC1 = AT$; $A1B = BT$; $A1C = CT$;
%            $A1O = A2O$; $BC1 = BT$; $B2O = B1O$; $CT = B1C$; $OX = A2O$; $AB \perp C1T$; $AC \perp B1T$;
%            $A1T \perp BC$. Non-degeneracy: $A1$, $B1$, $C1$ are not collinear, $A$, $B$, $C1$ are not
%            collinear, $A$, $X$, $C1$ are not collinear, \ldots (37 in all). Then $X$, $B$, $B2$ are
%            collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2018_g4
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo; Larus 82d3d2c9 + ADGlib renames, all axioms), 200 s, 48-core server: 22.6 s;
%            the proofs are checked by Rocq 9.3 (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 18.3 s / 8.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 113.2 s.
% Syntax   : Number of points        :   11
%            Number of premises      :   53 (  16 main;   37 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, perpendicular, not_collinear,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid statement: a b c = triangle a b c; t = free d; a1 = reflect a1 t b c; b1 = reflect b1 t c
%            a; c1 = reflect c1 t a b; o = circle o a1 b1 c1; a2 = intersection_lc a2 t o a1; b2 =
%            intersection_lc b2 t o b1; x = intersection_lc x a o a2 ? coll x b b2
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by Larus/geo (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 246 -> 53.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2018_g4,conjecture,
    ! [O,A1,B1,C1,X,A,A2,T,B2,B,C] :
      ( ( circumcenter(O,A1,B1,C1)
        & collinear(X,A,A2)
        & collinear(T,A1,A2)
        & collinear(T,B1,B2)
        & congruent(A,B1,A,T)
        & congruent(A,C1,A,T)
        & congruent(A1,B,B,T)
        & congruent(A1,C,C,T)
        & congruent(A1,O,A2,O)
        & congruent(B,C1,B,T)
        & congruent(B2,O,B1,O)
        & congruent(C,T,B1,C)
        & congruent(O,X,A2,O)
        & perpendicular(A,B,C1,T)
        & perpendicular(A,C,B1,T)
        & perpendicular(A1,T,B,C)
        & not_collinear(A1,B1,C1)
        & not_collinear(A,B,C1)
        & not_collinear(A,X,C1)
        & not_collinear(T,A1,C1)
        & not_collinear(T,B1,C1)
        & not_collinear(A1,C1,A2)
        & not_collinear(A1,C1,B2)
        & not_equal(A,A2)
        & not_equal(A1,A2)
        & not_equal(B1,B2)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A1,O)
        & not_equal(A1,T)
        & not_equal(A2,O)
        & not_equal(B,C)
        & not_equal(B1,O)
        & not_equal(B1,T)
        & not_equal(A,T)
        & not_equal(A,X)
        & not_equal(A,B1)
        & not_equal(A,C1)
        & not_equal(B,T)
        & not_equal(B,X)
        & not_equal(B,A1)
        & not_equal(B,C1)
        & not_equal(B,B2)
        & not_equal(O,X)
        & not_equal(O,C1)
        & not_equal(O,B2)
        & not_equal(T,C1)
        & not_equal(X,A1)
        & not_equal(X,C1)
        & not_equal(X,A2)
        & not_equal(X,B2)
        & not_equal(A1,B1)
        & not_equal(B1,C1) )
     => ( collinear(X,B,B2) ) ) ).
