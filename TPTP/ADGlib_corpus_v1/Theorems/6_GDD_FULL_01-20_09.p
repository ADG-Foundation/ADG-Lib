%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_01-20_09 (original name: 6_GDD_FULL/01-20/09.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/01-20/09
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$ is the foot of the perpendicular from $P$ to $AC$; $F1$ is the foot of the
%            perpendicular from $P$ to $AD$; $F2$ is the foot of the perpendicular from $P1$ to $AC$; $F3$ is
%            the foot of the perpendicular from $P1$ to $AD$; $L$ is the foot of the perpendicular from $P$ to
%            $AB$; $M$ is the foot of the perpendicular from $P1$ to $AB$. Non-degeneracy: $P$, $F$, $L$ are
%            not collinear, $P$, $F1$, $L$ are not collinear, $P1$, $F2$, $M$ are not collinear, \ldots (17 in
%            all). Then $\angle[LF,LF1] = \angle[MF2,MF3]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/01-20/09.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 84.053 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 11.398 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 16.518 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 18.212 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 10.240 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.531 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.582 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.5 s / 2.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 102.3 s / 46.2 s; tuned 24-strategy portfolio, 24 cores: 56.9 s.
% Syntax   : Number of points        :   12
%            Number of premises      :   23 (   6 main;   17 non-degeneracy;    0 order/orientation)
%            Predicates used         : foot, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B D O C P F P1 F2 F3 F1 ...; CIRCLE O A B D; ON_CIRCLE C O A;
%            LINE A B; LINE B D; LINE D C; LINE C A; ON_CIRCLE P O A; FOOT F P A C; ON_CIRCLE P1 O A;
%            FOOT F2 P1 A C; LINE A D; FOOT F3 P1 A D; FOOT F1 P A D; FOOT L P A B; FOOT M P1 A B; LINE F L;
%            LINE L F1; LINE F2 M; LINE M F3
%          : JGEX goal: SHOW: EQANGLE F L F1 F2 M F3
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 362 -> 33.
%            Cutting premises makes the conjecture stronger.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 33 -> 32.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 32 -> 29.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 29 -> 19.
fof(c_6_gdd_full_01_20_09_needed_axioms,conjecture,
    ! [A,B,D,C,P,P1,F,F1,F2,F3,L,M] :
      ( ( foot(F,P,A,C)
        & foot(F1,P,A,D)
        & foot(F2,P1,A,C)
        & foot(F3,P1,A,D)
        & foot(L,P,A,B)
        & foot(M,P1,A,B)
        & not_collinear(P,F,L)
        & not_collinear(P,F1,L)
        & not_collinear(P1,F2,M)
        & not_collinear(P1,F3,M)
        & not_equal(F,A)
        & not_equal(F2,A)
        & not_equal(F3,A)
        & not_equal(F1,A)
        & not_equal(L,A)
        & not_equal(M,A)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,C)
        & not_equal(L,F)
        & not_equal(L,F1)
        & not_equal(M,F2)
        & not_equal(M,F3) )
     => ( fullAngle(L,F,L,F1) = fullAngle(M,F2,M,F3) ) ) ).
