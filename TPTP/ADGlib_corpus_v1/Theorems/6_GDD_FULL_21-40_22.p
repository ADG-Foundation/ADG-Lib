%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_21-40_22 (original name: 6_GDD_FULL/21-40/22.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/21-40/22
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $PO \perp AC$; $QO \perp AB$; $P$, $N$, $O$ are collinear; $ON = OA$; $Q$, $M$, $O$
%            are collinear; $OM = OA$; $C$, $E$, $A$ are collinear; $M$, $E$, $N$ are collinear; $B$, $D$, $A$
%            are collinear; $M$, $D$, $N$ are collinear. Non-degeneracy: $N \neq O$, $E \neq A$, $D \neq A$,
%            \ldots (9 in all). Then $\angle[DA,DE] = \angle[ED,EA]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/21-40/22.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 1.815 s, urr 2.68 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.268 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.854 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.626 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.647 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.647 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.586 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.2 s / 1.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            135.6 s / 9.9 s; 24 / 48 cores: 0.9 s / 2.8 s; tuned 24-strategy portfolio, 24 cores: 0.7 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   19 (  10 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, collinear, congruent, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O P Q N M E D; CIRCLE O A B C; LINE A C; LINE A B; FOOT P O A C;
%            FOOT Q O A B; ON_LINE N O P; ON_CIRCLE N O A; ON_LINE M O Q; ON_CIRCLE M O A; LINE M N;
%            ON_LINE E A C; ON_LINE E N M; ON_LINE D A B; ON_LINE D N M
%          : JGEX goal: SHOW: EQANGLE A D E D E A
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 25 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 25 -> 24.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 19.
fof(c_6_gdd_full_21_40_22,conjecture,
    ! [P,O,A,C,Q,B,N,M,E,D] :
      ( ( perpendicular(P,O,A,C)
        & perpendicular(Q,O,A,B)
        & collinear(P,N,O)
        & congruent(O,N,O,A)
        & collinear(Q,M,O)
        & congruent(O,M,O,A)
        & collinear(C,E,A)
        & collinear(M,E,N)
        & collinear(B,D,A)
        & collinear(M,D,N)
        & not_equal(N,O)
        & not_equal(E,A)
        & not_equal(D,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(O,P)
        & not_equal(O,Q)
        & not_equal(N,M)
        & not_equal(E,D) )
     => ( fullAngle(D,A,D,E) = fullAngle(E,D,E,A) ) ) ).
