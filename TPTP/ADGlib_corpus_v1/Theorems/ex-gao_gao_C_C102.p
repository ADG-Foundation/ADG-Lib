%------------------------------------------------------------------------------
% File     : ex-gao_gao_C_C102 (original name: ex-gao/gao/C/C102.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/gao/C/C102
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DA = BC$; $E$ is the midpoint of $CD$; $F$ is the midpoint of $BA$; $C$, $G$, $B$
%            are collinear; $F$, $G$, $E$ are collinear; $D$, $H$, $A$ are collinear; $F$, $H$, $E$ are
%            collinear; $I$ is the midpoint of $BD$. Non-degeneracy: $B$, $C$, $D$ are not collinear, $B$,
%            $F$, $I$ are not collinear, $G \neq B$, \ldots (9 in all). Then $\angle[AH,HF] = \angle[FG,GB]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/gao/C/C102.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 73.244 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 47.153 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 73.346 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 84.566 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 26.555 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 27.619 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 24.728 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.4 s / 3.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 175.4 s; tuned 24-strategy portfolio, 24 cores: 12.5 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   17 (   8 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, midpoint, collinear, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; EQDISTANCE D A B C; MIDPOINT E C D; MIDPOINT F B A;
%            ON_LINE G B C; ON_LINE G E F; ON_LINE H A D; ON_LINE H E F; MIDPOINT I B D
%          : JGEX goal: SHOW: EQANGLE A H H F F G G B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 121 -> 32. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 115.284 s on a 48-core server;
%            85.8 s on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 30 axioms used) 32 -> 30.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 18 -> 17.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 30 -> 18.
fof(ex_gao_gao_c_c102_needed_axioms,conjecture,
    ! [D,A,B,C,E,F,G,H,I] :
      ( ( congruent(D,A,B,C)
        & midpoint(E,C,D)
        & midpoint(F,B,A)
        & collinear(C,G,B)
        & collinear(F,G,E)
        & collinear(D,H,A)
        & collinear(F,H,E)
        & midpoint(I,B,D)
        & not_collinear(B,C,D)
        & not_collinear(B,F,I)
        & not_equal(G,B)
        & not_equal(H,A)
        & not_equal(A,B)
        & not_equal(E,F)
        & not_equal(E,I)
        & not_equal(F,G)
        & not_equal(F,H) )
     => ( fullAngle(A,H,H,F) = fullAngle(F,G,G,B) ) ) ).
