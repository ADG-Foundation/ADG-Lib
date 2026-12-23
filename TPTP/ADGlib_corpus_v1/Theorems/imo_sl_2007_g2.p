%------------------------------------------------------------------------------
% File     : imo_sl_2007_g2 (original name: imo_sl_2007_g2, larger_imo_eval.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2007, G2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $BX = TX$; $BX1 = T1X1$; $X$, $A$, $B$, $M$ are concyclic; $X1$, $A$, $B$, $M$ are
%            concyclic; $\angle[CT,MT] = \angle[MT,TU]$; $\angle[CT1,MT1] = \angle[MT1,T1U1]$; $M$ is the
%            midpoint of $BC$; $N$ is the midpoint of $BT$; $N1$ is the midpoint of $BT1$; $MT \perp MX$;
%            $MT1 \perp MX1$. Non-degeneracy: $A$, $B$, $M$ are not collinear, $N$, $T$, $X$ are not
%            collinear, $N1$, $T1$, $X1$ are not collinear, \ldots (18 in all). Then
%            $\angle[BT,TU] = \angle[BT1,T1U1]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/larger_imo_eval.txt, entry imo_sl_2007_g2
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 12.914 s (2026-12-05, after removing unused non-degeneracy/orientation premises).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 29.636 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.9 s / 3.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 34.3 s.
% Syntax   : Number of points        :   12
%            Number of premises      :   29 (  11 main;   18 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, concyclic, fullAngle = ..., midpoint, perpendicular,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset larger_imo_eval.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = iso_triangle a b c; m = midpoint m b c; x = on_circum x a b m; t =
%            on_tline t m m x, on_circle t x b; n = midpoint n t b; u = on_aline u t m m t c; x1 = on_circum
%            x1 a b m; t1 = on_tline t1 m m x1, on_circle t1 x1 b; n1 = midpoint n1 t1 b; u1 = on_aline u1 t1
%            m m t1 c ? eqangle u t t b u1 t1 t1 b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 302 -> 42.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%          : The Newclid formulation contains auxiliary points (given by the source, not added by us);
%            an adapted shortlist problem, not a faithful IMO formulation.
%          : Premises: 2026-12-05 cut further: 4 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 42 -> 38.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 38 -> 27.
fof(imo_sl_2007_g2,conjecture,
    ! [A,C,B,X,T,X1,T1,M,U,U1,N,N1] :
      ( ( congruent(B,X,T,X)
        & congruent(B,X1,T1,X1)
        & concyclic(X,A,B,M)
        & concyclic(X1,A,B,M)
        & fullAngle(C,T,M,T) = fullAngle(M,T,T,U)
        & fullAngle(C,T1,M,T1) = fullAngle(M,T1,T1,U1)
        & midpoint(M,B,C)
        & midpoint(N,B,T)
        & midpoint(N1,B,T1)
        & perpendicular(M,T,M,X)
        & perpendicular(M,T1,M,X1)
        & not_collinear(A,B,M)
        & not_collinear(N,T,X)
        & not_collinear(N1,T1,X1)
        & not_equal(B,C)
        & not_equal(B,T)
        & not_equal(B,T1)
        & not_equal(M,X)
        & not_equal(M,X1)
        & not_equal(A,X)
        & not_equal(A,X1)
        & not_equal(C,T)
        & not_equal(C,T1)
        & not_equal(M,N)
        & not_equal(M,T)
        & not_equal(M,N1)
        & not_equal(M,T1)
        & not_equal(T,U)
        & not_equal(T1,U1) )
     => ( fullAngle(B,T,T,U) = fullAngle(B,T1,T1,U1) ) ) ).
