%------------------------------------------------------------------------------
% File     : ex-gao_ex160_cyclic_001 (original name: ex-gao/ex160/cyclic/001.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/cyclic/001
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$ is the circumcenter of $ABC$; $EF = EA$; $D$, $F$, $A$ are collinear; $G$ is the
%            midpoint of $AD$; $B$, $H$, $A$ are collinear; $GH = GD$; $C$, $I$, $A$ are collinear; $GI = GD$;
%            $D$, $J$, $A$ are collinear; $I$, $J$, $H$ are collinear; $D$ is the foot of the perpendicular
%            from $A$ to $BC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $C$, $F$, $J$ are not
%            collinear, $F$, $I$, $J$ are not collinear, \ldots (11 in all). Then $C$, $I$, $J$, $F$ are
%            concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/cyclic/001.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 143.95 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 66.731 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 18.566 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 22.944 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 5.019 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.959 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.942 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 4.0 s / 4.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 58.5 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   22 (  11 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, collinear, midpoint, foot, not_collinear,
%                                      not_equal, concyclic
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I J; TRIANGLE A B C; FOOT D A B C; CIRCLE E A B C;
%            ON_CIRCLE F E A; ON_LINE F A D; MIDPOINT G A D; CIRCLE G D; ON_LINE H A B; ON_CIRCLE H G D;
%            ON_LINE I A C; ON_CIRCLE I G D; LINE H I; ON_LINE J A D; ON_LINE J H I
%          : JGEX goal: SHOW: CYCLIC I J F C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-24 proved as a whole (Vampire casc, 48 cores, full library, 241.705 s on a 48-core server),
%            after the failed steps of Newclid's proof were proved there; premises: ground cut (points as
%            constants, each premise a hypothesis, only the axioms of the proof) 167 -> 37. Cutting premises makes
%            the conjecture stronger.
%          : 2026-11-24 the cut conjecture proved as a whole on the same server in 143.95 s; moved from
%            Unknown/newclid_proved_vampire_failed.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 37 -> 33.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 33 -> 22.
fof(ex_gao_ex160_cyclic_001,conjecture,
    ! [E,A,B,C,F,D,G,H,I,J] :
      ( ( circumcenter(E,A,B,C)
        & congruent(E,F,E,A)
        & collinear(D,F,A)
        & midpoint(G,A,D)
        & collinear(B,H,A)
        & congruent(G,H,G,D)
        & collinear(C,I,A)
        & congruent(G,I,G,D)
        & collinear(D,J,A)
        & collinear(I,J,H)
        & foot(D,A,B,C)
        & not_collinear(A,B,C)
        & not_collinear(C,F,J)
        & not_collinear(F,I,J)
        & not_equal(F,A)
        & not_equal(H,A)
        & not_equal(I,A)
        & not_equal(A,D)
        & not_equal(A,G)
        & not_equal(B,C)
        & not_equal(C,I)
        & not_equal(H,I) )
     => ( (concyclic(C,I,J,F)) ) ) ).
