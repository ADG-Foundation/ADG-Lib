%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_01-20_08 (original name: 6_GDD_FULL/01-20/08.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/01-20/08
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F1$, $K$, $G1$ are collinear; $F$, $K$, $G$ are collinear; $F$ is the foot of the
%            perpendicular from $P$ to $AC$; $F1$ is the foot of the perpendicular from $P1$ to $AC$; $G$ is
%            the foot of the perpendicular from $P$ to $AB$; $G1$ is the foot of the perpendicular from $P1$
%            to $AB$. Non-degeneracy: $A$, $G1$, $F1$ are not collinear, $G \neq A$, $F \neq A$, \ldots (14 in
%            all). Then $\angle[AP,AP1] = \angle[KF1,KF]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/01-20/08.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 25.675 s, urr 485.011 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 15.637 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 17.844 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 43.997 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4 with 7 constant facts moved to unused, 1000 s, 48-core server: 2.838 s (premise-cut version, final round of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.839 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.840 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.7 s / 2.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 17.9 s / 42.4 s; tuned 24-strategy portfolio, 24 cores: 20.8 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   20 (   6 main;   14 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, foot, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O P G F P1 G1 F1 K; TRIANGLE A B C; CIRCLE O A B C;
%            ON_CIRCLE P O A; FOOT G P A B; FOOT F P A C; ON_CIRCLE P1 O A; FOOT G1 P1 A B; FOOT F1 P1 A C;
%            LINE G1 F1; LINE F G; ON_LINE K G1 F1; ON_LINE K G F; LINE P A; LINE A P1
%          : JGEX goal: SHOW: EQANGLE P A P1 F1 K F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 219 -> 28. Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 28 premises used.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 28 -> 27.
%          : Premises: 2026-12-04 (final round) premises not used by the portfolio proof of the cut version removed: 27 -> 25.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 25 -> 18.
fof(c_6_gdd_full_01_20_08_needed_axioms,conjecture,
    ! [A,B,C,P,P1,F1,K,G1,F,G] :
      ( ( collinear(F1,K,G1)
        & collinear(F,K,G)
        & foot(F,P,A,C)
        & foot(F1,P1,A,C)
        & foot(G,P,A,B)
        & foot(G1,P1,A,B)
        & not_collinear(A,G1,F1)
        & not_equal(G,A)
        & not_equal(F,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(P,G)
        & not_equal(P,F)
        & not_equal(G,F)
        & not_equal(F,K)
        & not_equal(P1,G1)
        & not_equal(P1,F1)
        & not_equal(F1,K)
        & not_equal(A,P)
        & not_equal(A,P1) )
     => ( fullAngle(A,P,A,P1) = fullAngle(K,F1,K,F) ) ) ).
