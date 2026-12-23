%------------------------------------------------------------------------------
% File     : 2018_sl_g7 (original name: 2018_sl_g7, larger_imo_eval.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2018, G7
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $O2$ is the circumcenter of $XYZ$; $OA$ is the
%            circumcenter of $AOP$; $OB$ is the circumcenter of $BOP$; $OC$ is the circumcenter of $COP$; $X$,
%            $LA$, $OA$ are collinear; $Z$, $LA$, $OA$ are collinear; $Y$, $LB$, $OB$ are collinear; $Z$,
%            $LB$, $OB$ are collinear; $X$, $LC$, $OC$ are collinear; $Y$, $LC$, $OC$ are collinear;
%            $OP = AO$; $AB \perp LCOC$; $AC \perp LBOB$; $BC \perp LAOA$. Non-degeneracy: $A$, $B$, $C$ are
%            not collinear, $A$, $O$, $P$ are not collinear, $B$, $O$, $P$ are not collinear, \ldots (55 in
%            all). Order and orientation: $OOAOC$ and $OAPOC$ have the same orientation; \ldots (4 in all).
%            Then $OP \perp O2P$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/larger_imo_eval.txt, entry 2018_sl_g7
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo; Larus 82d3d2c9 + ADGlib renames, all axioms), 200 s, 48-core server: 30.9 s;
%            the proofs are checked by Rocq 9.3 (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 24.9 s / 47.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 177.8 s.
% Syntax   : Number of points        :   15
%            Number of premises      :   74 (  15 main;   55 non-degeneracy;    4 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, perpendicular, sameOrientation,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset larger_imo_eval.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid dataset larger_imo_eval.txt: Collection of IMO shortlist problems that were part of the
%            new_benchmark_50 from the original Newclid codebase, but with the JGEX formulations made by the
%            Newclid team.
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; p = on_circle p o a; oa = circle
%            oa a o p; ob = circle ob b o p; oc = circle oc c o p; la = on_tline la oa b c; lb = on_tline lb
%            ob c a; lc = on_tline lc oc a b; z = on_line z la oa, on_line z lb ob; y = on_line y lb ob,
%            on_line y lc oc; x = on_line x lc oc, on_line x la oa; o2 = circle o2 x y z ? perp o p o2 p
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by Larus/geo (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 567 -> 74.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_2018_sl_g7,conjecture,
    ! [O,A,B,C,O2,X,Y,Z,OA,P,OB,OC,LA,LB,LC] :
      ( ( circumcenter(O,A,B,C)
        & circumcenter(O2,X,Y,Z)
        & circumcenter(OA,A,O,P)
        & circumcenter(OB,B,O,P)
        & circumcenter(OC,C,O,P)
        & collinear(X,LA,OA)
        & collinear(Z,LA,OA)
        & collinear(Y,LB,OB)
        & collinear(Z,LB,OB)
        & collinear(X,LC,OC)
        & collinear(Y,LC,OC)
        & congruent(O,P,A,O)
        & perpendicular(A,B,LC,OC)
        & perpendicular(A,C,LB,OB)
        & perpendicular(B,C,LA,OA)
        & sameOrientation(O,OA,OC,OA,P,OC)
        & sameOrientation(O,OA,OB,OA,P,OB)
        & sameOrientation(O,OB,OC,OB,P,OC)
        & sameOrientation(A,O,OA,O,P,OA)
        & not_collinear(A,B,C)
        & not_collinear(A,O,P)
        & not_collinear(B,O,P)
        & not_collinear(C,O,P)
        & not_collinear(X,Y,Z)
        & not_collinear(A,B,P)
        & not_collinear(O,P,OA)
        & not_collinear(O,OA,OB)
        & not_collinear(O,OA,OC)
        & not_collinear(O,OB,OC)
        & not_collinear(P,X,Y)
        & not_collinear(X,OA,OC)
        & not_collinear(Y,OB,OC)
        & not_collinear(Z,OA,OB)
        & not_equal(LA,OA)
        & not_equal(LB,OB)
        & not_equal(LC,OC)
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
        & not_equal(P,X)
        & not_equal(P,Y)
        & not_equal(P,Z)
        & not_equal(P,O2)
        & not_equal(P,OA)
        & not_equal(P,OB)
        & not_equal(P,OC)
        & not_equal(X,Y)
        & not_equal(X,Z)
        & not_equal(X,O2)
        & not_equal(X,OA)
        & not_equal(X,OC)
        & not_equal(Y,Z)
        & not_equal(Y,O2)
        & not_equal(Y,OB)
        & not_equal(Y,OC)
        & not_equal(Z,O2)
        & not_equal(Z,OA)
        & not_equal(Z,OB)
        & not_equal(OA,OB)
        & not_equal(OA,OC)
        & not_equal(OB,OC) )
     => ( perpendicular(O,P,O2,P) ) ) ).
