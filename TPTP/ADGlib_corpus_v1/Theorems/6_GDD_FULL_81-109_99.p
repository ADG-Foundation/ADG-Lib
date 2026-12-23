%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_81-109_99 (original name: 6_GDD_FULL/81-109/99.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/81-109/99
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AC,AN] = \angle[AM,AB]$; $P$ is the foot of the perpendicular from $M$ to
%            $AC$; $Q$ is the foot of the perpendicular from $M$ to $AB$. Non-degeneracy: $M$, $Q$, $P$ are
%            not collinear, $Q \neq A$, $P \neq A$, \ldots (8 in all). Then $AN \perp PQ$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/81-109/99.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 4.259 s, urr 11.863 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 2.354 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.021 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.064 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.742 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.954 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.851 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            119.6 s / not proved; 24 / 48 cores: 8.2 s / 3.7 s; tuned 24-strategy portfolio, 24 cores: 2.4 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   11 (   3 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., foot, not_collinear, not_equal, perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C M N Q P; LINE A B; LINE A C; LINE A M; LINE A N;
%            EQANGLE C A N M A B; FOOT Q M A B; FOOT P M A C; LINE Q P
%          : JGEX goal: SHOW: PERPENDICULAR A N P Q
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 13 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 13 -> 9.
fof(c_6_gdd_full_81_109_99,conjecture,
    ! [A,C,N,M,B,P,Q] :
      ( ( fullAngle(A,C,A,N) = fullAngle(A,M,A,B)
        & foot(P,M,A,C)
        & foot(Q,M,A,B)
        & not_collinear(M,Q,P)
        & not_equal(Q,A)
        & not_equal(P,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,N)
        & not_equal(A,M)
        & not_equal(P,Q) )
     => ( perpendicular(A,N,P,Q) ) ) ).
