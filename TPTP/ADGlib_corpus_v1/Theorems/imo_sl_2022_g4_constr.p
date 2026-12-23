%------------------------------------------------------------------------------
% File     : imo_sl_2022_g4_constr (original name: imo_sl_2022_g4_constr, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2022, G4 (constr)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O1$ is the circumcenter of $CDX$; $U$ is the circumcenter of $AXY$; $Y$, $A$, $B$
%            are collinear; $X$, $A$, $C$ are collinear; $O$, $A$, $E$ are collinear; $W$, $A$, $O$ are
%            collinear; $D$, $B$, $C$ are collinear; $E$, $B$, $C$ are collinear; $X$, $D$, $W$ are collinear;
%            $Y$, $D$, $W$ are collinear; $BO = AO$; $CO = BO$; $OW = DO$; $OZ = AO$; $UZ = AU$;
%            $BC \perp DW$. Non-degeneracy: $A$, $X$, $Y$ are not collinear, $C$, $D$, $X$ are not collinear,
%            $A$, $B$, $C$ are not collinear, \ldots (56 in all). Then $DZ \perp UZ$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2022_g4_constr
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 8.1 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 11.4 s / 5.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   12
%            Number of premises      :   72 (  16 main;   56 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, perpendicular, not_collinear,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid statement: b c = segment b c; d = on_line d b c; o = on_bline o b c; w = on_tline w d b
%            c, eqdistance w o d o; a = on_line a o w, on_circle a o b; x = intersection_ll x d w a c; y =
%            intersection_ll y d w a b; u = circle u a x y; z = intersection_cc z o u a; e = intersection_ll e
%            a o b c; o1 = circle o1 x d c ? perp d z u z
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 298 -> 72.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2022_g4_constr,conjecture,
    ! [O1,C,D,X,U,A,Y,B,O,E,W,Z] :
      ( ( circumcenter(O1,C,D,X)
        & circumcenter(U,A,X,Y)
        & collinear(Y,A,B)
        & collinear(X,A,C)
        & collinear(O,A,E)
        & collinear(W,A,O)
        & collinear(D,B,C)
        & collinear(E,B,C)
        & collinear(X,D,W)
        & collinear(Y,D,W)
        & congruent(B,O,A,O)
        & congruent(C,O,B,O)
        & congruent(O,W,D,O)
        & congruent(O,Z,A,O)
        & congruent(U,Z,A,U)
        & perpendicular(B,C,D,W)
        & not_collinear(A,X,Y)
        & not_collinear(C,D,X)
        & not_collinear(A,B,C)
        & not_collinear(A,C,Z)
        & not_collinear(A,O,O1)
        & not_collinear(A,U,O1)
        & not_collinear(A,X,Z)
        & not_collinear(B,C,Z)
        & not_collinear(B,D,Z)
        & not_collinear(C,D,Z)
        & not_collinear(C,O,O1)
        & not_collinear(C,X,Z)
        & not_collinear(D,O,O1)
        & not_collinear(D,X,Z)
        & not_collinear(D,Y,Z)
        & not_collinear(X,Y,Z)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(A,O)
        & not_equal(B,C)
        & not_equal(D,W)
        & not_equal(B,O)
        & not_equal(D,O)
        & not_equal(O,W)
        & not_equal(A,U)
        & not_equal(A,X)
        & not_equal(A,Y)
        & not_equal(A,Z)
        & not_equal(A,O1)
        & not_equal(B,D)
        & not_equal(B,Y)
        & not_equal(B,Z)
        & not_equal(C,D)
        & not_equal(C,O)
        & not_equal(C,X)
        & not_equal(C,Z)
        & not_equal(C,O1)
        & not_equal(D,X)
        & not_equal(D,Y)
        & not_equal(D,Z)
        & not_equal(D,O1)
        & not_equal(E,W)
        & not_equal(O,U)
        & not_equal(O,Z)
        & not_equal(O,O1)
        & not_equal(U,X)
        & not_equal(U,Y)
        & not_equal(U,Z)
        & not_equal(U,O1)
        & not_equal(W,X)
        & not_equal(X,Y)
        & not_equal(X,Z)
        & not_equal(X,O1)
        & not_equal(Y,Z)
        & not_equal(Z,O1) )
     => ( perpendicular(D,Z,U,Z) ) ) ).
