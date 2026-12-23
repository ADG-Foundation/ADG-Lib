%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_81-109_95 (original name: 6_GDD_FULL/81-109/95.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/81-109/95
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AS,AB] = \angle[AC,AA1]$; $F$ is the circumcenter of $ABC$; $FP = FA$; $A1$,
%            $P$, $A$ are collinear; $FQ = FA$; $S$, $Q$, $A$ are collinear. Non-degeneracy: $A$, $B$, $C$ are
%            not collinear, $A$, $P$, $Q$ are not collinear, $A \neq A1$, \ldots (8 in all). Then
%            $BC \parallel PQ$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/81-109/95.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 3.402 s, urr 13.266 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 2.952 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.812 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.94 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.697 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.697 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.601 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.7 s / 1.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 5.1 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   14 (   6 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., circumcenter, congruent, collinear, not_collinear,
%                                      not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C A1 S F P Q; TRIANGLE A B C; MIDPOINT A1 C B; LINE A A1;
%            ON_ALINE S A B C A A1; ON_LINE S B C; CIRCLE F A B C; ON_CIRCLE P F A; ON_LINE P A A1;
%            ON_CIRCLE Q F A; ON_LINE Q A S; LINE P Q
%          : JGEX goal: SHOW: PARALLEL B C P Q
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 19 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 19 -> 10.
fof(c_6_gdd_full_81_109_95,conjecture,
    ! [A,S,B,C,A1,F,P,Q] :
      ( ( fullAngle(A,S,A,B) = fullAngle(A,C,A,A1)
        & circumcenter(F,A,B,C)
        & congruent(F,P,F,A)
        & collinear(A1,P,A)
        & congruent(F,Q,F,A)
        & collinear(S,Q,A)
        & not_collinear(A,B,C)
        & not_collinear(A,P,Q)
        & not_equal(A,A1)
        & not_equal(A,S)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(P,Q) )
     => ( parallel(B,C,P,Q) ) ) ).
