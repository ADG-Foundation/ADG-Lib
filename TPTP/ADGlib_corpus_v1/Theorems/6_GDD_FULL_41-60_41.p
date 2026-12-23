%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_41-60_41 (original name: 6_GDD_FULL/41-60/41.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/41-60/41
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AI] = \angle[AI,AC]$; $\angle[BA,BI] = \angle[BI,BC]$; $L$ is the foot of
%            the perpendicular from $I$ to $BC$; $X$ is the foot of the perpendicular from $B$ to $AI$; $Y$ is
%            the foot of the perpendicular from $I$ to $AC$. Non-degeneracy: $A$, $B$, $C$ are not collinear,
%            $I$, $Y$, $L$ are not collinear, $L \neq B$, \ldots (13 in all). Then $L$, $X$, $Y$ are
%            collinear.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/41-60/41.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 53.533 s, urr 54.963 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 9.909 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 9.645 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 39.264 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 24.762 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 24.938 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 24.860 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.7 s / 1.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 105.3 s / 122.0 s; tuned 24-strategy portfolio, 24 cores: 11.0 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   18 (   5 main;   13 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., foot, not_collinear, not_equal, collinear
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C I Y L X; TRIANGLE A B C; INCENTER I A B C; LINE A I; LINE I B;
%            LINE I C; FOOT Y I A C; FOOT L I B C; FOOT X B A I
%          : JGEX goal: SHOW: COLLINEAR X Y L
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 59 -> 28; proved
%            again with the full ADGlib (198.297 s). Cutting premises makes the conjecture stronger.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 28 -> 25.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 25 -> 16.
fof(c_6_gdd_full_41_60_41,conjecture,
    ! [A,B,I,C,L,X,Y] :
      ( ( fullAngle(A,B,A,I) = fullAngle(A,I,A,C)
        & fullAngle(B,A,B,I) = fullAngle(B,I,B,C)
        & foot(L,I,B,C)
        & foot(X,B,A,I)
        & foot(Y,I,A,C)
        & not_collinear(A,B,C)
        & not_collinear(I,Y,L)
        & not_equal(L,B)
        & not_equal(A,C)
        & not_equal(A,I)
        & not_equal(B,C)
        & not_equal(B,X)
        & not_equal(C,Y)
        & not_equal(C,L)
        & not_equal(I,X)
        & not_equal(L,X)
        & not_equal(A,B)
        & not_equal(B,I) )
     => ( collinear(L,X,Y) ) ) ).
