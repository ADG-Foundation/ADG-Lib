%------------------------------------------------------------------------------
% File     : ex-gao_gao_M_M021-64 (original name: ex-gao/gao/M/M021-64.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/gao/M/M021-64
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CB = AB$; $CA = AB$; $D$ is the midpoint of $BA$; $C$, $E$, $A$ are collinear;
%            $DE = DA$; $DF = DA$; $C$, $F$, $B$ are collinear. Non-degeneracy: $A$, $D$, $E$ are not
%            collinear, $B$, $D$, $F$ are not collinear, $A \neq B$, \ldots (5 in all). Then $AE = EF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/gao/M/M021-64.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 11.502 s, urr 93.808 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.650 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 7.356 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.701 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.482 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.514 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.559 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 13.7 s / 9.0 s; tuned 24-strategy portfolio, 24 cores: 7.3 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   12 (   7 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, midpoint, collinear, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; EQDISTANCE C B A B; EQDISTANCE C A A B; MIDPOINT D B A;
%            ON_LINE E A C; ON_CIRCLE E D A; ON_CIRCLE F D A; ON_LINE F B C
%          : JGEX goal: SHOW: EQDISTANCE A E E F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 24 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 24 -> 23.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 12.
fof(ex_gao_gao_m_m021_64,conjecture,
    ! [C,B,A,D,E,F] :
      ( ( congruent(C,B,A,B)
        & congruent(C,A,A,B)
        & midpoint(D,B,A)
        & collinear(C,E,A)
        & congruent(D,E,D,A)
        & congruent(D,F,D,A)
        & collinear(C,F,B)
        & not_collinear(A,D,E)
        & not_collinear(B,D,F)
        & not_equal(A,B)
        & not_equal(A,F)
        & not_equal(E,F) )
     => ( congruent(A,E,E,F) ) ) ).
