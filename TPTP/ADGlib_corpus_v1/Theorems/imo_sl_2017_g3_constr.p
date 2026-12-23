%------------------------------------------------------------------------------
% File     : imo_sl_2017_g3_constr (original name: imo_sl_2017_g3_constr, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2017, G3 (constr)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $T$ is the circumcenter of $HPQ$; $P$, $A$, $O$ are
%            collinear; $Q$, $A$, $O$ are collinear; $S$, $B$, $C$ are collinear; $P$, $B$, $H$ are collinear;
%            $Q$, $C$, $H$ are collinear; $M$ is the midpoint of $BC$; $AB \perp CH$; $AC \perp BH$;
%            $AH \perp BC$; $AO \perp AS$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $H$, $P$, $Q$ are
%            not collinear, $A$, $H$, $P$ are not collinear, \ldots (37 in all). Order and orientation: $ACO$
%            and $HTQ$ have the same orientation; \ldots (3 in all). Then $T$, $A$, $M$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2017_g3_constr
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 2.6 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 4.1 s / 9.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   10
%            Number of premises      :   52 (  12 main;   37 non-degeneracy;    3 order/orientation)
%            Predicates used         : circumcenter, collinear, midpoint, perpendicular, sameOrientation,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; h = orthocenter h a b c; p =
%            intersection_ll p o a b h; q = intersection_ll q o a c h; t = circle t p q h; m = midpoint m b c;
%            s = on_tline s a a o, on_line s b c ? coll a m t
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 174 -> 52.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2017_g3_constr,conjecture,
    ! [O,A,B,C,T,H,P,Q,S,M] :
      ( ( circumcenter(O,A,B,C)
        & circumcenter(T,H,P,Q)
        & collinear(P,A,O)
        & collinear(Q,A,O)
        & collinear(S,B,C)
        & collinear(P,B,H)
        & collinear(Q,C,H)
        & midpoint(M,B,C)
        & perpendicular(A,B,C,H)
        & perpendicular(A,C,B,H)
        & perpendicular(A,H,B,C)
        & perpendicular(A,O,A,S)
        & sameOrientation(A,C,O,H,T,Q)
        & sameOrientation(B,C,O,P,T,Q)
        & sameOrientation(A,Q,T,C,S,O)
        & not_collinear(A,B,C)
        & not_collinear(H,P,Q)
        & not_collinear(A,H,P)
        & not_collinear(A,H,Q)
        & not_collinear(A,O,S)
        & not_collinear(B,C,O)
        & not_equal(A,O)
        & not_equal(B,C)
        & not_equal(B,H)
        & not_equal(C,H)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,H)
        & not_equal(A,M)
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(A,S)
        & not_equal(A,T)
        & not_equal(B,M)
        & not_equal(B,O)
        & not_equal(B,P)
        & not_equal(B,S)
        & not_equal(C,M)
        & not_equal(C,O)
        & not_equal(C,Q)
        & not_equal(C,S)
        & not_equal(H,P)
        & not_equal(H,Q)
        & not_equal(H,T)
        & not_equal(M,O)
        & not_equal(M,S)
        & not_equal(O,P)
        & not_equal(O,Q)
        & not_equal(O,S)
        & not_equal(P,Q)
        & not_equal(P,T)
        & not_equal(Q,T) )
     => ( collinear(T,A,M) ) ) ).
