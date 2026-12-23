%------------------------------------------------------------------------------
% File     : imo_sl_2000_g6_constr (original name: imo_sl_2000_g6_constr, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2000, G6 (constr)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AY = BY$; $BU = AU$; $\angle[AB,BU] = \angle[BH,BX]$;
%            $\angle[AB,BY] = \angle[BH,BC]$; $\angle[AD,AX] = \angle[BX,BC]$;
%            $\angle[AD,DX] = \angle[CX,BC]$; $BH \perp CX$. Non-degeneracy: $A$, $D$, $X$ are not collinear,
%            $A \neq B$, $C \neq X$, \ldots (11 in all). Order and orientation: $AUY$ and $BYU$ have the same
%            orientation; \ldots (3 in all). Then $CY = DY$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2000_g6_constr
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 67.236 s (2026-12-05, after the second removal of unused non-degeneracy premises).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 87.023 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 163.1 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   21 (   7 main;   11 non-degeneracy;    3 order/orientation)
%            Predicates used         : congruent, fullAngle = ..., perpendicular, sameOrientation, not_collinear,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid statement: x b c d = quadrangle x b c d; a = on_aline a d x x c b, eqangle3 a d x b x c;
%            h = foot h b x c; y = on_aline y b a c b h, on_bline y a b; u = on_aline u b a x b h, on_bline u
%            a b ? cong y c y d
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 96 -> 34.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%          : The Newclid formulation contains auxiliary points (given by the source, not added by us);
%            an adapted shortlist problem, not a faithful IMO formulation.
%          : Premises: 2026-12-05 cut further: 6 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 34 -> 28.
%          : Premises: 2026-12-05 cut further: 1 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 28 -> 27.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 27 -> 14.
fof(imo_sl_2000_g6_constr,conjecture,
    ! [X,C,H,A,Y,B,U,D] :
      ( ( congruent(A,Y,B,Y)
        & congruent(B,U,A,U)
        & fullAngle(A,B,B,U) = fullAngle(B,H,B,X)
        & fullAngle(A,B,B,Y) = fullAngle(B,H,B,C)
        & fullAngle(A,D,A,X) = fullAngle(B,X,B,C)
        & fullAngle(A,D,D,X) = fullAngle(C,X,B,C)
        & perpendicular(B,H,C,X)
        & sameOrientation(A,U,Y,B,Y,U)
        & sameOrientation(A,D,Y,A,X,U)
        & sameOrientation(B,C,Y,B,X,U)
        & not_collinear(A,D,X)
        & not_equal(A,B)
        & not_equal(C,X)
        & not_equal(B,H)
        & not_equal(B,U)
        & not_equal(B,X)
        & not_equal(B,Y)
        & not_equal(B,C)
        & not_equal(A,D)
        & not_equal(A,X)
        & not_equal(D,X) )
     => ( congruent(C,Y,D,Y) ) ) ).
