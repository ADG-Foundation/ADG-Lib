%------------------------------------------------------------------------------
% File     : ex-gao_ex160_003i (original name: ex-gao/ex160/003i.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/003i
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CD = CB$; $DC \perp DA$; $CH = CB$. Non-degeneracy: $B$, $D$, $H$ are not collinear,
%            $C \neq D$, $D \neq A$, \ldots (6 in all). Then $\angle[DA,DB] = \angle[HD,HB]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/003i.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.26 s, urr 1.36 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.566 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.311 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.39 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.340 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.341 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.238 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            18.9 s / 21.8 s; 24 / 48 cores: 1.5 s / 1.0 s; tuned 24-strategy portfolio, 24 cores: 0.7 s.
% Syntax   : Number of points        :    5
%            Number of premises      :    9 (   3 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, perpendicular, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; LINE A B; ON_TLINE B C A B; CIRCLE C B;
%            ON_CIRCLE D C B; R_TRIANGLE D C A; ON_CIRCLE E C B; LINE A E; ON_LINE F A E; ON_CIRCLE F C B;
%            MIDPOINT G F E; LINE B G; ON_CIRCLE H C B; ON_LINE H B G; LINE D H
%          : JGEX goal: SHOW: EQANGLE A D B D H B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-14 premises not used in Vampire's proof (urr, 0.326 s) dropped: 88 -> 8
%          : Premises: 2026-11-16 all 8 premises are used by Vampire's proof with the full ADGlib.
%          : Variables: 2026-11-16 quantified variables that occur nowhere in the formula removed: E, F, G
%            (left over from earlier premise cuts).
%          : Rerun: 2026-11-17 premises cut 8 -> 7.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 7 -> 5.
fof(ex_gao_ex160_003i,conjecture,
    ! [B,C,A,D,H] :
      ( ( congruent(C,D,C,B)
        & perpendicular(D,C,D,A)
        & congruent(C,H,C,B)
        & not_collinear(B,D,H)
        & not_equal(C,D)
        & not_equal(D,A)
        & not_equal(D,B)
        & not_equal(H,D)
        & not_equal(H,B) )
     => ( fullAngle(D,A,D,B) = fullAngle(H,D,H,B) ) ) ).
