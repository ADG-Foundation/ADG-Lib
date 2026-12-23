%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_01-20_03 (original name: 6_GDD_FULL/01-20/03.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/01-20/03
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$, $H$, $B$ are collinear; $F$, $H$, $C$ are collinear; $A1$ is the midpoint of
%            $CB$; $P$ is the midpoint of $EB$; $Q$ is the midpoint of $FC$; $D$ is the foot of the
%            perpendicular from $A$ to $BC$; $E$ is the foot of the perpendicular from $B$ to $AC$; $F$ is the
%            foot of the perpendicular from $C$ to $AB$. Non-degeneracy: $H$, $A1$, $P$ are not collinear,
%            $H$, $P$, $Q$ are not collinear, $H \neq B$, \ldots (16 in all). Then $D$, $P$, $Q$, $H$ are
%            concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/01-20/03.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 85.661 s, urr 428.483 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 15.117 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 15.051 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 15.133 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 5.894 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 12.083 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.039 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.3 s / 3.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            158.4 s / 166.8 s; 24 / 48 cores: 19.4 s / 16.6 s; tuned 24-strategy portfolio, 24 cores: 7.7 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   24 (   8 main;   16 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, midpoint, foot, not_collinear, not_equal, concyclic
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F H a1 P Q; TRIANGLE A B C; FOOT D A B C; FOOT E B A C;
%            FOOT F C A B; ON_LINE H B E; ON_LINE H C F; MIDPOINT a1 C B; MIDPOINT P E B; MIDPOINT Q F C
%          : JGEX goal: SHOW: CYCLIC P Q H D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 160 -> 43.
%            Cutting premises makes the conjecture stronger.
%          : 2026-11-18: premises cut from 43 to 40, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 40 -> 38.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 38 -> 37.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 37 -> 24.
fof(c_6_gdd_full_01_20_03_needed_axioms,conjecture,
    ! [E,H,B,F,C,A1,P,Q,D,A] :
      ( ( collinear(E,H,B)
        & collinear(F,H,C)
        & midpoint(A1,C,B)
        & midpoint(P,E,B)
        & midpoint(Q,F,C)
        & foot(D,A,B,C)
        & foot(E,B,A,C)
        & foot(F,C,A,B)
        & not_collinear(H,A1,P)
        & not_collinear(H,P,Q)
        & not_equal(H,B)
        & not_equal(H,C)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,H)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,H)
        & not_equal(D,A1)
        & not_equal(A1,Q) )
     => ( concyclic(D,P,Q,H) ) ) ).
