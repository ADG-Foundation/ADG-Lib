%------------------------------------------------------------------------------
% File     : imo_sl_2011_g6a_constr (original name: imo_sl_2011_g6a_constr, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2011, G6a (constr)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $I$, $A$, $F$ are collinear; $F$, $B$, $D$ are collinear; $K$, $B$, $D$ are
%            collinear; $I$, $B$, $E$ are collinear; $K$, $C$, $I$ are collinear; $AB = B1C$; $AB1 = BC$;
%            $AC = AB$; $F$, $A$, $B$, $E$ are concyclic; $G$, $A$, $C$, $F$ are concyclic; $E$, $B$, $C$, $D$
%            are concyclic; $G$, $B$, $C$, $D$ are concyclic; $\angle[AB,AE] = \angle[AE,AC]$; $D$ is the
%            midpoint of $AC$; $AB \parallel B1C$; $AB1 \parallel BC$. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $E$ are not collinear, $A$, $C$, $F$ are not collinear, \ldots (63 in all).
%            Order and orientation: $ABE$ and $AEC$ have the same orientation; \ldots (3 in all). Then
%            $\angle[AB,AI] = \angle[AI,AK]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2011_g6a_constr
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo; Larus 82d3d2c9 + ADGlib renames, all axioms), 200 s, 48-core server: 12.6 s;
%            the proofs are checked by Rocq 9.3 (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 9.9 s / 10.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   10
%            Number of premises      :   82 (  16 main;   63 non-degeneracy;    3 order/orientation)
%            Predicates used         : collinear, congruent, concyclic, fullAngle = ..., midpoint, parallel,
%                                      sameOrientation, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid statement: a b c = iso_triangle a b c; d = midpoint d a c; e = angle_bisector e b a c,
%            on_circum e b c d; f = on_line f b d, on_circum f a e b; i = intersection_ll i a f b e; k =
%            intersection_ll k c i b d; g = on_circum g a f c, on_circum g b c d; b1 = parallelogram b1 c b a
%            ? eqangle k a a i i a a b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by Larus/geo (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 177 -> 82.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2011_g6a_constr,conjecture,
    ! [I,A,F,B,D,K,E,C,B1,G] :
      ( ( collinear(I,A,F)
        & collinear(F,B,D)
        & collinear(K,B,D)
        & collinear(I,B,E)
        & collinear(K,C,I)
        & congruent(A,B,B1,C)
        & congruent(A,B1,B,C)
        & congruent(A,C,A,B)
        & concyclic(F,A,B,E)
        & concyclic(G,A,C,F)
        & concyclic(E,B,C,D)
        & concyclic(G,B,C,D)
        & fullAngle(A,B,A,E) = fullAngle(A,E,A,C)
        & midpoint(D,A,C)
        & parallel(A,B,B1,C)
        & parallel(A,B1,B,C)
        & sameOrientation(A,B,E,A,E,C)
        & sameOrientation(A,C,I,B,G,F)
        & sameOrientation(B,C,E,C,D,F)
        & not_collinear(A,B,C)
        & not_collinear(A,B,E)
        & not_collinear(A,C,F)
        & not_collinear(B,C,D)
        & not_collinear(A,B,D)
        & not_collinear(A,B,F)
        & not_collinear(A,B,I)
        & not_collinear(A,B,K)
        & not_collinear(A,C,K)
        & not_collinear(A,C,B1)
        & not_collinear(A,D,F)
        & not_collinear(A,E,F)
        & not_collinear(A,F,G)
        & not_collinear(A,F,B1)
        & not_collinear(A,K,B1)
        & not_collinear(B,C,G)
        & not_collinear(B,C,B1)
        & not_collinear(B,D,E)
        & not_collinear(B,D,G)
        & not_collinear(B,E,F)
        & not_collinear(B,F,G)
        & not_collinear(B,F,I)
        & not_collinear(C,D,E)
        & not_collinear(C,E,G)
        & not_collinear(C,F,G)
        & not_collinear(D,E,G)
        & not_equal(A,F)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,I)
        & not_equal(A,C)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,G)
        & not_equal(A,I)
        & not_equal(A,K)
        & not_equal(A,B1)
        & not_equal(B,C)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(B,I)
        & not_equal(B,K)
        & not_equal(B,B1)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(C,K)
        & not_equal(C,B1)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(D,B1)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(E,I)
        & not_equal(F,G)
        & not_equal(F,I)
        & not_equal(F,K)
        & not_equal(F,B1)
        & not_equal(I,K)
        & not_equal(K,B1) )
     => ( fullAngle(A,B,A,I) = fullAngle(A,I,A,K) ) ) ).
