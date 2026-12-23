%------------------------------------------------------------------------------
% File     : ex-gao_ex160_4_e17f (original name: ex-gao/ex160/4/e17f.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/4/e17f
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB = BC$; $AB \parallel CD$; $AD \parallel BC$; $AB \perp BC$; $C$, $E$, $A$ are
%            collinear; $F$ is the foot of the perpendicular from $E$ to $AD$; $G$ is the foot of the
%            perpendicular from $E$ to $DC$. Non-degeneracy: $B \neq C$, $E \neq G$, $A \neq D$, \ldots (5 in
%            all). Order and orientation: $AFG$ and $BFE$ have the same orientation; \ldots (2 in all). Then
%            $FG = BE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/4/e17f.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 612.835 s, urr 921.825 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 59.881 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 40.989 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 36.922 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 32.647 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 34.241 s (constructive form 12-06 (square/parallelogram given by its defining properties only)).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 34.667 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   7 main;    5 non-degeneracy;    2 order/orientation)
%            Predicates used         : congruent, parallel, perpendicular, collinear, sameOrientation,
%                                      foot, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; SQUARE A B C D; LINE A C; ON_LINE E A C; FOOT F E A D;
%            FOOT G E D C; LINE B E; LINE F G
%          : JGEX goal: SHOW: EQDISTANCE F G B E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameOrientation(A,B,D,B,C,D),
%            sameOrientation(B,C,D,C,G,E), sameside(C,A,E,C,D,G), sameside(A,D,F,D,C,G)
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 35 -> 30. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 319.133 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 36 axioms used) 30 -> 30.
%          : Premises: 2026-12-05 the premise congruent(B,C,C,D) removed: it follows from the others; without it, casc proves
%            the conjecture in 92.9 s (found while making the premises illustratable).
%          : Premises: 2026-12-06 (agreed) the JGEX construction(s) kept in constructive form only (the translator expands them into
%            more properties than needed): SQUARE ABCD: removed congruent(A,C,B,D), perpendicular(A,C,B,D); added congruent(A,B,B,C).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 28 -> 13.
fof(ex_gao_ex160_4_e17f_needed_axioms,conjecture,
    ! [A,B,C,D,E,F,G] :
      ( ( congruent(A,B,B,C)
        & parallel(A,B,C,D)
        & parallel(A,D,B,C)
        & perpendicular(A,B,B,C)
        & collinear(C,E,A)
        & sameOrientation(A,F,G,B,F,E)
        & sameOrientation(A,C,G,B,D,F)
        & foot(F,E,A,D)
        & foot(G,E,D,C)
        & not_equal(B,C)
        & not_equal(E,G)
        & not_equal(A,D)
        & not_equal(C,D)
        & not_equal(A,B) )
     => ( congruent(F,G,B,E) ) ) ).
