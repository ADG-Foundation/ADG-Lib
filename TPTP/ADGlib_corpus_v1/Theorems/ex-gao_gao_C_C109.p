%------------------------------------------------------------------------------
% File     : ex-gao_gao_C_C109 (original name: ex-gao/gao/C/C109.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/gao/C/C109
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DC \parallel AB$; $D$, $E$, $B$ are collinear; $C$, $E$, $A$ are collinear; $D$,
%            $F$, $A$ are collinear; $FE \parallel AB$; $C$, $G$, $B$ are collinear; $F$, $G$, $E$ are
%            collinear. Non-degeneracy: $A$, $B$, $E$ are not collinear, $A \neq B$, $C \neq D$, \ldots (4 in
%            all). Order and orientation: $ABD$ and $DFE$ have the same orientation; \ldots (2 in all). Then
%            $FE = EG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/gao/C/C109.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 43.43 s, urr 57.378 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 11.133 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 10.637 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 20.354 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 5.390 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 8.404 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 9.168 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 17.8 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   13 (   7 main;    4 non-degeneracy;    2 order/orientation)
%            Predicates used         : parallel, collinear, sameOrientation, not_collinear, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; ON_PLINE D C A B; ON_LINE E B D; ON_LINE E A C;
%            ON_LINE F A D; ON_PLINE F E A B; ON_LINE G B C; ON_LINE G E F
%          : JGEX goal: SHOW: EQDISTANCE F E E G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 27 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 27 -> 26.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 26 -> 13.
fof(ex_gao_gao_c_c109,conjecture,
    ! [D,C,A,B,E,F,G] :
      ( ( parallel(D,C,A,B)
        & collinear(D,E,B)
        & collinear(C,E,A)
        & collinear(D,F,A)
        & parallel(F,E,A,B)
        & collinear(C,G,B)
        & collinear(F,G,E)
        & sameOrientation(A,B,D,D,F,E)
        & sameOrientation(A,B,C,C,E,G)
        & not_collinear(A,B,E)
        & not_equal(A,B)
        & not_equal(C,D)
        & not_equal(E,F) )
     => ( congruent(F,E,E,G) ) ) ).
