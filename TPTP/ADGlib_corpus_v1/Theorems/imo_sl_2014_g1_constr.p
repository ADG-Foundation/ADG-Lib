%------------------------------------------------------------------------------
% File     : imo_sl_2014_g1_constr (original name: imo_sl_2014_g1_constr, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2014, G1 (constr)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $P$, $A$, $M$ are collinear; $Q$, $A$, $N$ are
%            collinear; $P$, $B$, $C$ are collinear; $Q$, $B$, $C$ are collinear; $X$, $B$, $M$ are collinear;
%            $X$, $C$, $N$ are collinear; $AP = MP$; $AQ = NQ$; $\angle[AB,AP] = \angle[AC,BC]$;
%            $\angle[AB,BC] = \angle[AC,AQ]$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $X$
%            are not collinear, $C \neq X$, \ldots (8 in all). Order and orientation: $BMP$ and $CQN$ have the
%            same orientation. Then $OX = AO$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2014_g1_constr
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 37.570 s (2026-12-05, after removing unused non-degeneracy/orientation premises).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 39.897 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.4 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 19.9 s / 20.7 s; tuned 24-strategy portfolio, 24 cores: 8.7 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   20 (  11 main;    8 non-degeneracy;    1 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, fullAngle = ..., sameOrientation,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid statement: a b c = triangle a b c; p = on_line p b c, on_aline p a b b c a; q = on_line q
%            b c, on_aline q a c c b a; m = mirror m a p; n = mirror n a q; x = on_line x b m, on_line x c n;
%            o = circle o a b c; l = mirror l c o ? cong o x o a
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 172 -> 37; points no longer occurring removed: L.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%          : Premises: 2026-12-05 cut further: 2 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 37 -> 35.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 35 -> 15.
fof(imo_sl_2014_g1_constr,conjecture,
    ! [O,A,B,C,P,M,Q,N,X] :
      ( ( circumcenter(O,A,B,C)
        & collinear(P,A,M)
        & collinear(Q,A,N)
        & collinear(P,B,C)
        & collinear(Q,B,C)
        & collinear(X,B,M)
        & collinear(X,C,N)
        & congruent(A,P,M,P)
        & congruent(A,Q,N,Q)
        & fullAngle(A,B,A,P) = fullAngle(A,C,B,C)
        & fullAngle(A,B,B,C) = fullAngle(A,C,A,Q)
        & sameOrientation(B,M,P,C,Q,N)
        & not_collinear(A,B,C)
        & not_collinear(A,B,X)
        & not_equal(C,X)
        & not_equal(A,B)
        & not_equal(A,P)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(A,Q) )
     => ( congruent(O,X,A,O) ) ) ).
