%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_01-20_15 (original name: 6_GDD_FULL/01-20/15.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/01-20/15
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the foot of the perpendicular from $A$ to $BC$; $E$ is the foot of the
%            perpendicular from $B$ to $AC$; $F$ is the foot of the perpendicular from $C$ to $AB$; $G$ is the
%            foot of the perpendicular from $F$ to $BC$; $H$ is the foot of the perpendicular from $F$ to
%            $AC$; $I$ is the foot of the perpendicular from $D$ to $AB$; $K$ is the foot of the perpendicular
%            from $E$ to $AB$. Non-degeneracy: $A$, $C$, $F$ are not collinear, $B$, $C$, $F$ are not
%            collinear, $C$, $F$, $H$ are not collinear, \ldots (21 in all). Then $G$, $H$, $K$, $I$ are
%            concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/01-20/15.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 108.92 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 35.784 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 48.318 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 92.811 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 5.637 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.744 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.644 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.3 s / 2.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 79.5 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   28 (   7 main;   21 non-degeneracy;    0 order/orientation)
%            Predicates used         : foot, not_collinear, not_equal, concyclic
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H K I; TRIANGLE A B C; FOOT D A B C; FOOT E B A C;
%            FOOT F C A B; FOOT G F B C; FOOT H F A C; FOOT K E A B; FOOT I D A B
%          : JGEX goal: SHOW: CYCLIC H K I G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 154 -> 48. Cutting premises makes the conjecture stronger.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 46 -> 43.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 43 -> 42.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Diagram facts used by Newclid's proof.

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 42 -> 28.
fof(c_6_gdd_full_01_20_15_needed_axioms,conjecture,
    ! [D,A,B,C,E,F,G,H,I,K] :
      ( ( foot(D,A,B,C)
        & foot(E,B,A,C)
        & foot(F,C,A,B)
        & foot(G,F,B,C)
        & foot(H,F,A,C)
        & foot(I,D,A,B)
        & foot(K,E,A,B)
        & not_collinear(A,C,F)
        & not_collinear(B,C,F)
        & not_collinear(C,F,H)
        & not_collinear(D,F,I)
        & not_collinear(E,F,H)
        & not_collinear(H,K,I)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,G)
        & not_equal(D,G)
        & not_equal(E,K)
        & not_equal(F,G)
        & not_equal(F,K)
        & not_equal(G,H)
        & not_equal(G,K)
        & not_equal(G,I) )
     => ( concyclic(G,H,K,I) ) ) ).
