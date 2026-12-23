%------------------------------------------------------------------------------
% File     : 2018_sl_g4a (original name: 2018_sl_g4a, larger_imo_eval.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2018, G4a
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $A1B1C1$; $Z$, $A$, $A2$ are collinear; $T$, $A1$, $A2$
%            are collinear; $Z$, $B$, $B2$ are collinear; $T$, $B1$, $B2$ are collinear; $T$, $C1$, $C2$ are
%            collinear; $AB1 = AT$; $AC1 = AT$; $A1B = BT$; $A1C = CT$; $A1O = A2O$; $A1O = B2O$; $A1O = C2O$;
%            $BC1 = BT$; $CT = B1C$; $AB \perp C1T$; $AC \perp B1T$; $A1T \perp BC$. Non-degeneracy: $A1$,
%            $B1$, $C1$ are not collinear, $A$, $C$, $B1$ are not collinear, $B$, $C$, $A1$ are not collinear,
%            \ldots (61 in all). Order and orientation: $AA2B1$ and $B1CC2$ have the same orientation; \ldots
%            (8 in all). Then $Z$, $C$, $C2$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/larger_imo_eval.txt, entry 2018_sl_g4a
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo; Larus 82d3d2c9 + ADGlib renames, all axioms), 200 s, 48-core server: 19.1 s;
%            the proofs are checked by Rocq 9.3 (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 15.5 s / 17.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   12
%            Number of premises      :   87 (  18 main;   61 non-degeneracy;    8 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, perpendicular, sameOrientation,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset larger_imo_eval.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid dataset larger_imo_eval.txt: Collection of IMO shortlist problems that were part of the
%            new_benchmark_50 from the original Newclid codebase, but with the JGEX formulations made by the
%            Newclid team.
%          : Newclid statement: a b c = triangle a b c; t = free t; a1 = reflect a1 t b c; b1 = reflect b1 t a
%            c; c1 = reflect c1 t a b; o = circle o a1 b1 c1; a2 = on_line a2 a1 t, on_circle a2 o a1; b2 =
%            on_line b2 b1 t, on_circle b2 o a1; c2 = on_line c2 c1 t, on_circle c2 o a1; z = on_line z a a2,
%            on_line z b b2 ? coll z c c2
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by Larus/geo (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 317 -> 87.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_2018_sl_g4a,conjecture,
    ! [O,A1,B1,C1,Z,A,A2,T,B,B2,C2,C] :
      ( ( circumcenter(O,A1,B1,C1)
        & collinear(Z,A,A2)
        & collinear(T,A1,A2)
        & collinear(Z,B,B2)
        & collinear(T,B1,B2)
        & collinear(T,C1,C2)
        & congruent(A,B1,A,T)
        & congruent(A,C1,A,T)
        & congruent(A1,B,B,T)
        & congruent(A1,C,C,T)
        & congruent(A1,O,A2,O)
        & congruent(A1,O,B2,O)
        & congruent(A1,O,C2,O)
        & congruent(B,C1,B,T)
        & congruent(C,T,B1,C)
        & perpendicular(A,B,C1,T)
        & perpendicular(A,C,B1,T)
        & perpendicular(A1,T,B,C)
        & sameOrientation(A,A2,B1,B1,C,C2)
        & sameOrientation(A,B1,C,A,C,T)
        & sameOrientation(A1,B,C,B,T,C)
        & sameOrientation(A,B1,T,B1,C2,O)
        & sameOrientation(A2,B1,O,B1,C,T)
        & sameOrientation(A1,B,B2,A1,C,C2)
        & sameOrientation(A1,B2,O,A1,T,C)
        & sameOrientation(A1,B,T,A1,O,C2)
        & not_collinear(A1,B1,C1)
        & not_collinear(A,C,B1)
        & not_collinear(B,C,A1)
        & not_collinear(Z,B1,B2)
        & not_collinear(Z,B2,C2)
        & not_collinear(A1,B1,C2)
        & not_collinear(A1,C1,A2)
        & not_collinear(A1,A2,B2)
        & not_collinear(A1,A2,C2)
        & not_collinear(A1,B2,C2)
        & not_equal(A,A2)
        & not_equal(A1,A2)
        & not_equal(B,B2)
        & not_equal(B1,B2)
        & not_equal(C1,C2)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A1,O)
        & not_equal(A1,T)
        & not_equal(B,C)
        & not_equal(B1,T)
        & not_equal(C1,T)
        & not_equal(A,O)
        & not_equal(A,T)
        & not_equal(A,Z)
        & not_equal(A,B1)
        & not_equal(A,C1)
        & not_equal(B,O)
        & not_equal(B,T)
        & not_equal(B,Z)
        & not_equal(B,A1)
        & not_equal(B,C1)
        & not_equal(C,O)
        & not_equal(C,T)
        & not_equal(C,A1)
        & not_equal(C,B1)
        & not_equal(C,C2)
        & not_equal(O,B1)
        & not_equal(O,C1)
        & not_equal(O,A2)
        & not_equal(O,B2)
        & not_equal(O,C2)
        & not_equal(T,A2)
        & not_equal(T,B2)
        & not_equal(T,C2)
        & not_equal(Z,B1)
        & not_equal(Z,A2)
        & not_equal(Z,B2)
        & not_equal(Z,C2)
        & not_equal(A1,B1)
        & not_equal(A1,C1)
        & not_equal(A1,B2)
        & not_equal(A1,C2)
        & not_equal(B1,C1)
        & not_equal(B1,A2)
        & not_equal(B1,C2)
        & not_equal(C1,A2)
        & not_equal(C1,B2)
        & not_equal(A2,B2)
        & not_equal(A2,C2)
        & not_equal(B2,C2) )
     => ( collinear(Z,C,C2) ) ) ).
