%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_41-60_54 (original name: 6_GDD_FULL/41-60/54.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/41-60/54
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \perp AC$; $DA \perp BC$; $O$ is the midpoint of $CB$; $MB \perp AO$; $D$, $E$,
%            $A$ are collinear; $M$, $E$, $B$ are collinear. Non-degeneracy: $B$, $A$, $E$ are not collinear,
%            $B \neq C$, $B \neq A$, \ldots (7 in all). Then $EA = EB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/41-60/54.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 3.109 s, urr 3.687 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 2.581 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 2.631 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 3.494 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.749 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.700 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.739 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 74.7 s / 40.1 s; tuned 24-strategy portfolio, 24 cores: 7.3 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   13 (   6 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, midpoint, collinear, not_collinear, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT B C A D O M G F E; R_TRIANGLE A B C; FOOT D A B C; MIDPOINT O C B;
%            CIRCLE O A; LINE A O; FOOT M B A O; ON_LINE G B M; ON_CIRCLE G O A; ON_LINE F C A; ON_LINE F B M;
%            ON_LINE E A D; ON_LINE E B M
%          : JGEX goal: SHOW: EQDISTANCE E A E B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 18 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 18 -> 16.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 16 -> 13.
fof(c_6_gdd_full_41_60_54,conjecture,
    ! [A,B,C,D,O,M,E] :
      ( ( perpendicular(A,B,A,C)
        & perpendicular(D,A,B,C)
        & midpoint(O,C,B)
        & perpendicular(M,B,A,O)
        & collinear(D,E,A)
        & collinear(M,E,B)
        & not_collinear(B,A,E)
        & not_equal(B,C)
        & not_equal(B,A)
        & not_equal(B,M)
        & not_equal(C,A)
        & not_equal(A,D)
        & not_equal(A,O) )
     => ( congruent(E,A,E,B) ) ) ).
