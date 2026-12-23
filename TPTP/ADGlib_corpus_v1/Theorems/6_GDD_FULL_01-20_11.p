%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_01-20_11 (original name: 6_GDD_FULL/01-20/11.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/01-20/11
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $L$ is the midpoint of $AB$; $M$ is the midpoint of $CB$; $N$ is the midpoint of
%            $AC$; $D$ is the foot of the perpendicular from $A$ to $BC$. Non-degeneracy: $D$, $L$, $M$ are
%            not collinear, $A \neq B$, $A \neq D$, \ldots (8 in all). Then $N$, $L$, $D$, $M$ are concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/01-20/11.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 7.472 s, urr 111.326 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 9.207 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 2.997 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 8.579 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.514 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.922 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.617 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.6 s / 1.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 108.3 s / 54.2 s; tuned 24-strategy portfolio, 24 cores: 47.9 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   12 (   4 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, foot, not_collinear, not_equal, concyclic
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D L M N; TRIANGLE A B C; FOOT D A B C; MIDPOINT L A B;
%            MIDPOINT M C B; MIDPOINT N A C; LINE L N; LINE N D; LINE M L
%          : JGEX goal: SHOW: CYCLIC L D M N
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 premises cut 17 -> 16.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 16 -> 15.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 15 -> 12.
fof(c_6_gdd_full_01_20_11,conjecture,
    ! [L,A,B,M,C,N,D] :
      ( ( midpoint(L,A,B)
        & midpoint(M,C,B)
        & midpoint(N,A,C)
        & foot(D,A,B,C)
        & not_collinear(D,L,M)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(D,N)
        & not_equal(L,N)
        & not_equal(M,N) )
     => ( concyclic(N,L,D,M) ) ) ).
