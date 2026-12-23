%------------------------------------------------------------------------------
% File     : gclc_thm_0285_Example85 (original name: thm_0285_Example85.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 85 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_area_method.ax, ADGlib_constants.ax).
% English  : Assume that $DA \parallel BC$; $DC \parallel AB$; $P$, $B$, $C$ are collinear; $QP \parallel AB$;
%            $QA \parallel BC$; $N$, $P$, $D$ are collinear; $N$, $Q$, $C$ are collinear; $M$, $P$, $A$ are
%            collinear; $M$, $Q$, $B$ are collinear. Non-degeneracy: $A$, $B$, $D$ are not collinear, $A$,
%            $B$, $Q$ are not collinear, $A$, $D$, $P$ are not collinear, \ldots (13 in all). Then
%            $\mathit{signedRatio(A,D,M,N)} = \frac{2}{1}$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0285_Example85.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 685.408 s, urr memory limit (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 203.583 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 206.926 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 76.971 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 5.732 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.056 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.052 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 1.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 84.3 s / 36.9 s; tuned 24-strategy portfolio, 24 cores: 8.3 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   22 (   9 main;   13 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, collinear, not_collinear, not_equal, signedRatio = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 20; point B 80 20; point C 110 70; line ab A B; line bc B C;
%            parallel ad A bc; parallel cd C ab; intersec D ad cd; online P B C; parallel pq' P ab;
%            intersec Q pq' ad; line pd' P D; line qc' Q C; intersec N pd' qc'; line pa' P A; line qb' Q B;
%            intersec M pa' qb'
%          : Translated automatically.
%          : Goal: 2026-11-14 GCLC's goal with signed ratios (signedRatio, negate) or harmonic, faithful and
%            a single atom.
%          : 2026-11-23 proved (Vampire casc, ADGlib + ADGlib_area_method, limit 300 s, 176.6 s) with the area-
%            method lemmas of ADGlib_area_method.ax (signed areas, co-side theorem, guarded sign rules); moved
%            from Unknown/gclc; premises cut via the step proofs of a hand-reconstructed proof: 87 -> 30.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 30 -> 27.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 22 -> 21.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 27 -> 22.
fof(gclc_thm_0285_example85,conjecture,
    ! [D,A,B,C,P,Q,N,M] :
      ( ( parallel(D,A,B,C)
        & parallel(D,C,A,B)
        & collinear(P,B,C)
        & parallel(Q,P,A,B)
        & parallel(Q,A,B,C)
        & collinear(N,P,D)
        & collinear(N,Q,C)
        & collinear(M,P,A)
        & collinear(M,Q,B)
        & not_collinear(A,B,D)
        & not_collinear(A,B,Q)
        & not_collinear(A,D,P)
        & not_collinear(P,Q,N)
        & not_collinear(P,Q,M)
        & not_equal(B,C)
        & not_equal(A,B)
        & not_equal(A,Q)
        & not_equal(B,P)
        & not_equal(C,D)
        & not_equal(D,N)
        & not_equal(P,Q)
        & not_equal(D,A) )
     => ( signedRatio(A,D,M,N) = r_2_1 ) ) ).
