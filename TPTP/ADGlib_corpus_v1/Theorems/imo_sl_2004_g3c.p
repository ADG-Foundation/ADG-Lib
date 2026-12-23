%------------------------------------------------------------------------------
% File     : imo_sl_2004_g3c (original name: imo_sl_2004_g3c, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2004, G3c
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$ is the circumcenter of $ABD$; $F$ is the circumcenter of $ACD$; $O$ is the
%            circumcenter of $ABC$; $G$, $A$, $B$ are collinear; $X$, $A$, $B$ are collinear; $H$, $A$, $C$
%            are collinear; $Y$, $A$, $C$ are collinear; $O$, $A$, $D$ are collinear; $D$, $B$, $C$ are
%            collinear; $AB = AH$; $AC = AG$; $BX = CX$; $XY = CX$; $XY = CY$. Non-degeneracy: $A$, $B$, $C$
%            are not collinear, $A$, $B$, $D$ are not collinear, $A$, $C$, $D$ are not collinear, \ldots (57
%            in all). Order and orientation: $ABO$ and $BXY$ have the same orientation. Then $FG \perp GH$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2004_g3c
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo; Larus 82d3d2c9 + ADGlib renames, all axioms), 200 s, 48-core server: 22.5 s;
%            one of its two Rocq proofs is checked by Rocq 9.3 (the other: over 600 s) (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 22.4 s / 21.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   11
%            Number of premises      :   72 (  14 main;   57 non-degeneracy;    1 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, sameOrientation, not_collinear,
%                                      not_equal, perpendicular
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid dataset imo_sl.txt: Collection of 172 problems from old IMO exams or IMO shortlists
%            gathered by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of
%            problems for the new system. The ones that could not be solved by DDAR alone were filtered and
%            added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: c x y = ieq_triangle c x y; b = on_circle b x c; a = on_line a x b, on_line a
%            y c; o = circle o a b c; d = intersection_ll d a o b c; e = circle e a b d; f = circle f a c d; g
%            = on_line g a b, on_circle g a c; h = on_line h a c, on_circle h a b ? perp f g g h
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by Larus/geo (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 233 -> 72.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2004_g3c,conjecture,
    ! [E,A,B,D,F,C,O,G,X,H,Y] :
      ( ( circumcenter(E,A,B,D)
        & circumcenter(F,A,C,D)
        & circumcenter(O,A,B,C)
        & collinear(G,A,B)
        & collinear(X,A,B)
        & collinear(H,A,C)
        & collinear(Y,A,C)
        & collinear(O,A,D)
        & collinear(D,B,C)
        & congruent(A,B,A,H)
        & congruent(A,C,A,G)
        & congruent(B,X,C,X)
        & congruent(X,Y,C,X)
        & congruent(X,Y,C,Y)
        & sameOrientation(A,B,O,B,X,Y)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,C,D)
        & not_collinear(A,C,F)
        & not_collinear(A,F,X)
        & not_collinear(A,F,Y)
        & not_collinear(A,O,X)
        & not_collinear(B,C,G)
        & not_collinear(B,C,H)
        & not_collinear(B,E,H)
        & not_collinear(B,E,O)
        & not_collinear(C,F,G)
        & not_collinear(C,F,O)
        & not_collinear(C,O,X)
        & not_collinear(D,E,O)
        & not_collinear(D,F,O)
        & not_collinear(E,F,G)
        & not_collinear(E,F,H)
        & not_collinear(F,X,Y)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,X)
        & not_equal(C,X)
        & not_equal(C,Y)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(A,H)
        & not_equal(A,O)
        & not_equal(A,X)
        & not_equal(A,Y)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,G)
        & not_equal(B,H)
        & not_equal(B,O)
        & not_equal(B,Y)
        & not_equal(C,D)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(C,H)
        & not_equal(C,O)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,O)
        & not_equal(E,F)
        & not_equal(E,H)
        & not_equal(E,O)
        & not_equal(F,G)
        & not_equal(F,O)
        & not_equal(F,X)
        & not_equal(F,Y)
        & not_equal(G,H)
        & not_equal(O,X)
        & not_equal(X,Y) )
     => ( perpendicular(F,G,G,H) ) ) ).
