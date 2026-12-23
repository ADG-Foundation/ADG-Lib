%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_01-20_10 (original name: 6_GDD_FULL/01-20/10.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/01-20/10
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$, $P$, $C$ are collinear; $B$, $P$, $A$ are collinear; $C$, $E$, $B$ are
%            collinear; $O1$ is the circumcenter of $CDE$; $O$ is the circumcenter of $EBA$; $O1Q = O1C$;
%            $OQ = OA$. Non-degeneracy: $A$, $B$, $E$ are not collinear, $C$, $D$, $E$ are not collinear, $D$,
%            $P$, $Q$ are not collinear, \ldots (7 in all). Then $A$, $P$, $D$, $Q$ are concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/01-20/10.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.907 s, urr 111.716 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.064 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.904 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.105 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.545 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.586 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.592 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 18.5 s / 7.6 s; tuned 24-strategy portfolio, 24 cores: 5.6 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   14 (   7 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, circumcenter, congruent, not_collinear, not_equal, concyclic
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D P E O1 O Q; QUADRANGLE A B C D; ON_LINE P C D; ON_LINE P A B;
%            ON_LINE E B C; ON_LINE E A D; CIRCLE O1 C D E; CIRCLE O E B A; ON_CIRCLE Q O1 C; ON_CIRCLE Q O A
%          : JGEX goal: SHOW: CYCLIC P D Q A
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 25 premises used.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 25 -> 24.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 14.
fof(c_6_gdd_full_01_20_10,conjecture,
    ! [D,P,C,B,A,E,O1,O,Q] :
      ( ( collinear(D,P,C)
        & collinear(B,P,A)
        & collinear(C,E,B)
        & circumcenter(O1,C,D,E)
        & circumcenter(O,E,B,A)
        & congruent(O1,Q,O1,C)
        & congruent(O,Q,O,A)
        & not_collinear(A,B,E)
        & not_collinear(C,D,E)
        & not_collinear(D,P,Q)
        & not_equal(P,A)
        & not_equal(A,D)
        & not_equal(A,Q)
        & not_equal(E,Q) )
     => ( (concyclic(A,P,D,Q)) ) ) ).
