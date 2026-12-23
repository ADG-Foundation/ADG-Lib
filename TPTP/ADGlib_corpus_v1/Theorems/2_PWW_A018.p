%------------------------------------------------------------------------------
% File     : 2_PWW_A018 (original name: 2_PWW/A018.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 2_PWW/A018
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AP = AO$; $RP \perp PA$; $OR = OP$; $AQ = AP$; $OQ = OP$. Non-degeneracy: $P$, $R$,
%            $Q$ are not collinear, $A \neq P$, $O \neq P$, \ldots (4 in all). Then $PQ = PR$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/2_PWW/A018.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 3.023 s, urr 10.177 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.736 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.01 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 2.662 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.312 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.363 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.426 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            20.0 s / 19.6 s; 24 / 48 cores: 4.5 s / 1.5 s; tuned 24-strategy portfolio, 24 cores: 1.3 s.
% Syntax   : Number of points        :    5
%            Number of premises      :    9 (   5 main;    4 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, perpendicular, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A O P R Q; CIRCLE A O; ON_CIRCLE P A O; CIRCLE O P; LC_TANGENT R P A;
%            ON_CIRCLE R O P; INTERSECTION_CC Q A P O P; LINE P Q
%          : JGEX goal: SHOW: EQDISTANCE P Q P R
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 all 13 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 13 -> 12.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 12 -> 8.
fof(c_2_pww_a018,conjecture,
    ! [A,P,O,R,Q] :
      ( ( congruent(A,P,A,O)
        & perpendicular(R,P,P,A)
        & congruent(O,R,O,P)
        & congruent(A,Q,A,P)
        & congruent(O,Q,O,P)
        & not_collinear(P,R,Q)
        & not_equal(A,P)
        & not_equal(O,P)
        & not_equal(R,P) )
     => ( congruent(P,Q,P,R) ) ) ).
