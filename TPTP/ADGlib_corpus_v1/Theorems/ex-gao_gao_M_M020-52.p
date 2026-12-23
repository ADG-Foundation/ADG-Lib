%------------------------------------------------------------------------------
% File     : ex-gao_gao_M_M020-52 (original name: ex-gao/gao/M/M020-52.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/gao/M/M020-52
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC = AB$; $AD = AB$; $AE = AB$; $ED \parallel BC$. Non-degeneracy: $E \neq D$,
%            $B \neq C$. Order and orientation: $ABE$ and $ADC$ have the same orientation. Then $DC = EB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/gao/M/M020-52.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 8.948 s, urr 7.905 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.810 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 2.061 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 11.433 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.467 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.516 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.311 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.4 s / 0.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 117.9 s; tuned 24-strategy portfolio, 24 cores: 10.6 s.
% Syntax   : Number of points        :    5
%            Number of premises      :    7 (   4 main;    2 non-degeneracy;    1 order/orientation)
%            Predicates used         : congruent, parallel, sameOrientation, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E; ON_CIRCLE C A B; ON_CIRCLE D A B; ON_CIRCLE E A B;
%            ON_PLINE E D B C
%          : JGEX goal: SHOW: EQDISTANCE D C E B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 premises cut 15 -> 13.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 13 -> 7.
fof(ex_gao_gao_m_m020_52,conjecture,
    ! [A,C,B,D,E] :
      ( ( congruent(A,C,A,B)
        & congruent(A,D,A,B)
        & congruent(A,E,A,B)
        & parallel(E,D,B,C)
        & sameOrientation(A,B,E,A,D,C)
        & not_equal(E,D)
        & not_equal(B,C) )
     => ( congruent(D,C,E,B) ) ) ).
