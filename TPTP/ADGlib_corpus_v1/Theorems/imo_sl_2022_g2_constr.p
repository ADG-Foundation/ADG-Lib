%------------------------------------------------------------------------------
% File     : imo_sl_2022_g2_constr (original name: imo_sl_2022_g2_constr, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2022, G2 (constr)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $P$, $A$, $F$ are collinear; $X$, $A1$, $B$ are collinear; $Y$, $A1$, $C$ are
%            collinear; $D$, $B$, $C$ are collinear; $E$, $B$, $C$ are collinear; $F$, $B$, $C$ are collinear;
%            $DX = AD$; $EY = AE$; $N$, $A$, $B$, $D$ are concyclic; $X$, $A$, $B$, $D$ are concyclic; $N$,
%            $A$, $C$, $E$ are concyclic; $Y$, $A$, $C$, $E$ are concyclic; $AC \parallel DP$;
%            $EP \parallel AB$; $AF \perp BC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$
%            are not collinear, $A$, $C$, $E$ are not collinear, \ldots (60 in all). Order and orientation:
%            $ABC$ and $A1CB$ have the same orientation. Then $Y$, $B$, $C$, $X$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2022_g2_constr
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo; Larus 82d3d2c9 + ADGlib renames, all axioms), 200 s, 48-core server: 8.7 s;
%            the proofs are checked by Rocq 9.3 (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 8.2 s / 12.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   11
%            Number of premises      :   76 (  15 main;   60 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, congruent, concyclic, parallel, perpendicular,
%                                      sameOrientation, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid statement: a b c = triangle a b c; f = foot f a b c; p = on_line p a f; d = on_pline d p
%            a c, on_line d b c; e = on_pline e p a b, on_line e b c; x = on_circum x a b d, eqdistance x d d
%            a; y = on_circum y a c e, eqdistance y e e a; a1 = intersection_ll a1 b x c y; n = on_circum n a
%            b d, on_circum n a e c ? cyclic b c x y
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by Larus/geo (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 219 -> 76.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2022_g2_constr,conjecture,
    ! [P,A,F,X,A1,B,Y,C,D,E,N] :
      ( ( collinear(P,A,F)
        & collinear(X,A1,B)
        & collinear(Y,A1,C)
        & collinear(D,B,C)
        & collinear(E,B,C)
        & collinear(F,B,C)
        & congruent(D,X,A,D)
        & congruent(E,Y,A,E)
        & concyclic(N,A,B,D)
        & concyclic(X,A,B,D)
        & concyclic(N,A,C,E)
        & concyclic(Y,A,C,E)
        & parallel(A,C,D,P)
        & parallel(E,P,A,B)
        & perpendicular(A,F,B,C)
        & sameOrientation(A,B,C,A1,C,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,C,E)
        & not_collinear(A,B,F)
        & not_collinear(A,B,X)
        & not_collinear(A,B,A1)
        & not_collinear(A,C,Y)
        & not_collinear(A,D,X)
        & not_collinear(A,E,Y)
        & not_collinear(B,C,X)
        & not_collinear(B,D,N)
        & not_collinear(B,F,A1)
        & not_collinear(C,E,N)
        & not_collinear(C,N,Y)
        & not_collinear(D,N,P)
        & not_collinear(E,N,P)
        & not_collinear(N,X,A1)
        & not_collinear(N,Y,A1)
        & not_collinear(X,Y,A1)
        & not_equal(A,F)
        & not_equal(A1,B)
        & not_equal(A1,C)
        & not_equal(B,C)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,N)
        & not_equal(A,P)
        & not_equal(A,X)
        & not_equal(A,Y)
        & not_equal(A,A1)
        & not_equal(B,D)
        & not_equal(B,F)
        & not_equal(B,N)
        & not_equal(B,X)
        & not_equal(B,Y)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,N)
        & not_equal(C,Y)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,N)
        & not_equal(D,P)
        & not_equal(D,X)
        & not_equal(E,F)
        & not_equal(E,N)
        & not_equal(E,P)
        & not_equal(E,Y)
        & not_equal(F,P)
        & not_equal(F,A1)
        & not_equal(N,P)
        & not_equal(N,X)
        & not_equal(N,Y)
        & not_equal(N,A1)
        & not_equal(X,Y)
        & not_equal(X,A1)
        & not_equal(Y,A1) )
     => ( (concyclic(Y,B,C,X)) ) ) ).
