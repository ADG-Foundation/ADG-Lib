%------------------------------------------------------------------------------
% File     : ex-gao_gao_M_M010-26 (original name: ex-gao/gao/M/M010-26.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/gao/M/M010-26
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DA \parallel BC$; $DC \parallel AB$; $E$ is the midpoint of $BD$; $D$, $F$, $C$ are
%            collinear; $B$, $G$, $A$ are collinear; $F$, $G$, $E$ are collinear; $F$, $H$, $E$ are collinear;
%            $D$, $H$, $A$ are collinear; $C$, $I$, $B$ are collinear; $F$, $I$, $E$ are collinear.
%            Non-degeneracy: $A \neq B$, $A \neq D$, $B \neq C$, \ldots (6 in all). Order and orientation:
%            $BEI$ and $DEH$ have the same orientation; \ldots (2 in all). Then $FH = GI$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/gao/M/M010-26.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 13.828 s, urr 723.22 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 7.943 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 11.501 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 15.047 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.940 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.206 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 8.293 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.8 s / 1.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 110.8 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   18 (  10 main;    6 non-degeneracy;    2 order/orientation)
%            Predicates used         : parallel, midpoint, collinear, sameOrientation, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; ON_PLINE D A B C; ON_PLINE D C A B; MIDPOINT E B D;
%            ON_LINE F C D; ON_LINE G A B; ON_LINE G E F; ON_LINE H E F; ON_LINE H A D; ON_LINE I B C;
%            ON_LINE I E F
%          : JGEX goal: SHOW: EQDISTANCE F H G I
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 80 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 36 -> 35; proved
%            again with the full ADGlib (22.919 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 35 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 35 -> 34.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 34 -> 18.
fof(ex_gao_gao_m_m010_26,conjecture,
    ! [D,A,B,C,E,F,G,H,I] :
      ( ( parallel(D,A,B,C)
        & parallel(D,C,A,B)
        & midpoint(E,B,D)
        & collinear(D,F,C)
        & collinear(B,G,A)
        & collinear(F,G,E)
        & collinear(F,H,E)
        & collinear(D,H,A)
        & collinear(C,I,B)
        & collinear(F,I,E)
        & sameOrientation(B,E,I,D,E,H)
        & sameOrientation(B,G,I,D,F,H)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(E,F) )
     => ( congruent(F,H,G,I) ) ) ).
