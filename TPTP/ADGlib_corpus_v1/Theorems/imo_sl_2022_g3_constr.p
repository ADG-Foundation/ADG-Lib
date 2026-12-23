%------------------------------------------------------------------------------
% File     : imo_sl_2022_g3_constr (original name: imo_sl_2022_g3_constr, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2022, G3 (constr)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $U$ is the circumcenter of $ANQ$; $V$ is the
%            circumcenter of $BMP$; $P$, $A$, $B$ are collinear; $Q$, $A$, $B$ are collinear; $AW = DW$;
%            $AW = QW$; $BX = CX$; $BX = PX$; $DO = AO$; $M$ is the midpoint of $BC$; $N$ is the midpoint of
%            $AD$; $R$ is the midpoint of $CD$; $AC \perp AW$; $AU \perp AZ$; $BD \perp BX$; $BV \perp BZ$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $N$, $Q$ are not collinear, $B$, $M$, $P$
%            are not collinear, \ldots (64 in all). Order and orientation: $ANQ$ and $BCR$ have the same
%            orientation; \ldots (2 in all). Then $Z$, $C$, $D$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2022_g3_constr
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo; Larus 82d3d2c9 + ADGlib renames, all axioms), 200 s, 48-core server: 45.2 s;
%            the proofs are checked by Rocq 9.3 (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 33.9 s / 33.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   15
%            Number of premises      :   83 (  17 main;   64 non-degeneracy;    2 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, midpoint, perpendicular,
%                                      sameOrientation, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; d = on_circle d o a; w = on_tline
%            w a a c, on_bline w a d; q = intersection_lc q b w a; x = on_tline x b b d, on_bline x b c; p =
%            intersection_lc p a x b; m = midpoint m b c; n = midpoint n a d; u = circle u a n q; v = circle v
%            b m p; z = on_tline z a u a, on_tline z b v b; r = midpoint r c d ? coll c d z
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by Larus/geo (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 581 -> 83.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2022_g3_constr,conjecture,
    ! [O,A,B,C,U,N,Q,V,M,P,W,D,X,R,Z] :
      ( ( circumcenter(O,A,B,C)
        & circumcenter(U,A,N,Q)
        & circumcenter(V,B,M,P)
        & collinear(P,A,B)
        & collinear(Q,A,B)
        & congruent(A,W,D,W)
        & congruent(A,W,Q,W)
        & congruent(B,X,C,X)
        & congruent(B,X,P,X)
        & congruent(D,O,A,O)
        & midpoint(M,B,C)
        & midpoint(N,A,D)
        & midpoint(R,C,D)
        & perpendicular(A,C,A,W)
        & perpendicular(A,U,A,Z)
        & perpendicular(B,D,B,X)
        & perpendicular(B,V,B,Z)
        & sameOrientation(A,N,Q,B,C,R)
        & sameOrientation(A,O,R,M,P,X)
        & not_collinear(A,B,C)
        & not_collinear(A,N,Q)
        & not_collinear(B,M,P)
        & not_collinear(A,B,D)
        & not_collinear(A,B,Z)
        & not_collinear(A,C,D)
        & not_collinear(A,D,O)
        & not_collinear(A,D,W)
        & not_collinear(A,N,W)
        & not_collinear(A,O,W)
        & not_collinear(B,C,O)
        & not_collinear(C,D,O)
        & not_collinear(C,O,R)
        & not_collinear(D,N,O)
        & not_collinear(D,O,R)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,O)
        & not_equal(A,U)
        & not_equal(A,W)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,V)
        & not_equal(B,X)
        & not_equal(C,D)
        & not_equal(A,N)
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(A,R)
        & not_equal(A,Z)
        & not_equal(B,M)
        & not_equal(B,O)
        & not_equal(B,P)
        & not_equal(B,R)
        & not_equal(B,Z)
        & not_equal(C,M)
        & not_equal(C,O)
        & not_equal(C,R)
        & not_equal(C,X)
        & not_equal(D,N)
        & not_equal(D,O)
        & not_equal(D,R)
        & not_equal(D,W)
        & not_equal(M,O)
        & not_equal(M,P)
        & not_equal(M,R)
        & not_equal(M,V)
        & not_equal(M,X)
        & not_equal(N,O)
        & not_equal(N,Q)
        & not_equal(N,R)
        & not_equal(N,U)
        & not_equal(N,W)
        & not_equal(O,R)
        & not_equal(O,W)
        & not_equal(O,X)
        & not_equal(P,V)
        & not_equal(P,X)
        & not_equal(Q,U)
        & not_equal(Q,W)
        & not_equal(R,Z)
        & not_equal(U,W)
        & not_equal(V,X) )
     => ( collinear(Z,C,D) ) ) ).
