%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_81-109_88 (original name: 6_GDD_FULL/81-109/88.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/81-109/88
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $A$ is the midpoint of $PL$; $B$ is the midpoint of $QL$; $X$, $P1$, $O$ are
%            collinear; $B$, $P1$, $L$ are collinear; $A$ is the foot of the perpendicular from $L$ to $OX$;
%            $B$ is the foot of the perpendicular from $L$ to $OY$. Non-degeneracy: $O$, $P$, $Q$ are not
%            collinear, $A \neq O$, $P1 \neq O$, \ldots (10 in all). Order and orientation: $BLO$ and $BOQ$
%            have the same orientation. Then $P1$, $O$, $P$, $Q$ are concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/81-109/88.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 20.142 s, urr 57.34 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 13.049 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 18.865 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 15.884 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.215 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.276 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.328 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.7 s / 1.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 80.6 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   17 (   6 main;   10 non-degeneracy;    1 order/orientation)
%            Predicates used         : midpoint, collinear, sameOrientation, foot, not_collinear, not_equal,
%                                      concyclic
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT O X L A Y B P Q Q1 P1; LINE O X; FOOT A L O X; LINE O Y; FOOT B L O Y;
%            REFLECTION P L A; REFLECTION Q L B; ON_LINE Q1 L A; ON_LINE Q1 O Y; ON_LINE P1 O X;
%            ON_LINE P1 L B
%          : JGEX goal: SHOW: CYCLIC O P Q P1
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-18: premises cut from 36 to 31, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 31 -> 28.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 28 -> 26.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 26 -> 17.
fof(c_6_gdd_full_81_109_88,conjecture,
    ! [A,P,L,B,Q,X,P1,O,Y] :
      ( ( midpoint(A,P,L)
        & midpoint(B,Q,L)
        & collinear(X,P1,O)
        & collinear(B,P1,L)
        & sameOrientation(B,L,O,B,O,Q)
        & foot(A,L,O,X)
        & foot(B,L,O,Y)
        & not_collinear(O,P,Q)
        & not_equal(A,O)
        & not_equal(P1,O)
        & not_equal(P,P1)
        & not_equal(Q,P1)
        & not_equal(A,L)
        & not_equal(L,P)
        & not_equal(L,Q)
        & not_equal(O,Y)
        & not_equal(O,X) )
     => ( concyclic(P1,O,P,Q) ) ) ).
