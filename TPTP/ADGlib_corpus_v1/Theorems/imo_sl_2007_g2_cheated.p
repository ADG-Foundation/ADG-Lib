%------------------------------------------------------------------------------
% File     : imo_sl_2007_g2_cheated (original name: imo_sl_2007_g2_cheated, larger_imo_eval.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2007, G2 (cheated)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $BX = TX$; $X$, $A$, $B$, $M$ are concyclic; $\angle[AB,AM] = \angle[TU,MT]$; $M$ is
%            the midpoint of $BC$; $N$ is the midpoint of $BT$; $MT \perp MX$. Non-degeneracy: $A$, $B$, $M$
%            are not collinear, $B \neq C$, $B \neq T$, \ldots (13 in all). Then
%            $\angle[BT,TU] = \angle[MT,CT]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/larger_imo_eval.txt, entry imo_sl_2007_g2_cheated
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.174 s (2026-12-05, after removing unused non-degeneracy/orientation premises).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.655 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.4 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 21.2 s / 22.7 s; tuned 24-strategy portfolio, 24 cores: 4.2 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   19 (   6 main;   13 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, concyclic, fullAngle = ..., midpoint, perpendicular,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset larger_imo_eval.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = iso_triangle a b c; m = midpoint m b c; x = on_circum x a b m; t =
%            on_tline t m m x, on_circle t x b; u = on_aline u t m b a m; n = midpoint n t b ? eqangle u t t b
%            c t t m
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 93 -> 21.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%          : The Newclid formulation contains auxiliary points (given by the source, not added by us);
%            an adapted shortlist problem, not a faithful IMO formulation.
%          : Premises: 2026-12-05 cut further: 1 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 21 -> 20.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 16.
fof(imo_sl_2007_g2_cheated,conjecture,
    ! [A,C,B,X,T,M,U,N] :
      ( ( congruent(B,X,T,X)
        & concyclic(X,A,B,M)
        & fullAngle(A,B,A,M) = fullAngle(T,U,M,T)
        & midpoint(M,B,C)
        & midpoint(N,B,T)
        & perpendicular(M,T,M,X)
        & not_collinear(A,B,M)
        & not_equal(B,C)
        & not_equal(B,T)
        & not_equal(M,X)
        & not_equal(A,X)
        & not_equal(B,N)
        & not_equal(C,T)
        & not_equal(M,N)
        & not_equal(M,T)
        & not_equal(N,X)
        & not_equal(A,B)
        & not_equal(A,M)
        & not_equal(T,U) )
     => ( fullAngle(B,T,T,U) = fullAngle(M,T,C,T) ) ) ).
