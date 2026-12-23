%------------------------------------------------------------------------------
% File     : 3_JAR_JAR01_-_new_9point (original name: 3_JAR_JAR01_-_new_9point) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 3_JAR_JAR01_-_new_9p
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $N$ is the circumcenter of $DFE$; $B$, $M$, $A$ are collinear; $NM = ND$; $D$ is the
%            foot of the perpendicular from $A$ to $BC$; $E$ is the foot of the perpendicular from $B$ to
%            $AC$; $F$ is the foot of the perpendicular from $C$ to $AB$. Non-degeneracy: $A$, $B$, $E$ are
%            not collinear, $A$, $D$, $M$ are not collinear, $B$, $D$, $M$ are not collinear, \ldots (11 in
%            all). Then $M$ is the midpoint of $AB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] 3_JAR_JAR01_-_new_9point
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 26.319 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 12.694 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 15.588 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 24.815 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 6.235 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 14.434 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.297 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.5 s / 1.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 102.4 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   17 (   6 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, foot, not_collinear, not_equal, midpoint
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F N M; FOOT D A B C; FOOT E B A C; FOOT F C A B;
%            CIRCUMCENTER N D F E; INTERSECTION_LC M A B N D
%          : JGEX goal: SHOW: MIDPOINT M A B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 88 -> 35. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 146.307 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 28 axioms used) 35 -> 29.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 29 -> 27.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 27 -> 17.
fof(c_3_jar_jar01___new_9point_needed_axioms,conjecture,
    ! [N,D,F,E,B,M,A,C] :
      ( ( circumcenter(N,D,F,E)
        & collinear(B,M,A)
        & congruent(N,M,N,D)
        & foot(D,A,B,C)
        & foot(E,B,A,C)
        & foot(F,C,A,B)
        & not_collinear(A,B,E)
        & not_collinear(A,D,M)
        & not_collinear(B,D,M)
        & not_collinear(D,E,F)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(B,F)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(F,M) )
     => ( midpoint(M,A,B) ) ) ).
