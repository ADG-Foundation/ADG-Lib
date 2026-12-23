%------------------------------------------------------------------------------
% File     : ex-gao_gao_M_M09-14 (original name: ex-gao/gao/M/M09-14.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/gao/M/M09-14
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the midpoint of $CB$; $E$ is the midpoint of $BA$; $F$ is the midpoint of
%            $CA$; $D$, $G$, $A$ are collinear; $F$, $G$, $E$ are collinear. Non-degeneracy: $A \neq B$,
%            $A \neq C$, $B \neq C$. Order and orientation: $AFG$ and $DEG$ have the same orientation; \ldots
%            (2 in all). Then $EG = GF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/gao/M/M09-14.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 9.14 s, urr 18.746 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 8.899 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 14.061 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 3.913 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.605 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.688 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.532 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.9 s / 1.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 45.4 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   10 (   5 main;    3 non-degeneracy;    2 order/orientation)
%            Predicates used         : midpoint, collinear, sameOrientation, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; MIDPOINT D C B; MIDPOINT E B A; MIDPOINT F C A;
%            ON_LINE G A D; ON_LINE G E F
%          : JGEX goal: SHOW: EQDISTANCE E G G F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-24 ground cut (Vampire with only the axioms of its proof): all 20 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 10.
fof(ex_gao_gao_m_m09_14,conjecture,
    ! [D,C,B,E,A,F,G] :
      ( ( midpoint(D,C,B)
        & midpoint(E,B,A)
        & midpoint(F,C,A)
        & collinear(D,G,A)
        & collinear(F,G,E)
        & sameOrientation(A,F,G,D,E,G)
        & sameOrientation(C,D,F,D,E,F)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C) )
     => ( congruent(E,G,G,F) ) ) ).
