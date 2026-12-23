%------------------------------------------------------------------------------
% File     : imo_sl_2020_g2_constr (original name: imo_sl_2020_g2_constr, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2020, G2 (constr)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $X$, $A$, $D$ are collinear; $Y$, $B$, $C$ are collinear; $X$, $A$, $B$, $P$ are
%            concyclic; $Y$, $A$, $B$, $P$ are concyclic; $\angle[AB,AZ] = \angle[AZ,AP]$;
%            $\angle[AB,AZ] = \angle[AZ1,AB]$; $\angle[AB,AZ] = \angle[BC,BP]$;
%            $\angle[AB,BZ] = \angle[AD,AP]$; $\angle[AB,BZ] = \angle[BZ,BP]$;
%            $\angle[AB,BZ] = \angle[BZ1,AB]$; $\angle[AD,DQ] = \angle[DQ,DP]$;
%            $\angle[AP,AZ1] = \angle[CP,BP]$; $\angle[AP,DP] = \angle[BZ1,BP]$;
%            $\angle[BC,CQ] = \angle[CQ,CP]$. Non-degeneracy: $A$, $B$, $P$ are not collinear, $A$, $B$, $X$
%            are not collinear, $A$, $B$, $Z1$ are not collinear, \ldots (39 in all). Order and orientation:
%            $CPQ$ and $CQY$ have the same orientation; \ldots (2 in all). Then $AQ = BQ$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2020_g2_constr
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 2.8 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 5.3 s / 5.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   10
%            Number of premises      :   55 (  14 main;   39 non-degeneracy;    2 order/orientation)
%            Predicates used         : collinear, concyclic, fullAngle = ..., sameOrientation,
%                                      not_collinear, not_equal, congruent
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid statement: p a b = triangle p a b; z = angle_bisector z p b a, angle_bisector z p a b; z1
%            = on_aline z1 b a a b z, on_aline z1 a b b a z; d = on_aline d p a p b z1, on_aline d a p a b z;
%            c = on_aline c p b p a z1, on_aline c b p b a z; q = angle_bisector q a d p, angle_bisector q p c
%            b; x = on_circum x a p b, on_line x a d; y = on_circum y a p b, on_line y c b ? cong a q b q
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 180 -> 55.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2020_g2_constr,conjecture,
    ! [X,A,D,Y,B,C,P,Z,Z1,Q] :
      ( ( collinear(X,A,D)
        & collinear(Y,B,C)
        & concyclic(X,A,B,P)
        & concyclic(Y,A,B,P)
        & fullAngle(A,B,A,Z) = fullAngle(A,Z,A,P)
        & fullAngle(A,B,A,Z) = fullAngle(A,Z1,A,B)
        & fullAngle(A,B,A,Z) = fullAngle(B,C,B,P)
        & fullAngle(A,B,B,Z) = fullAngle(A,D,A,P)
        & fullAngle(A,B,B,Z) = fullAngle(B,Z,B,P)
        & fullAngle(A,B,B,Z) = fullAngle(B,Z1,A,B)
        & fullAngle(A,D,D,Q) = fullAngle(D,Q,D,P)
        & fullAngle(A,P,A,Z1) = fullAngle(C,P,B,P)
        & fullAngle(A,P,D,P) = fullAngle(B,Z1,B,P)
        & fullAngle(B,C,C,Q) = fullAngle(C,Q,C,P)
        & sameOrientation(C,P,Q,C,Q,Y)
        & sameOrientation(D,P,Q,D,Q,X)
        & not_collinear(A,B,P)
        & not_collinear(A,B,X)
        & not_collinear(A,B,Z1)
        & not_collinear(A,P,X)
        & not_collinear(A,P,Y)
        & not_collinear(A,Z,Z1)
        & not_collinear(B,P,X)
        & not_collinear(B,P,Y)
        & not_collinear(B,X,Y)
        & not_collinear(B,Z,Z1)
        & not_collinear(C,P,Y)
        & not_collinear(D,P,X)
        & not_collinear(P,X,Y)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(A,B)
        & not_equal(A,P)
        & not_equal(A,X)
        & not_equal(A,Y)
        & not_equal(A,Z)
        & not_equal(A,Z1)
        & not_equal(B,P)
        & not_equal(B,X)
        & not_equal(B,Y)
        & not_equal(B,Z)
        & not_equal(B,Z1)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(C,Y)
        & not_equal(D,P)
        & not_equal(D,Q)
        & not_equal(D,X)
        & not_equal(P,Q)
        & not_equal(P,X)
        & not_equal(P,Y)
        & not_equal(Q,X)
        & not_equal(Q,Y)
        & not_equal(X,Y)
        & not_equal(Z,Z1) )
     => ( congruent(A,Q,B,Q) ) ) ).
