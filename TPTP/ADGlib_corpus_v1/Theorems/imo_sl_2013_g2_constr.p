%------------------------------------------------------------------------------
% File     : imo_sl_2013_g2_constr (original name: imo_sl_2013_g2_constr, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2013, G2 (constr)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $O1$ is the circumcenter of $AMT$; $O2$ is the
%            circumcenter of $ANT$; $L1$, $A$, $B$ are collinear; $L$, $A$, $C$ are collinear; $T$, $A$, $MP$
%            are collinear; $N$, $K$, $M$ are collinear; $Y$, $K$, $X$ are collinear; $Y1$, $M$, $Y$ are
%            collinear; $X1$, $N$, $X$ are collinear; $AO1 = LO1$; $AO1 = O1X1$; $AX = CX$; $AY = BY$;
%            $L1O2 = AO2$; $OT = AO$; $O2Y1 = AO2$; $X$, $A$, $M$, $T$ are concyclic; $Y$, $A$, $N$, $T$ are
%            concyclic; $\angle[AB,AT] = \angle[AT,AC]$; $M$ is the midpoint of $AB$; $N$ is the midpoint of
%            $AC$; $AT \perp MPO$. Non-degeneracy: $M$, $N$, $X$, $Y$ are not all collinear, $MX1$ is not
%            perpendicular to $OO1$, $NY1$ is not perpendicular to $OO2$, \ldots (124 in all). Order and
%            orientation: $AOO1$ and $OTO1$ have the same orientation; \ldots (3 in all). Then $KT = AK$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2013_g2_constr
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, SInE -e2), 40 s, one core: 22.6 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 36.6 s / 36.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   17
%            Number of premises      :  150 (  23 main;  124 non-degeneracy;    3 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, concyclic, fullAngle = ...,
%                                      midpoint, not_collinear4, perpendicular, sameOrientation,
%                                      not_perpendicular, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; m = midpoint m a b; n = midpoint n
%            a c; t = angle_bisector t b a c, on_circle t o a; x = on_circum x a m t, on_bline x a c; y =
%            on_circum y a n t, on_bline y a b; k = intersection_ll k m n x y; mp = on_line mp a t, on_tline
%            mp o a t; o1 = circle o1 a m t; l = on_circle l o1 a, on_line l a c; x1 = on_line x1 x n,
%            on_circle x1 o1 a; o2 = circle o2 a n t; l1 = on_circle l1 o2 a, on_line l1 a b; y1 = on_line y1
%            y m, on_circle y1 o2 a ? cong k a k t
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 837 -> 150.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2013_g2_constr,conjecture,
    ! [O,A,B,C,O1,M,T,O2,N,L1,L,MP,K,Y,X,Y1,X1] :
      ( ( circumcenter(O,A,B,C)
        & circumcenter(O1,A,M,T)
        & circumcenter(O2,A,N,T)
        & collinear(L1,A,B)
        & collinear(L,A,C)
        & collinear(T,A,MP)
        & collinear(N,K,M)
        & collinear(Y,K,X)
        & collinear(Y1,M,Y)
        & collinear(X1,N,X)
        & congruent(A,O1,L,O1)
        & congruent(A,O1,O1,X1)
        & congruent(A,X,C,X)
        & congruent(A,Y,B,Y)
        & congruent(L1,O2,A,O2)
        & congruent(O,T,A,O)
        & congruent(O2,Y1,A,O2)
        & concyclic(X,A,M,T)
        & concyclic(Y,A,N,T)
        & fullAngle(A,B,A,T) = fullAngle(A,T,A,C)
        & midpoint(M,A,B)
        & midpoint(N,A,C)
        & not_collinear4(M,N,X,Y)
        & perpendicular(A,T,MP,O)
        & sameOrientation(A,O,O1,O,T,O1)
        & sameOrientation(A,X,X1,C,X1,X)
        & sameOrientation(A,Y,Y1,B,Y1,Y)
        & not_perpendicular(M,X1,O,O1)
        & not_perpendicular(N,Y1,O,O2)
        & not_collinear(A,B,C)
        & not_collinear(A,M,T)
        & not_collinear(A,N,T)
        & not_collinear(A,B,O)
        & not_collinear(A,B,T)
        & not_collinear(A,B,Y)
        & not_collinear(A,C,O)
        & not_collinear(A,C,T)
        & not_collinear(A,C,X)
        & not_collinear(A,L,M)
        & not_collinear(A,L,X)
        & not_collinear(A,L,X1)
        & not_collinear(A,M,O)
        & not_collinear(A,M,X)
        & not_collinear(A,M,X1)
        & not_collinear(A,N,O)
        & not_collinear(A,N,Y)
        & not_collinear(A,N,L1)
        & not_collinear(A,N,Y1)
        & not_collinear(A,O,T)
        & not_collinear(A,O,O1)
        & not_collinear(A,O,MP)
        & not_collinear(A,T,X)
        & not_collinear(A,T,Y)
        & not_collinear(A,T,Y1)
        & not_collinear(A,Y,L1)
        & not_collinear(A,L1,Y1)
        & not_collinear(B,C,T)
        & not_collinear(B,Y,Y1)
        & not_collinear(K,M,MP)
        & not_collinear(M,N,X)
        & not_collinear(M,O,X1)
        & not_collinear(M,T,X)
        & not_collinear(N,O,Y1)
        & not_collinear(N,T,Y)
        & not_collinear(N,X,Y)
        & not_collinear(O,X,Y)
        & not_collinear(T,Y,MP)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,MP)
        & not_equal(K,M)
        & not_equal(K,X)
        & not_equal(M,Y)
        & not_equal(N,X)
        & not_equal(A,O)
        & not_equal(A,O1)
        & not_equal(A,O2)
        & not_equal(A,T)
        & not_equal(A,L)
        & not_equal(A,M)
        & not_equal(A,N)
        & not_equal(A,X)
        & not_equal(A,Y)
        & not_equal(A,L1)
        & not_equal(A,X1)
        & not_equal(A,Y1)
        & not_equal(B,C)
        & not_equal(B,M)
        & not_equal(B,O)
        & not_equal(B,T)
        & not_equal(B,Y)
        & not_equal(B,L1)
        & not_equal(B,Y1)
        & not_equal(C,L)
        & not_equal(C,N)
        & not_equal(C,O)
        & not_equal(C,T)
        & not_equal(C,X)
        & not_equal(C,X1)
        & not_equal(K,Y)
        & not_equal(K,MP)
        & not_equal(L,M)
        & not_equal(L,T)
        & not_equal(L,X)
        & not_equal(L,O1)
        & not_equal(L,X1)
        & not_equal(M,N)
        & not_equal(M,O)
        & not_equal(M,T)
        & not_equal(M,X)
        & not_equal(M,O1)
        & not_equal(M,X1)
        & not_equal(M,Y1)
        & not_equal(M,MP)
        & not_equal(N,O)
        & not_equal(N,T)
        & not_equal(N,Y)
        & not_equal(N,L1)
        & not_equal(N,X1)
        & not_equal(N,Y1)
        & not_equal(N,O2)
        & not_equal(N,MP)
        & not_equal(O,T)
        & not_equal(O,X)
        & not_equal(O,Y)
        & not_equal(O,O1)
        & not_equal(O,X1)
        & not_equal(O,Y1)
        & not_equal(O,O2)
        & not_equal(O,MP)
        & not_equal(T,Y)
        & not_equal(T,L1)
        & not_equal(T,O1)
        & not_equal(T,X1)
        & not_equal(T,Y1)
        & not_equal(T,O2)
        & not_equal(T,MP)
        & not_equal(X,Y)
        & not_equal(X,O1)
        & not_equal(X,X1)
        & not_equal(X,MP)
        & not_equal(Y,L1)
        & not_equal(Y,Y1)
        & not_equal(Y,O2)
        & not_equal(Y,MP)
        & not_equal(L1,Y1)
        & not_equal(L1,O2)
        & not_equal(O1,X1)
        & not_equal(O1,O2)
        & not_equal(Y1,O2) )
     => ( congruent(K,T,A,K) ) ) ).
