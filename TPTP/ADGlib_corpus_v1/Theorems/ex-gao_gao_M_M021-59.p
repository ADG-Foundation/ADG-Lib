%------------------------------------------------------------------------------
% File     : ex-gao_gao_M_M021-59 (original name: ex-gao/gao/M/M021-59.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/gao/M/M021-59
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC = AB$; $AD = AB$; $A$, $E$, $B$ are collinear; $AE = AB$; $F$ is the foot of the
%            perpendicular from $B$ to $CD$; $G$ is the foot of the perpendicular from $E$ to $CD$.
%            Non-degeneracy: $B$, $C$, $E$ are not collinear, $A \neq D$, $E \neq G$, \ldots (5 in all). Order
%            and orientation: $BCF$ and $BED$ have the same orientation. Then $FC = DG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/gao/M/M021-59.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 15.942 s, urr 36.259 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 24.658 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 18.151 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 12.318 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 8.493 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 8.910 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 8.752 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.4 s / 1.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 55.8 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   12 (   6 main;    5 non-degeneracy;    1 order/orientation)
%            Predicates used         : congruent, collinear, sameOrientation, foot, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; ON_CIRCLE C A B; ON_CIRCLE D A B; ON_LINE E B A;
%            ON_CIRCLE E A B; FOOT F B C D; FOOT G E C D
%          : JGEX goal: SHOW: EQDISTANCE F C D G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 24 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 24 -> 23.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 12.
fof(ex_gao_gao_m_m021_59,conjecture,
    ! [A,C,B,D,E,F,G] :
      ( ( congruent(A,C,A,B)
        & congruent(A,D,A,B)
        & collinear(A,E,B)
        & congruent(A,E,A,B)
        & sameOrientation(B,C,F,B,E,D)
        & foot(F,B,C,D)
        & foot(G,E,C,D)
        & not_collinear(B,C,E)
        & not_equal(A,D)
        & not_equal(E,G)
        & not_equal(C,D)
        & not_equal(D,G) )
     => ( congruent(F,C,D,G) ) ) ).
