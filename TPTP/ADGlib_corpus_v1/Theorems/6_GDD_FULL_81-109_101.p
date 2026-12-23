%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_81-109_101 (original name: 6_GDD_FULL/81-109/101.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/81-109/101
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $H$ is the midpoint of $CB$; $H$, $D$, $O$ are
%            collinear; $B$, $D$, $A$ are collinear; $CE \perp CO$; $AE \perp AO$. Non-degeneracy: $A$, $B$,
%            $C$ are not collinear, $A$, $C$, $E$ are not collinear, $A$, $D$, $E$ are not collinear, \ldots
%            (10 in all). Then $D$, $A$, $O$, $E$ are concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/81-109/101.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 9.961 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.967 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 21.214 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 2.938 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.205 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.787 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.686 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 133.6 s; tuned 24-strategy portfolio, 24 cores: 8.1 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   16 (   6 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, midpoint, collinear, perpendicular, not_collinear,
%                                      not_equal, concyclic
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O H D E; TRIANGLE A B C; CIRCLE O A B C; LINE C O; LINE O A;
%            MIDPOINT H C B; LINE O H; ON_LINE D O H; ON_LINE D A B; ON_TLINE C E C O; ON_TLINE A E A O
%          : JGEX goal: SHOW: CYCLIC A O E D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 61 -> 24. Cutting premises makes the conjecture stronger.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 14.
fof(c_6_gdd_full_81_109_101_needed_axioms,conjecture,
    ! [O,A,B,C,H,D,E] :
      ( ( circumcenter(O,A,B,C)
        & midpoint(H,C,B)
        & collinear(H,D,O)
        & collinear(B,D,A)
        & perpendicular(C,E,C,O)
        & perpendicular(A,E,A,O)
        & not_collinear(A,B,C)
        & not_collinear(A,C,E)
        & not_collinear(A,D,E)
        & not_equal(D,O)
        & not_equal(A,O)
        & not_equal(B,H)
        & not_equal(C,O)
        & not_equal(O,H)
        & not_equal(C,E)
        & not_equal(A,E) )
     => ( concyclic(D,A,O,E) ) ) ).
