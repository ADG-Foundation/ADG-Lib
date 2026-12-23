%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_61-80_80 (original name: 6_GDD_FULL/61-80/80.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/61-80/80
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AU] = \angle[AU,AC]$; $C$, $U$, $B$ are collinear; $O$ is the circumcenter
%            of $ABC$; $AT \perp AO$; $C$, $T$, $B$ are collinear. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $U$, $T$ are not collinear, $A \neq O$, \ldots (7 in all). Then $TA = TU$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/61-80/80.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 2.332 s, urr 2.095 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.060 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.04 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.167 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.442 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.481 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.441 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 31.1 s / 14.2 s; tuned 24-strategy portfolio, 24 cores: 17.8 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   12 (   5 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., collinear, circumcenter, perpendicular,
%                                      not_collinear, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C U O T; TRIANGLE A B C; ANGLE_BISECTOR U B A C; ON_LINE U B C;
%            CIRCLE O A B C; LINE O A; ON_TLINE A T A O; ON_LINE T B C
%          : JGEX goal: SHOW: EQDISTANCE T A T U
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 all 14 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 14 -> 13.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 13 -> 8.
fof(c_6_gdd_full_61_80_80,conjecture,
    ! [A,B,U,C,O,T] :
      ( ( fullAngle(A,B,A,U) = fullAngle(A,U,A,C)
        & collinear(C,U,B)
        & circumcenter(O,A,B,C)
        & perpendicular(A,T,A,O)
        & collinear(C,T,B)
        & not_collinear(A,B,C)
        & not_collinear(A,U,T)
        & not_equal(A,O)
        & not_equal(A,B)
        & not_equal(A,U)
        & not_equal(A,C)
        & not_equal(A,T) )
     => ( congruent(T,A,T,U) ) ) ).
