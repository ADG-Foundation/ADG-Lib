%------------------------------------------------------------------------------
% File     : imo_sl_2021_g4_constr (original name: imo_sl_2021_g4_constr, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2021, G4 (constr)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $E$, $A$, $B$ are collinear; $P$, $A$, $C$ are
%            collinear; $Q$, $A$, $C$ are collinear; $X$, $A$, $C$ are collinear; $F$, $B$, $C$ are collinear;
%            $K$, $D$, $F$ are collinear; $X$, $D$, $T$ are collinear; $T$, $E$, $P$ are collinear; $T$, $F$,
%            $Q$ are collinear; $DO = AO$; $DT = KT$; $ET \parallel CD$; $FT \parallel AD$; $DE \perp DO$;
%            $DF \perp DO$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear,
%            $A$, $C$, $D$ are not collinear, \ldots (55 in all). Order and orientation: $BCX$ and $KPX$ have
%            the same orientation. Then $X$, $B$, $K$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2021_g4_constr
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo; Larus 82d3d2c9 + ADGlib renames, all axioms), 200 s, 48-core server: 13.7 s;
%            the proofs are checked by Rocq 9.3 (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 12.9 s / 13.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   12
%            Number of premises      :   72 (  16 main;   55 non-degeneracy;    1 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, parallel, perpendicular,
%                                      sameOrientation, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; d = on_circle d o a; e = on_tline
%            e d o d, on_line e a b; f = on_tline f d o d, on_line f b c; t = on_pline t e c d, on_pline t f a
%            d; k = on_line k d f, eqdistance k t t d; x = on_line x a c, on_line x d t; p = intersection_ll p
%            t e a c; q = intersection_ll q t f a c ? coll x b k
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by Larus/geo (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 300 -> 72.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2021_g4_constr,conjecture,
    ! [O,A,B,C,E,P,Q,X,F,K,D,T] :
      ( ( circumcenter(O,A,B,C)
        & collinear(E,A,B)
        & collinear(P,A,C)
        & collinear(Q,A,C)
        & collinear(X,A,C)
        & collinear(F,B,C)
        & collinear(K,D,F)
        & collinear(X,D,T)
        & collinear(T,E,P)
        & collinear(T,F,Q)
        & congruent(D,O,A,O)
        & congruent(D,T,K,T)
        & parallel(E,T,C,D)
        & parallel(F,T,A,D)
        & perpendicular(D,E,D,O)
        & perpendicular(D,F,D,O)
        & sameOrientation(B,C,X,K,P,X)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,C,D)
        & not_collinear(A,D,E)
        & not_collinear(A,D,P)
        & not_collinear(A,E,P)
        & not_collinear(C,D,Q)
        & not_collinear(C,D,X)
        & not_collinear(D,E,P)
        & not_collinear(D,K,T)
        & not_collinear(D,P,T)
        & not_collinear(D,Q,T)
        & not_collinear(K,P,T)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(D,F)
        & not_equal(D,T)
        & not_equal(E,P)
        & not_equal(F,Q)
        & not_equal(A,D)
        & not_equal(A,O)
        & not_equal(C,D)
        & not_equal(D,O)
        & not_equal(A,E)
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(A,X)
        & not_equal(B,D)
        & not_equal(B,K)
        & not_equal(B,O)
        & not_equal(B,X)
        & not_equal(C,F)
        & not_equal(C,O)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(C,X)
        & not_equal(D,E)
        & not_equal(D,K)
        & not_equal(D,P)
        & not_equal(D,Q)
        & not_equal(D,X)
        & not_equal(E,F)
        & not_equal(E,K)
        & not_equal(E,T)
        & not_equal(F,K)
        & not_equal(F,T)
        & not_equal(K,P)
        & not_equal(K,T)
        & not_equal(K,X)
        & not_equal(P,Q)
        & not_equal(P,T)
        & not_equal(P,X)
        & not_equal(Q,T)
        & not_equal(T,X) )
     => ( collinear(X,B,K) ) ) ).
