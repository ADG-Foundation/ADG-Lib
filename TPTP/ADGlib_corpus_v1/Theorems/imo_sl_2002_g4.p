%------------------------------------------------------------------------------
% File     : imo_sl_2002_g4 (original name: imo_sl_2002_g4, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2002, G4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O3$ is the circumcenter of $A1A2C$; $P$, $A1$, $A2$ are collinear; $C$, $A1$, $B1$
%            are collinear; $C$, $A2$, $B2$ are collinear; $P$, $B1$, $B2$ are collinear; $O1P = A1O1$;
%            $O1P = B1O1$; $O1P = O1Q$; $O2P = A2O2$; $O2P = B2O2$; $O2P = O2Q$. Non-degeneracy: $A1$, $A2$,
%            $C$ are not collinear, $C$, $Q$, $A1$ are not collinear, $P$, $Q$, $A1$ are not collinear, \ldots
%            (38 in all). Order and orientation: $O1O2P$ and $O1QO2$ have the same orientation. Then $Q$,
%            $O1$, $O2$, $O3$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2002_g4
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, SInE -e3), 40 s, one core: 14.3 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 5.0 s / 5.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 122.9 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   50 (  11 main;   38 non-degeneracy;    1 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, sameOrientation, not_collinear,
%                                      not_equal, concyclic
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid dataset imo_sl.txt: Collection of 172 problems from old IMO exams or IMO shortlists
%            gathered by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of
%            problems for the new system. The ones that could not be solved by DDAR alone were filtered and
%            added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: o1 p q = iso_triangle o1 p q; o2 = on_bline o2 p q; a1 = on_circle a1 o1 p; b1
%            = on_circle b1 o1 p; a2 = intersection_lc a2 a1 o2 p; b2 = intersection_lc b2 b1 o2 p; c =
%            intersection_ll c a1 b1 a2 b2; o3 = circle o3 a1 a2 c ? cyclic o1 o2 o3 q
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 185 -> 50.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2002_g4,conjecture,
    ! [O3,A1,A2,C,P,B1,B2,O1,Q,O2] :
      ( ( circumcenter(O3,A1,A2,C)
        & collinear(P,A1,A2)
        & collinear(C,A1,B1)
        & collinear(C,A2,B2)
        & collinear(P,B1,B2)
        & congruent(O1,P,A1,O1)
        & congruent(O1,P,B1,O1)
        & congruent(O1,P,O1,Q)
        & congruent(O2,P,A2,O2)
        & congruent(O2,P,B2,O2)
        & congruent(O2,P,O2,Q)
        & sameOrientation(O1,O2,P,O1,Q,O2)
        & not_collinear(A1,A2,C)
        & not_collinear(C,Q,A1)
        & not_collinear(P,Q,A1)
        & not_collinear(P,O1,O2)
        & not_collinear(Q,A1,B1)
        & not_collinear(Q,A1,A2)
        & not_collinear(Q,O1,O2)
        & not_collinear(Q,A2,B2)
        & not_collinear(Q,O2,O3)
        & not_collinear(O1,O2,O3)
        & not_equal(A1,A2)
        & not_equal(A1,B1)
        & not_equal(A2,B2)
        & not_equal(B1,B2)
        & not_equal(A1,P)
        & not_equal(B1,P)
        & not_equal(O1,P)
        & not_equal(O2,P)
        & not_equal(P,Q)
        & not_equal(C,A1)
        & not_equal(C,A2)
        & not_equal(C,O3)
        & not_equal(P,A2)
        & not_equal(P,B2)
        & not_equal(Q,A1)
        & not_equal(Q,O1)
        & not_equal(Q,A2)
        & not_equal(Q,O2)
        & not_equal(Q,O3)
        & not_equal(A1,O1)
        & not_equal(A1,O3)
        & not_equal(B1,O1)
        & not_equal(O1,O2)
        & not_equal(O1,O3)
        & not_equal(A2,O2)
        & not_equal(A2,O3)
        & not_equal(B2,O2)
        & not_equal(O2,O3) )
     => ( (concyclic(Q,O1,O2,O3)) ) ) ).
