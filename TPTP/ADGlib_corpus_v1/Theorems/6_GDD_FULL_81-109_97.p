%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_81-109_97 (original name: 6_GDD_FULL/81-109/97.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/81-109/97
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $A1$, $P$, $A$ are collinear;
%            $\angle[AQ,AB] = \angle[AC,AA1]$; $OQ = OA$; $D$ is the foot of the perpendicular from $Q$ to
%            $BC$; $G$ is the foot of the perpendicular from $Q$ to $AB$. Non-degeneracy: $A$, $B$, $C$ are
%            not collinear, $B$, $D$, $G$ are not collinear, $P \neq A$, \ldots (11 in all). Then
%            $DG \perp PA$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/81-109/97.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 15.03 s, urr 81.36 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 12.291 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 12.23 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 12.46 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.172 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.959 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.909 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.2 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 48.1 s / 36.0 s; tuned 24-strategy portfolio, 24 cores: 8.7 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   17 (   6 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, fullAngle = ..., congruent, foot, not_collinear,
%                                      not_equal, perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O A1 P Q S D G; TRIANGLE A B C; CIRCLE O A B C; MIDPOINT A1 C B;
%            LINE A1 A; ON_CIRCLE P O A; ON_LINE P A A1; ON_ALINE Q A B C A A1; ON_CIRCLE Q O A;
%            ON_LINE S B C; ON_LINE S A Q; FOOT D Q B C; FOOT G Q A B; LINE D G
%          : JGEX goal: SHOW: PERPENDICULAR D G P A
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-24 proved as a whole (Vampire casc, 48 cores, full library, 389.915 s on a 48-core server),
%            after the failed steps of Newclid's proof were proved there; premises: ground cut (points as
%            constants, each premise a hypothesis, only the axioms of the proof) 166 -> 22. Cutting premises makes
%            the conjecture stronger.
%          : 2026-11-24 the cut conjecture proved as a whole on the same server in 15.03 s; moved from
%            Unknown/newclid_proved_vampire_failed.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 22 -> 15.
fof(c_6_gdd_full_81_109_97,conjecture,
    ! [O,A,B,C,A1,P,Q,D,G] :
      ( ( circumcenter(O,A,B,C)
        & collinear(A1,P,A)
        & fullAngle(A,Q,A,B) = fullAngle(A,C,A,A1)
        & congruent(O,Q,O,A)
        & foot(D,Q,B,C)
        & foot(G,Q,A,B)
        & not_collinear(A,B,C)
        & not_collinear(B,D,G)
        & not_equal(P,A)
        & not_equal(A,B)
        & not_equal(A,A1)
        & not_equal(A,Q)
        & not_equal(B,C)
        & not_equal(Q,D)
        & not_equal(Q,G)
        & not_equal(A,C)
        & not_equal(D,G) )
     => ( perpendicular(D,G,P,A) ) ) ).
