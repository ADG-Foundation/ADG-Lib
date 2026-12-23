%------------------------------------------------------------------------------
% File     : imo_sl_2017_g1_constr (original name: imo_sl_2017_g1_constr, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2017, G1 (constr)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $H$, $A$, $C$ are collinear; $P$, $A$, $E$ are collinear; $P$, $B$, $C$ are
%            collinear; $Q$, $B$, $C$ are collinear; $H$, $B$, $D$ are collinear; $M1$, $B$, $I$ are
%            collinear; $M2$, $C$, $I$ are collinear; $Q$, $D$, $E$ are collinear; $AB = BC$; $BC = CD$;
%            $\angle[AB,AE] = \angle[CD,BC]$; $\angle[AB,BC] = \angle[CD,DE]$; $M1$ is the midpoint of $AC$;
%            $M2$ is the midpoint of $BD$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $B$, $C$, $D$ are
%            not collinear, $A$, $B$, $P$ are not collinear, \ldots (50 in all). Order and orientation: $ABI$
%            and $BCI$ have the same orientation; \ldots (2 in all). Then $BC \perp EH$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2017_g1_constr
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 4.1 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 4.7 s / 4.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   11
%            Number of premises      :   66 (  14 main;   50 non-degeneracy;    2 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., midpoint, sameOrientation,
%                                      not_collinear, not_equal, perpendicular
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid statement: b a c = iso_triangle b a c; d = eqdistance d c b c; e = on_aline e a b b c d,
%            on_aline e d c c b a; h = intersection_ll h a c b d; m1 = midpoint m1 a c; m2 = midpoint m2 b d;
%            i = intersection_ll i b m1 c m2; p = intersection_ll p e a b c; q = intersection_ll q e d b c ?
%            perp e h b c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 230 -> 66.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2017_g1_constr,conjecture,
    ! [H,A,C,P,E,B,Q,D,M1,I,M2] :
      ( ( collinear(H,A,C)
        & collinear(P,A,E)
        & collinear(P,B,C)
        & collinear(Q,B,C)
        & collinear(H,B,D)
        & collinear(M1,B,I)
        & collinear(M2,C,I)
        & collinear(Q,D,E)
        & congruent(A,B,B,C)
        & congruent(B,C,C,D)
        & fullAngle(A,B,A,E) = fullAngle(C,D,B,C)
        & fullAngle(A,B,B,C) = fullAngle(C,D,D,E)
        & midpoint(M1,A,C)
        & midpoint(M2,B,D)
        & sameOrientation(A,B,I,B,C,I)
        & sameOrientation(B,C,I,C,D,I)
        & not_collinear(A,B,C)
        & not_collinear(B,C,D)
        & not_collinear(A,B,P)
        & not_collinear(A,C,I)
        & not_collinear(A,I,P)
        & not_collinear(B,C,I)
        & not_collinear(C,D,I)
        & not_collinear(C,D,Q)
        & not_collinear(D,I,Q)
        & not_collinear(E,P,Q)
        & not_collinear(I,P,Q)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,I)
        & not_equal(C,I)
        & not_equal(D,E)
        & not_equal(A,B)
        & not_equal(A,H)
        & not_equal(A,I)
        & not_equal(A,P)
        & not_equal(A,M1)
        & not_equal(B,H)
        & not_equal(B,P)
        & not_equal(B,Q)
        & not_equal(B,M1)
        & not_equal(B,M2)
        & not_equal(C,D)
        & not_equal(C,H)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(C,M1)
        & not_equal(C,M2)
        & not_equal(D,H)
        & not_equal(D,I)
        & not_equal(D,Q)
        & not_equal(D,M2)
        & not_equal(E,H)
        & not_equal(E,I)
        & not_equal(E,P)
        & not_equal(E,Q)
        & not_equal(H,I)
        & not_equal(H,M1)
        & not_equal(H,M2)
        & not_equal(I,P)
        & not_equal(I,Q)
        & not_equal(I,M1)
        & not_equal(I,M2)
        & not_equal(P,Q) )
     => ( perpendicular(B,C,E,H) ) ) ).
