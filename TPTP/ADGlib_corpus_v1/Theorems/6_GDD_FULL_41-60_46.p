%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_41-60_46 (original name: 6_GDD_FULL/41-60/46.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/41-60/46
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $OD = OA$; $OE = OA$; $P$ is the foot of the
%            perpendicular from $E$ to $AB$; $Q$ is the foot of the perpendicular from $E$ to $BC$; $R$ is the
%            foot of the perpendicular from $E$ to $CD$; $S$ is the foot of the perpendicular from $E$ to
%            $AD$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $E$, $Q$, $R$ are not collinear, $E$, $P$,
%            $S$ are not collinear, \ldots (15 in all). Then $\angle[PE,PS] = \angle[QE,QR]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/41-60/46.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 22.144 s, urr 239.247 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 6.165 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 14.924 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 14.87 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.523 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.585 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.582 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.0 s / 1.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 28.7 s / 100.9 s; tuned 24-strategy portfolio, 24 cores: 11.6 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   22 (   7 main;   15 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, foot, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O D E Q P S R; CIRCLE O A B C; ON_CIRCLE D O A; LINE B C;
%            LINE C D; LINE D A; LINE A B; ON_CIRCLE E O A; FOOT Q E B C; FOOT P E A B; FOOT S E A D;
%            FOOT R E C D
%          : JGEX goal: SHOW: EQANGLE E P S E Q R
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameOrientation(A,D,O,A,D,O),
%            sameOrientation(A,E,O,A,E,O), sameOrientation(C,D,O,C,D,O), sameOrientation(C,E,O,C,E,O)
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 37 -> 31. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 93.082 s on a 48-core server;
%            299.5 s on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 31 axioms used) 31 -> 26.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 26 -> 18.
fof(c_6_gdd_full_41_60_46_needed_axioms,conjecture,
    ! [O,A,B,C,D,E,P,Q,R,S] :
      ( ( circumcenter(O,A,B,C)
        & congruent(O,D,O,A)
        & congruent(O,E,O,A)
        & foot(P,E,A,B)
        & foot(Q,E,B,C)
        & foot(R,E,C,D)
        & foot(S,E,A,D)
        & not_collinear(A,B,C)
        & not_collinear(E,Q,R)
        & not_collinear(E,P,S)
        & not_equal(P,A)
        & not_equal(S,A)
        & not_equal(R,C)
        & not_equal(A,D)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(C,Q)
        & not_equal(C,D)
        & not_equal(P,E)
        & not_equal(P,S)
        & not_equal(Q,E)
        & not_equal(Q,R) )
     => ( fullAngle(P,E,P,S) = fullAngle(Q,E,Q,R) ) ) ).
