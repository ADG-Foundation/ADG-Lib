%------------------------------------------------------------------------------
% File     : 3_JAR_simson (original name: 3_JAR/simson.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 3_JAR/simson
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $OD = OA$; $E$ is the foot of the perpendicular
%            from $D$ to $BC$; $F$ is the foot of the perpendicular from $D$ to $AB$; $G$ is the foot of the
%            perpendicular from $D$ to $AC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $E \neq B$,
%            $F \neq A$, \ldots (13 in all). Then $E$, $G$, $F$ are collinear.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/3_JAR/simson.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 45.619 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 16.104 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 21.661 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 15.067 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 21.938 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 11.499 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 13.645 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.2 s / 1.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 47.5 s / 26.8 s; tuned 24-strategy portfolio, 24 cores: 7.3 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   18 (   5 main;   13 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, foot, not_collinear, not_equal, collinear
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O D E F G; CIRCUMCENTER O A B C; ON_CIRCLE D O A; TRIANGLE A B C;
%            FOOT E D B C; FOOT F D A B; FOOT G D A C
%          : JGEX goal: SHOW: COLLINEAR G F E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameOrientation(A,C,O,A,C,O),
%            sameOrientation(A,D,O,A,D,O), sameOrientation(B,C,O,B,C,O), sameOrientation(B,D,O,B,D,O)
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 33 -> 24. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 45.828 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 33 axioms used) 24 -> 24.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 24 -> 23.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 18.
fof(c_3_jar_simson,conjecture,
    ! [O,A,B,C,D,E,F,G] :
      ( ( circumcenter(O,A,B,C)
        & congruent(O,D,O,A)
        & foot(E,D,B,C)
        & foot(F,D,A,B)
        & foot(G,D,A,C)
        & not_collinear(A,B,C)
        & not_equal(E,B)
        & not_equal(F,A)
        & not_equal(G,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(B,F)
        & not_equal(E,F)
        & not_equal(F,G)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G) )
     => ( collinear(E,G,F) ) ) ).
