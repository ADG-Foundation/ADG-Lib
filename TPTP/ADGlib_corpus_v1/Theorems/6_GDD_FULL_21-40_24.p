%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_21-40_24 (original name: 6_GDD_FULL/21-40/24.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/21-40/24
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O1$ is the circumcenter of $QRP$; $O1S = O1Q$; $S$, $Y$, $Q$ are collinear; $O$ is
%            the circumcenter of $YPQ$; $OX = OQ$; $S$, $I$, $R$ are collinear; $X$, $I$, $Y$ are collinear.
%            Non-degeneracy: $Q$, $R$, $P$ are not collinear, $Q$, $P$, $Y$ are not collinear, $I \neq R$,
%            \ldots (9 in all). Then $\angle[IR,IX] = \angle[PR,PX]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/21-40/24.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.642 s, urr 221.152 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.554 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 3.014 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.654 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.793 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.798 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.893 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.6 s / 2.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 111.3 s / 69.8 s; tuned 24-strategy portfolio, 24 cores: 5.5 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   16 (   7 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, collinear, not_collinear, not_equal, fullAngle =
%                                      ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT Q R P O1 S Y O X I; CIRCLE O1 Q R P; ON_CIRCLE S O1 Q; LINE Q R;
%            LINE R P; LINE P S; LINE S Q; ON_LINE Y Q S; CIRCLE O Y P Q; ON_CIRCLE X O Q; LINE X Y; LINE R S;
%            ON_LINE I R S; ON_LINE I Y X
%          : JGEX goal: SHOW: EQANGLE R I X R P X
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 21 -> 20.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 15.
fof(c_6_gdd_full_21_40_24,conjecture,
    ! [O1,Q,R,P,S,Y,O,X,I] :
      ( ( circumcenter(O1,Q,R,P)
        & congruent(O1,S,O1,Q)
        & collinear(S,Y,Q)
        & circumcenter(O,Y,P,Q)
        & congruent(O,X,O,Q)
        & collinear(S,I,R)
        & collinear(X,I,Y)
        & not_collinear(Q,R,P)
        & not_collinear(Q,P,Y)
        & not_equal(I,R)
        & not_equal(Q,S)
        & not_equal(R,S)
        & not_equal(P,X)
        & not_equal(Y,X)
        & not_equal(X,I)
        & not_equal(P,R) )
     => ( fullAngle(I,R,I,X) = fullAngle(P,R,P,X) ) ) ).
