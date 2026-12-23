%------------------------------------------------------------------------------
% File     : imo_sl_2018_g7b (original name: imo_sl_2018_g7b, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2018, G7b
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $OA$ is the circumcenter of $AOP$; $OB$ is the
%            circumcenter of $BOP$; $OC$ is the circumcenter of $COP$; $W$ is the circumcenter of $XYZ$;
%            $OP = AO$; $AB \perp OCX$; $AB \perp OCY$; $AC \perp OBX$; $AC \perp OBZ$; $BC \perp OAY$;
%            $BC \perp OAZ$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $O$, $P$ are not collinear,
%            $B$, $O$, $P$ are not collinear, \ldots (50 in all). Order and orientation: $BCO$ and $WYZ$ have
%            the same orientation; \ldots (3 in all). Then $OP \perp PW$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2018_g7b
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 7.7 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 15.7 s / 19.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   12
%            Number of premises      :   65 (  12 main;   50 non-degeneracy;    3 order/orientation)
%            Predicates used         : circumcenter, congruent, perpendicular, sameOrientation, not_collinear,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid dataset imo_sl.txt: Collection of 172 problems from old IMO exams or IMO shortlists
%            gathered by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of
%            problems for the new system. The ones that could not be solved by DDAR alone were filtered and
%            added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; p = on_circle p o a; oa = circle
%            oa o a p; ob = circle ob o b p; oc = circle oc o c p; x = on_tline x ob c a, on_tline x oc a b; y
%            = on_tline y oc a b, on_tline y oa b c; z = on_tline z oa b c, on_tline z ob c a; w = circle w x
%            y z ? perp w p o p
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 299 -> 65.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2018_g7b,conjecture,
    ! [O,A,B,C,OA,P,OB,OC,W,X,Y,Z] :
      ( ( circumcenter(O,A,B,C)
        & circumcenter(OA,A,O,P)
        & circumcenter(OB,B,O,P)
        & circumcenter(OC,C,O,P)
        & circumcenter(W,X,Y,Z)
        & congruent(O,P,A,O)
        & perpendicular(A,B,OC,X)
        & perpendicular(A,B,OC,Y)
        & perpendicular(A,C,OB,X)
        & perpendicular(A,C,OB,Z)
        & perpendicular(B,C,OA,Y)
        & perpendicular(B,C,OA,Z)
        & sameOrientation(B,C,O,W,Y,Z)
        & sameOrientation(O,OA,OB,OA,P,OB)
        & sameOrientation(O,OA,OC,OA,P,OC)
        & not_collinear(A,B,C)
        & not_collinear(A,O,P)
        & not_collinear(B,O,P)
        & not_collinear(C,O,P)
        & not_collinear(X,Y,Z)
        & not_collinear(A,B,P)
        & not_collinear(O,OA,OB)
        & not_collinear(O,OA,OC)
        & not_collinear(P,X,Z)
        & not_collinear(P,X,OB)
        & not_collinear(P,X,OC)
        & not_collinear(P,OB,OC)
        & not_collinear(Y,OA,OC)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,O)
        & not_equal(B,C)
        & not_equal(A,P)
        & not_equal(A,OA)
        & not_equal(B,O)
        & not_equal(B,P)
        & not_equal(B,OB)
        & not_equal(C,O)
        & not_equal(C,P)
        & not_equal(C,OC)
        & not_equal(O,P)
        & not_equal(O,OA)
        & not_equal(O,OB)
        & not_equal(O,OC)
        & not_equal(P,W)
        & not_equal(P,X)
        & not_equal(P,Y)
        & not_equal(P,OA)
        & not_equal(P,OB)
        & not_equal(P,OC)
        & not_equal(W,X)
        & not_equal(W,Y)
        & not_equal(W,Z)
        & not_equal(X,Y)
        & not_equal(X,Z)
        & not_equal(X,OB)
        & not_equal(X,OC)
        & not_equal(Y,Z)
        & not_equal(Y,OA)
        & not_equal(Y,OC)
        & not_equal(Z,OA)
        & not_equal(Z,OB)
        & not_equal(OA,OB)
        & not_equal(OA,OC)
        & not_equal(OB,OC) )
     => ( perpendicular(O,P,P,W) ) ) ).
