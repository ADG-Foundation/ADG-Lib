%------------------------------------------------------------------------------
% File     : imo_sl_2012_g2 (original name: imo_sl_2012_g2, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2012, G2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$, $A$, $C$ are collinear; $F$, $A$, $D$ are collinear; $F$, $B$, $C$ are
%            collinear; $E$, $B$, $D$ are collinear; $AE = AH$; $DE = CG$; $DE = DH$; $DG = CE$; $D$, $A$,
%            $B$, $C$ are concyclic; $DE \parallel CG$; $DG \parallel CE$; $AD \perp EH$. Non-degeneracy: $A$,
%            $B$, $C$ are not collinear, $A$, $B$, $E$ are not collinear, $A$, $B$, $F$ are not collinear,
%            \ldots (32 in all). Order and orientation: $BEF$ and $DFG$ have the same orientation; \ldots (2
%            in all). Then $\angle[DF,FG] = \angle[DH,GH]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2012_g2
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 0.6 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 2.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    8
%            Number of premises      :   46 (  12 main;   32 non-degeneracy;    2 order/orientation)
%            Predicates used         : collinear, congruent, concyclic, parallel, perpendicular,
%                                      sameOrientation, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid dataset imo_sl.txt: Collection of 172 problems from old IMO exams or IMO shortlists
%            gathered by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of
%            problems for the new system. The ones that could not be solved by DDAR alone were filtered and
%            added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; d = on_circum d a b c; e = intersection_ll e a c b d;
%            f = intersection_ll f a d b c; g = parallelogram g d e c; h = reflect h e a d ? eqangle d h h g d
%            f f g
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 102 -> 46.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2012_g2,conjecture,
    ! [E,A,C,F,D,B,H,G] :
      ( ( collinear(E,A,C)
        & collinear(F,A,D)
        & collinear(F,B,C)
        & collinear(E,B,D)
        & congruent(A,E,A,H)
        & congruent(D,E,C,G)
        & congruent(D,E,D,H)
        & congruent(D,G,C,E)
        & concyclic(D,A,B,C)
        & parallel(D,E,C,G)
        & parallel(D,G,C,E)
        & perpendicular(A,D,E,H)
        & sameOrientation(B,E,F,D,F,G)
        & sameOrientation(A,D,E,A,H,D)
        & not_collinear(A,B,C)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,C,D)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,D,F)
        & not_collinear(D,E,F)
        & not_collinear(D,F,H)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(A,B)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,H)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(D,H)
        & not_equal(E,F)
        & not_equal(E,H)
        & not_equal(F,G)
        & not_equal(F,H)
        & not_equal(G,H) )
     => ( fullAngle(D,F,F,G) = fullAngle(D,H,G,H) ) ) ).
