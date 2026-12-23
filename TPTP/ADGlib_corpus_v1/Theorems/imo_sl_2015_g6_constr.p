%------------------------------------------------------------------------------
% File     : imo_sl_2015_g6_constr (original name: imo_sl_2015_g6_constr, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2015, G6 (constr)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $O1$ is the circumcenter of $HKQ$; $O2$ is the
%            circumcenter of $FKM$; $H$, $A$, $F$ are collinear; $F$, $B$, $C$ are collinear; $KO = AO$;
%            $OQ = AO$; $M$ is the midpoint of $BC$; $X$ is the midpoint of $CH$; $Y$ is the midpoint of $KM$;
%            $Z$ is the midpoint of $BH$; $AB \perp CH$; $AC \perp BH$; $AH \perp BC$; $AQ \perp HQ$;
%            $HK \perp KQ$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $F$, $K$, $M$ are not collinear,
%            $H$, $K$, $Q$ are not collinear, \ldots (63 in all). Order and orientation: $FKO1$ and $KOM$ have
%            the same orientation; \ldots (2 in all). Then $O2$, $K$, $O1$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2015_g6_constr
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo; Larus 82d3d2c9 + ADGlib renames, all axioms), 200 s, 48-core server: 44.8 s;
%            the proofs are checked by Rocq 9.3 (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 33.3 s / 38.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   14
%            Number of premises      :   81 (  16 main;   63 non-degeneracy;    2 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, midpoint, perpendicular,
%                                      sameOrientation, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid statement: a b c = triangle a b c; h = orthocenter h a b c; f = on_line f h a, on_line f
%            b c; m = midpoint m b c; o = circle o a b c; q = on_dia q a h, on_circle q o a; k = on_dia k h q,
%            on_circle k o a; o1 = circle o1 k q h; o2 = circle o2 f k m; x = midpoint x c h; y = midpoint y k
%            m; z = midpoint z b h ? coll o1 o2 k
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by Larus/geo (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 472 -> 81.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2015_g6_constr,conjecture,
    ! [O,A,B,C,O1,H,K,Q,O2,F,M,X,Y,Z] :
      ( ( circumcenter(O,A,B,C)
        & circumcenter(O1,H,K,Q)
        & circumcenter(O2,F,K,M)
        & collinear(H,A,F)
        & collinear(F,B,C)
        & congruent(K,O,A,O)
        & congruent(O,Q,A,O)
        & midpoint(M,B,C)
        & midpoint(X,C,H)
        & midpoint(Y,K,M)
        & midpoint(Z,B,H)
        & perpendicular(A,B,C,H)
        & perpendicular(A,C,B,H)
        & perpendicular(A,H,B,C)
        & perpendicular(A,Q,H,Q)
        & perpendicular(H,K,K,Q)
        & sameOrientation(F,K,O1,K,O,M)
        & sameOrientation(B,C,Q,O1,Z,X)
        & not_collinear(A,B,C)
        & not_collinear(F,K,M)
        & not_collinear(H,K,Q)
        & not_collinear(A,B,Q)
        & not_collinear(A,F,M)
        & not_collinear(B,C,O)
        & not_collinear(F,Q,O1)
        & not_collinear(M,X,O1)
        & not_collinear(M,Z,O1)
        & not_collinear(X,Z,O1)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(A,H)
        & not_equal(A,O)
        & not_equal(B,H)
        & not_equal(C,H)
        & not_equal(H,Q)
        & not_equal(K,M)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,K)
        & not_equal(A,M)
        & not_equal(A,Q)
        & not_equal(B,F)
        & not_equal(B,K)
        & not_equal(B,M)
        & not_equal(B,O)
        & not_equal(B,Q)
        & not_equal(B,Z)
        & not_equal(C,F)
        & not_equal(C,M)
        & not_equal(C,O)
        & not_equal(C,Q)
        & not_equal(C,X)
        & not_equal(F,H)
        & not_equal(F,K)
        & not_equal(F,M)
        & not_equal(F,Q)
        & not_equal(F,X)
        & not_equal(F,Z)
        & not_equal(F,O1)
        & not_equal(F,O2)
        & not_equal(H,K)
        & not_equal(H,X)
        & not_equal(H,Z)
        & not_equal(H,O1)
        & not_equal(K,O)
        & not_equal(K,Q)
        & not_equal(K,Y)
        & not_equal(K,O1)
        & not_equal(K,O2)
        & not_equal(M,O)
        & not_equal(M,Q)
        & not_equal(M,Y)
        & not_equal(M,Z)
        & not_equal(M,O1)
        & not_equal(M,O2)
        & not_equal(O,Q)
        & not_equal(O,O1)
        & not_equal(Q,O1)
        & not_equal(X,Z)
        & not_equal(X,O1)
        & not_equal(Z,O1) )
     => ( collinear(O2,K,O1) ) ) ).
