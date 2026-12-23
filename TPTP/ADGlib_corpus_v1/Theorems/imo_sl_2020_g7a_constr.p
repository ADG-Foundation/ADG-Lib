%------------------------------------------------------------------------------
% File     : imo_sl_2020_g7a_constr (original name: imo_sl_2020_g7a_constr, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2020, G7a (constr)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $OA$ is the circumcenter of $ADP$; $OB$ is the circumcenter of $BEP$; $OC$ is the
%            circumcenter of $CFP$; $W$ is the circumcenter of $ABC$; $H$, $A$, $A1$ are collinear; $C1$, $A$,
%            $B$ are collinear; $C$, $A$, $B1$ are collinear; $C$, $A1$, $B$ are collinear; $H$, $B$, $B1$ are
%            collinear; $AW = PW$; $DMC = MCP$; $EMC = MCP$; $FMA = MAP$; $FMB = MBP$; $MAP = EMA$;
%            $MBP = DMB$; $OAP = OAU$; $OBP = OBU$; $MA$ is the midpoint of $BC$; $MB$ is the midpoint of
%            $AC$; $MC$ is the midpoint of $AB$; $AA1 \perp BC$; $AB \perp CC1$; $AC \perp BB1$;
%            $DP \perp MBMC$; $EP \perp MAMC$; $FP \perp MAMB$. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $D$, $P$ are not collinear, $B$, $E$, $P$ are not collinear, \ldots (120 in all).
%            Then $COC = OCU$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2020_g7a_constr
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, SInE -e2), 40 s, one core: 33.2 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 63.1 s / 73.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   19
%            Number of premises      :  147 (  27 main;  120 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, midpoint, perpendicular,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid statement: a b c = triangle a b c; ma = midpoint ma b c; mb = midpoint mb c a; mc =
%            midpoint mc a b; w = circle w a b c; p = on_circle p w a; d = reflect d p mb mc; e = reflect e p
%            mc ma; f = reflect f p ma mb; oa = circle oa a d p; ob = circle ob b e p; oc = circle oc c f p; u
%            = intersection_cc u oa ob p; a1 = foot a1 a b c; b1 = foot b1 b c a; c1 = foot c1 c a b; h =
%            intersection_ll h a a1 b b1 ? cong oc u oc c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 1168 -> 147.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2020_g7a_constr,conjecture,
    ! [OA,A,D,P,OB,B,E,OC,C,F,W,H,A1,C1,B1,MC,MA,MB,U] :
      ( ( circumcenter(OA,A,D,P)
        & circumcenter(OB,B,E,P)
        & circumcenter(OC,C,F,P)
        & circumcenter(W,A,B,C)
        & collinear(H,A,A1)
        & collinear(C1,A,B)
        & collinear(C,A,B1)
        & collinear(C,A1,B)
        & collinear(H,B,B1)
        & congruent(A,W,P,W)
        & congruent(D,MC,MC,P)
        & congruent(E,MC,MC,P)
        & congruent(F,MA,MA,P)
        & congruent(F,MB,MB,P)
        & congruent(MA,P,E,MA)
        & congruent(MB,P,D,MB)
        & congruent(OA,P,OA,U)
        & congruent(OB,P,OB,U)
        & midpoint(MA,B,C)
        & midpoint(MB,A,C)
        & midpoint(MC,A,B)
        & perpendicular(A,A1,B,C)
        & perpendicular(A,B,C,C1)
        & perpendicular(A,C,B,B1)
        & perpendicular(D,P,MB,MC)
        & perpendicular(E,P,MA,MC)
        & perpendicular(F,P,MA,MB)
        & not_collinear(A,B,C)
        & not_collinear(A,D,P)
        & not_collinear(B,E,P)
        & not_collinear(C,F,P)
        & not_collinear(A,B,P)
        & not_collinear(A,B,B1)
        & not_collinear(A,C,P)
        & not_collinear(A,C,C1)
        & not_collinear(A,D,U)
        & not_collinear(A,P,A1)
        & not_collinear(A,U,A1)
        & not_collinear(B,P,B1)
        & not_collinear(B,B1,MA)
        & not_collinear(B,C1,MA)
        & not_collinear(C,P,C1)
        & not_collinear(C,U,C1)
        & not_collinear(U,A1,B1)
        & not_collinear(A1,B1,MA)
        & not_collinear(A1,B1,MB)
        & not_collinear(A1,C1,MA)
        & not_collinear(A1,C1,MC)
        & not_collinear(A1,MA,MB)
        & not_collinear(A1,MA,MC)
        & not_collinear(A1,MB,MC)
        & not_collinear(B1,C1,MB)
        & not_collinear(B1,C1,MC)
        & not_collinear(B1,MA,MB)
        & not_collinear(B1,MB,MC)
        & not_collinear(C1,MA,MC)
        & not_collinear(C1,MB,MC)
        & not_equal(A,A1)
        & not_equal(A,B)
        & not_equal(A,B1)
        & not_equal(A1,B)
        & not_equal(B,B1)
        & not_equal(A,C)
        & not_equal(A,W)
        & not_equal(B,C)
        & not_equal(MA,MB)
        & not_equal(MA,MC)
        & not_equal(MB,MC)
        & not_equal(A,D)
        & not_equal(A,H)
        & not_equal(A,P)
        & not_equal(A,U)
        & not_equal(A,C1)
        & not_equal(A,OA)
        & not_equal(A,MB)
        & not_equal(A,MC)
        & not_equal(B,H)
        & not_equal(B,P)
        & not_equal(B,U)
        & not_equal(B,W)
        & not_equal(B,C1)
        & not_equal(B,MA)
        & not_equal(B,OB)
        & not_equal(B,MC)
        & not_equal(C,P)
        & not_equal(C,W)
        & not_equal(C,A1)
        & not_equal(C,B1)
        & not_equal(C,C1)
        & not_equal(C,MA)
        & not_equal(C,MB)
        & not_equal(C,OC)
        & not_equal(D,P)
        & not_equal(D,U)
        & not_equal(D,A1)
        & not_equal(D,OA)
        & not_equal(D,MB)
        & not_equal(D,MC)
        & not_equal(E,P)
        & not_equal(E,MA)
        & not_equal(E,OB)
        & not_equal(E,MC)
        & not_equal(F,P)
        & not_equal(F,MA)
        & not_equal(F,MB)
        & not_equal(F,OC)
        & not_equal(H,A1)
        & not_equal(H,B1)
        & not_equal(P,U)
        & not_equal(P,W)
        & not_equal(P,C1)
        & not_equal(P,MA)
        & not_equal(P,OA)
        & not_equal(P,MB)
        & not_equal(P,OB)
        & not_equal(P,MC)
        & not_equal(P,OC)
        & not_equal(U,A1)
        & not_equal(U,B1)
        & not_equal(U,C1)
        & not_equal(U,OA)
        & not_equal(U,OB)
        & not_equal(W,MA)
        & not_equal(W,OA)
        & not_equal(W,MB)
        & not_equal(W,OB)
        & not_equal(W,MC)
        & not_equal(A1,B1)
        & not_equal(A1,C1)
        & not_equal(A1,MA)
        & not_equal(A1,OA)
        & not_equal(A1,MB)
        & not_equal(A1,MC)
        & not_equal(B1,C1)
        & not_equal(B1,MA)
        & not_equal(B1,MB)
        & not_equal(B1,OB)
        & not_equal(B1,MC)
        & not_equal(C1,MA)
        & not_equal(C1,MB)
        & not_equal(C1,MC)
        & not_equal(C1,OC)
        & not_equal(MA,OB)
        & not_equal(MA,OC)
        & not_equal(OA,OB)
        & not_equal(OA,MC)
        & not_equal(OB,MC) )
     => ( congruent(C,OC,OC,U) ) ) ).
