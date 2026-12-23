%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_81-109_94 (original name: 6_GDD_FULL/81-109/94.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/81-109/94
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $OD = OA$; $OP = OA$; $G$, $I$, $F$ are collinear;
%            $E$, $I$, $H$ are collinear; $E$ is the foot of the perpendicular from $P$ to $CD$; $F$ is the
%            foot of the perpendicular from $P$ to $AD$; $G$ is the foot of the perpendicular from $P$ to
%            $AB$; $H$ is the foot of the perpendicular from $P$ to $BC$. Non-degeneracy: $A$, $B$, $C$ are
%            not collinear, $C$, $P$, $E$ are not collinear, $P$, $G$, $I$ are not collinear, \ldots (15 in
%            all). Then $H$, $P$, $G$, $I$ are concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/81-109/94.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 41.498 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 12.799 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 18.556 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 15.96 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 6.386 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.499 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.392 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.9 s / 1.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 22.1 s.
% Syntax   : Number of points        :   11
%            Number of premises      :   24 (   9 main;   15 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, collinear, foot, not_collinear, not_equal,
%                                      concyclic
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O D P F G H E I; CIRCLE O A B C; ON_CIRCLE D O A; LINE D A;
%            LINE A B; LINE B C; LINE C D; ON_CIRCLE P O A; FOOT F P A D; FOOT G P A B; FOOT H P B C;
%            FOOT E P C D; LINE F G; LINE H E; ON_LINE I F G; ON_LINE I H E
%          : JGEX goal: SHOW: CYCLIC P G I H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 226 -> 39.
%            Cutting premises makes the conjecture stronger.
%          : 2026-11-18: premises cut from 39 to 38, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 38 -> 34.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 34 -> 24.
fof(c_6_gdd_full_81_109_94_needed_axioms,conjecture,
    ! [O,A,B,C,D,P,G,I,F,E,H] :
      ( ( circumcenter(O,A,B,C)
        & congruent(O,D,O,A)
        & congruent(O,P,O,A)
        & collinear(G,I,F)
        & collinear(E,I,H)
        & foot(E,P,C,D)
        & foot(F,P,A,D)
        & foot(G,P,A,B)
        & foot(H,P,B,C)
        & not_collinear(A,B,C)
        & not_collinear(C,P,E)
        & not_collinear(P,G,I)
        & not_collinear(G,H,I)
        & not_equal(F,A)
        & not_equal(G,A)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(C,H)
        & not_equal(P,F)
        & not_equal(P,H)
        & not_equal(F,G)
        & not_equal(H,E) )
     => ( concyclic(H,P,G,I) ) ) ).
