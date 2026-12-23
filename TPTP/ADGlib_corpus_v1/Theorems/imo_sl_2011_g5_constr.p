%------------------------------------------------------------------------------
% File     : imo_sl_2011_g5_constr (original name: imo_sl_2011_g5_constr, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2011, G5 (constr)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $F$, $A$, $C$ are collinear; $I$, $A$, $D$ are
%            collinear; $X$, $A$, $E$ are collinear; $G$, $B$, $C$ are collinear; $X$, $B$, $D$ are collinear;
%            $I$, $B$, $E$ are collinear; $F$, $D$, $E$ are collinear; $G$, $D$, $E$ are collinear; $DO = AO$;
%            $EO = BO$; $L$, $A$, $E$, $I$ are concyclic; $L$, $B$, $G$, $I$ are concyclic;
%            $\angle[AB,AI] = \angle[AI,AC]$; $\angle[AB,BI] = \angle[BI,BC]$;
%            $\angle[AC,CI] = \angle[CI,BC]$; $FP \parallel AD$; $GP \parallel BE$; $AK \perp AO$;
%            $BK \perp BO$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $E$, $I$ are not collinear,
%            $B$, $G$, $I$ are not collinear, \ldots (80 in all). Then $X$, $K$, $P$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2011_g5_constr
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 15.1 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 6.8 s / 15.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   13
%            Number of premises      :  100 (  20 main;   80 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, concyclic, fullAngle = ...,
%                                      parallel, perpendicular, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; i = incenter i a b c; d =
%            intersection_lc d i o a; e = intersection_lc e i o b; f = intersection_ll f d e a c; g =
%            intersection_ll g d e b c; p = intersection_pp p f a d g b e; k = on_tline k a o a, on_tline k b
%            o b; x = intersection_ll x a e b d; l = on_circum l a i e, on_circum l b i g ? coll x k p
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 375 -> 99.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2011_g5_constr,conjecture,
    ! [O,A,B,C,F,I,D,X,E,G,L,P,K] :
      ( ( circumcenter(O,A,B,C)
        & collinear(F,A,C)
        & collinear(I,A,D)
        & collinear(X,A,E)
        & collinear(G,B,C)
        & collinear(X,B,D)
        & collinear(I,B,E)
        & collinear(F,D,E)
        & collinear(G,D,E)
        & congruent(D,O,A,O)
        & congruent(E,O,B,O)
        & concyclic(L,A,E,I)
        & concyclic(L,B,G,I)
        & fullAngle(A,B,A,I) = fullAngle(A,I,A,C)
        & fullAngle(A,B,B,I) = fullAngle(B,I,B,C)
        & fullAngle(A,C,C,I) = fullAngle(C,I,B,C)
        & parallel(F,P,A,D)
        & parallel(G,P,B,E)
        & perpendicular(A,K,A,O)
        & perpendicular(B,K,B,O)
        & not_collinear(A,B,C)
        & not_collinear(A,E,I)
        & not_collinear(B,G,I)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,E,F)
        & not_collinear(A,E,L)
        & not_collinear(A,F,I)
        & not_collinear(A,I,L)
        & not_collinear(A,K,O)
        & not_collinear(A,L,O)
        & not_collinear(B,D,I)
        & not_collinear(B,I,L)
        & not_collinear(B,K,O)
        & not_collinear(C,D,F)
        & not_collinear(C,D,O)
        & not_collinear(C,E,F)
        & not_collinear(D,E,O)
        & not_collinear(D,F,L)
        & not_collinear(D,G,I)
        & not_collinear(E,F,I)
        & not_collinear(E,I,L)
        & not_collinear(E,L,X)
        & not_collinear(G,I,L)
        & not_collinear(G,L,P)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(D,E)
        & not_equal(A,I)
        & not_equal(A,O)
        & not_equal(B,I)
        & not_equal(B,O)
        & not_equal(F,G)
        & not_equal(A,B)
        & not_equal(A,F)
        & not_equal(A,K)
        & not_equal(A,L)
        & not_equal(A,X)
        & not_equal(B,G)
        & not_equal(B,K)
        & not_equal(B,L)
        & not_equal(B,X)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(C,O)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(D,I)
        & not_equal(D,L)
        & not_equal(D,O)
        & not_equal(D,X)
        & not_equal(E,F)
        & not_equal(E,I)
        & not_equal(E,L)
        & not_equal(E,O)
        & not_equal(E,X)
        & not_equal(F,I)
        & not_equal(F,L)
        & not_equal(F,P)
        & not_equal(G,I)
        & not_equal(G,L)
        & not_equal(G,P)
        & not_equal(I,L)
        & not_equal(I,X)
        & not_equal(K,L)
        & not_equal(K,O)
        & not_equal(K,P)
        & not_equal(L,O)
        & not_equal(L,P)
        & not_equal(L,X)
        & not_equal(P,X)
        & not_equal(C,I) )
     => ( collinear(X,K,P) ) ) ).
