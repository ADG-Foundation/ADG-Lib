%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_21-40_29 (original name: 6_GDD_FULL/21-40/29.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/21-40/29
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DA \perp BC$; $P$ is the foot of the perpendicular from $D$ to $AC$; $Q$ is the foot
%            of the perpendicular from $D$ to $AB$. Non-degeneracy: $B$, $Q$, $P$ are not collinear,
%            $Q \neq A$, $P \neq A$, \ldots (11 in all). Then $C$, $B$, $Q$, $P$ are concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/21-40/29.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 12.53 s, urr 16.968 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 8.123 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 9.873 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 6.336 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.361 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.259 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.245 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.4 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 69.4 s / 36.5 s; tuned 24-strategy portfolio, 24 cores: 4.4 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   14 (   3 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, foot, not_collinear, not_equal, concyclic
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D Q P; TRIANGLE A B C; FOOT D A B C; FOOT Q D A B; FOOT P D A C;
%            LINE B P; LINE C Q
%          : JGEX goal: SHOW: CYCLIC B Q P C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 17 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 17 -> 16.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 16 -> 15.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 15 -> 14.
fof(c_6_gdd_full_21_40_29,conjecture,
    ! [D,A,B,C,P,Q] :
      ( ( perpendicular(D,A,B,C)
        & foot(P,D,A,C)
        & foot(Q,D,A,B)
        & not_collinear(B,Q,P)
        & not_equal(Q,A)
        & not_equal(P,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(C,Q)
        & not_equal(C,P)
        & not_equal(D,P)
        & not_equal(D,Q) )
     => ( concyclic(C,B,Q,P) ) ) ).
