%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_41-60_60 (original name: 6_GDD_FULL/41-60/60.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/41-60/60
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the circumcenter of $ABC$; $E$ is the midpoint of $CB$; $F$ is the midpoint of
%            $AC$; $G$ is the midpoint of $BA$; $G$, $H$, $D$ are collinear; $DH = DA$; $I$ is the foot of the
%            perpendicular from $H$ to $AC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $I \neq A$,
%            $A \neq C$, \ldots (10 in all). Then $\angle[GF,GI] = \angle[GI,GE]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/41-60/60.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 50.843 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 19.438 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 9.674 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 19.91 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 11.053 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.764 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.188 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.0 s / 2.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 25.9 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   17 (   7 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, midpoint, collinear, congruent, foot, not_collinear,
%                                      not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; TRIANGLE A B C; CIRCLE D A B C; MIDPOINT E C B;
%            MIDPOINT F A C; MIDPOINT G B A; LINE D G; ON_LINE H D G; ON_CIRCLE H D A; FOOT I H A C; LINE G I;
%            LINE G F; LINE G E
%          : JGEX goal: SHOW: EQANGLE F G I I G E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-24 proved as a whole (Vampire casc, 48 cores, full library, 890.759 s on a 48-core server),
%            after the failed steps of Newclid's proof were proved there; premises: ground cut (points as
%            constants, each premise a hypothesis, only the axioms of the proof) 126 -> 24. Cutting premises makes
%            the conjecture stronger.
%          : 2026-11-24 the cut conjecture proved as a whole on the same server in 50.843 s; moved from
%            Unknown/newclid_proved_vampire_failed.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 24 -> 23.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 15.
fof(c_6_gdd_full_41_60_60,conjecture,
    ! [D,A,B,C,E,F,G,H,I] :
      ( ( circumcenter(D,A,B,C)
        & midpoint(E,C,B)
        & midpoint(F,A,C)
        & midpoint(G,B,A)
        & collinear(G,H,D)
        & congruent(D,H,D,A)
        & foot(I,H,A,C)
        & not_collinear(A,B,C)
        & not_equal(I,A)
        & not_equal(A,C)
        & not_equal(A,G)
        & not_equal(D,G)
        & not_equal(G,H)
        & not_equal(G,I)
        & not_equal(H,I)
        & not_equal(G,F)
        & not_equal(G,E) )
     => ( fullAngle(G,F,G,I) = fullAngle(G,I,G,E) ) ) ).
