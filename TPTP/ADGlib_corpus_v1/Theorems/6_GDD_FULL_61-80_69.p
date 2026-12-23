%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_61-80_69 (original name: 6_GDD_FULL/61-80/69.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/61-80/69
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$ is the midpoint of $BA$; $DA \perp DB$; $E$ is the circumcenter of $ACD$; $F$ is
%            the circumcenter of $BDC$. Non-degeneracy: $A$, $C$, $D$ are not collinear, $B$, $C$, $D$ are not
%            collinear, $D \neq A$, \ldots (6 in all). Then $ED \perp DF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/61-80/69.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.219 s, urr 1.066 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.764 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.783 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.748 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.444 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.445 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.445 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            103.3 s / 50.9 s; 24 / 48 cores: 5.6 s / 2.7 s; tuned 24-strategy portfolio, 24 cores: 1.8 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   10 (   4 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, perpendicular, circumcenter, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; LINE A B; MIDPOINT C B A; R_TRIANGLE D A B;
%            CIRCLE E A C D; CIRCLE F B D C
%          : JGEX goal: SHOW: PERPENDICULAR E D D F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 premises cut 13 -> 11.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 11 -> 6.
fof(c_6_gdd_full_61_80_69,conjecture,
    ! [C,B,A,D,E,F] :
      ( ( midpoint(C,B,A)
        & perpendicular(D,A,D,B)
        & circumcenter(E,A,C,D)
        & circumcenter(F,B,D,C)
        & not_collinear(A,C,D)
        & not_collinear(B,C,D)
        & not_equal(D,A)
        & not_equal(D,B)
        & not_equal(E,D)
        & not_equal(D,F) )
     => ( perpendicular(E,D,D,F) ) ) ).
