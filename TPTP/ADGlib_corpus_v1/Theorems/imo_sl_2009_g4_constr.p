%------------------------------------------------------------------------------
% File     : imo_sl_2009_g4_constr (original name: imo_sl_2009_g4_constr, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2009, G4 (constr)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $W$ is the circumcenter of $EGH$; $E$, $A$, $C$ are collinear; $F$, $A$, $D$ are
%            collinear; $F$, $B$, $C$ are collinear; $E$, $B$, $D$ are collinear; $AX = BE$; $BX = AE$;
%            $CE = DY$; $DE = CY$; $D$, $A$, $B$, $C$ are concyclic; $G$ is the midpoint of $AB$; $H$ is the
%            midpoint of $CD$; $AX \parallel BE$; $BX \parallel AE$; $CE \parallel DY$; $DE \parallel CY$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $E$ are not collinear, $C$, $D$, $E$
%            are not collinear, \ldots (51 in all). Order and orientation: $AEG$ and $CHY$ have the same
%            orientation; \ldots (4 in all). Then $EF \perp EW$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2009_g4_constr
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo; Larus 82d3d2c9 + ADGlib renames, all axioms), 200 s, 48-core server: 9.5 s;
%            the proofs are checked by Rocq 9.3 (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 20.2 s / 20.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   11
%            Number of premises      :   71 (  16 main;   51 non-degeneracy;    4 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, concyclic, midpoint, parallel,
%                                      sameOrientation, not_collinear, not_equal, perpendicular
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid statement: a b c = triangle a b c; d = on_circum d a b c; e = intersection_ll e a c b d;
%            f = intersection_ll f a d b c; g = midpoint g a b; h = midpoint h c d; w = circle w e g h; x =
%            parallelogram x b e a; y = parallelogram y d e c ? perp w e e f
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by Larus/geo (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 240 -> 71.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2009_g4_constr,conjecture,
    ! [W,E,G,H,A,C,F,D,B,X,Y] :
      ( ( circumcenter(W,E,G,H)
        & collinear(E,A,C)
        & collinear(F,A,D)
        & collinear(F,B,C)
        & collinear(E,B,D)
        & congruent(A,X,B,E)
        & congruent(B,X,A,E)
        & congruent(C,E,D,Y)
        & congruent(D,E,C,Y)
        & concyclic(D,A,B,C)
        & midpoint(G,A,B)
        & midpoint(H,C,D)
        & parallel(A,X,B,E)
        & parallel(B,X,A,E)
        & parallel(C,E,D,Y)
        & parallel(D,E,C,Y)
        & sameOrientation(A,E,G,C,H,Y)
        & sameOrientation(B,E,F,D,F,Y)
        & sameOrientation(C,H,Y,D,H,E)
        & sameOrientation(A,F,X,C,E,F)
        & not_collinear(A,B,C)
        & not_collinear(A,B,E)
        & not_collinear(C,D,E)
        & not_collinear(E,G,H)
        & not_collinear(A,B,F)
        & not_collinear(A,C,D)
        & not_collinear(A,C,F)
        & not_collinear(A,E,X)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,D,F)
        & not_collinear(C,D,F)
        & not_collinear(C,D,Y)
        & not_collinear(C,E,Y)
        & not_collinear(D,E,H)
        & not_collinear(D,E,Y)
        & not_collinear(D,H,Y)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(A,B)
        & not_equal(C,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(A,X)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(B,X)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,H)
        & not_equal(C,Y)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,H)
        & not_equal(D,Y)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(E,H)
        & not_equal(E,W)
        & not_equal(E,X)
        & not_equal(E,Y)
        & not_equal(F,X)
        & not_equal(F,Y)
        & not_equal(G,H)
        & not_equal(G,X)
        & not_equal(H,Y)
        & not_equal(X,Y) )
     => ( perpendicular(E,F,E,W) ) ) ).
