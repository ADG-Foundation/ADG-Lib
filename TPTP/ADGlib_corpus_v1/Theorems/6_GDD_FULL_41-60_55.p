%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_41-60_55 (original name: 6_GDD_FULL/41-60/55.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/41-60/55
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \perp AC$; $O$ is the midpoint of $CB$; $A$, $F$, $C$ are collinear; $M$, $F$,
%            $B$ are collinear; $D$, $E$, $A$ are collinear; $M$, $E$, $B$ are collinear; $D$ is the foot of
%            the perpendicular from $A$ to $BC$; $M$ is the foot of the perpendicular from $B$ to $AO$.
%            Non-degeneracy: $A$, $F$, $E$ are not collinear, $B \neq C$, $B \neq A$, \ldots (7 in all). Then
%            $EA = EF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/41-60/55.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 3.64 s, urr 14.487 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.886 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 5.521 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 7.027 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.509 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.410 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.452 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 11.1 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   15 (   8 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, midpoint, collinear, foot, not_collinear, not_equal,
%                                      congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT B C A D O M G F E; R_TRIANGLE A B C; FOOT D A B C; MIDPOINT O C B;
%            CIRCLE O A; LINE A O; FOOT M B A O; ON_LINE G B M; ON_CIRCLE G O A; ON_LINE F C A; ON_LINE F B M;
%            ON_LINE E A D; ON_LINE E B M
%          : JGEX goal: SHOW: EQDISTANCE E A E F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 86 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 27 -> 22; proved
%            again with the full ADGlib (5.37 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 22 -> 21.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 21 -> 15.
fof(c_6_gdd_full_41_60_55,conjecture,
    ! [A,B,C,O,M,F,D,E] :
      ( ( perpendicular(A,B,A,C)
        & midpoint(O,C,B)
        & collinear(A,F,C)
        & collinear(M,F,B)
        & collinear(D,E,A)
        & collinear(M,E,B)
        & foot(D,A,B,C)
        & foot(M,B,A,O)
        & not_collinear(A,F,E)
        & not_equal(B,C)
        & not_equal(B,A)
        & not_equal(B,M)
        & not_equal(C,A)
        & not_equal(A,D)
        & not_equal(A,O) )
     => ( congruent(E,A,E,F) ) ) ).
