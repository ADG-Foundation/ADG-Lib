%------------------------------------------------------------------------------
% File     : imo_sl_2018_g2_constr (original name: imo_sl_2018_g2_constr, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2018, G2 (constr)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $CMY$; $Z$, $A$, $M$ are collinear; $X$, $B$, $P$ are
%            collinear; $Y$, $C$, $P$ are collinear; $AC = AB$; $CO = OZ$; $\angle[MX,PX] = \angle[PY,MY]$;
%            $M$ is the midpoint of $BC$; $AP \parallel BC$. Non-degeneracy: $C$, $M$, $Y$ are not collinear,
%            $A$, $P$, $X$ are not collinear, $B$, $X$, $Z$ are not collinear, \ldots (11 in all). Order and
%            orientation: $ABM$ and $AMC$ have the same orientation. Then $Y$, $A$, $P$, $X$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2018_g2_constr
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 8.164 s (premise-cut version, 2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 18.703 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.4 s / 2.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 122.6 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   21 (   9 main;   11 non-degeneracy;    1 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, fullAngle = ..., midpoint, parallel,
%                                      sameOrientation, not_collinear, not_equal, concyclic
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid statement: a b c = iso_triangle a b c; m = midpoint m b c; p = on_pline p a b c; x =
%            on_line x p b; y = on_line y p c, eqangle3 y m p x p m; o = circle o c m y; z = on_line z a m,
%            on_circle z o c ? cyclic a p x y
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 127 -> 44.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%          : The Newclid formulation contains auxiliary points (given by the source, not added by us);
%            an adapted shortlist problem, not a faithful IMO formulation.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 44 -> 19.
fof(imo_sl_2018_g2_constr,conjecture,
    ! [O,C,M,Y,Z,A,X,B,P] :
      ( ( circumcenter(O,C,M,Y)
        & collinear(Z,A,M)
        & collinear(X,B,P)
        & collinear(Y,C,P)
        & congruent(A,C,A,B)
        & congruent(C,O,O,Z)
        & fullAngle(M,X,P,X) = fullAngle(P,Y,M,Y)
        & midpoint(M,B,C)
        & parallel(A,P,B,C)
        & sameOrientation(A,B,M,A,M,C)
        & not_collinear(C,M,Y)
        & not_collinear(A,P,X)
        & not_collinear(B,X,Z)
        & not_collinear(M,Y,Z)
        & not_equal(B,C)
        & not_equal(A,P)
        & not_equal(A,Z)
        & not_equal(M,X)
        & not_equal(P,Y)
        & not_equal(P,X)
        & not_equal(M,Y) )
     => ( (concyclic(Y,A,P,X)) ) ) ).
