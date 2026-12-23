%------------------------------------------------------------------------------
% File     : ex-gao_ex160_e201f (original name: ex-gao/ex160/e201f.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/e201f
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \perp BD$; $AB = BD$; $F$, $G$, $A$ are collinear; $BC = AG$; $F$ is the foot of
%            the perpendicular from $A$ to $BC$. Non-degeneracy: $A \neq B$, $A \neq F$, $B \neq C$, \ldots (6
%            in all). Order and orientation: $ABG$ and $BDC$ have the same orientation. Then $GB \perp CD$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/e201f.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 3.535 s, urr 54.599 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 4.859 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 3.887 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 4.034 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.024 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.480 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.511 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 7.7 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   12 (   5 main;    6 non-degeneracy;    1 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, foot, not_equal,
%                                      sameOrientation
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRIANGLE A B C; SQUARE A B D E; FOOT F A B C;
%            ON_LINE G A F; EQDISTANCE B C A G; LINE G B; LINE D C
%          : JGEX goal: SHOW: PERPENDICULAR G B C D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation premises from the diagram: sameOrientation facts that Newclid's
%            proof checks numerically (sameclock), and those JGEX's GDD prover reads off its drawing in
%            triangle congruence/similarity steps; each holds in JGEX's drawing.
%          : Reduced: 2026-11-13 premises cut to those used in Vampire's proofs of Newclid's proof steps
%            (chain) plus Newclid's dependencies: 66 -> 15 (sameOrientation premises kept: 1)
%          : 2026-11-18: premises cut from 15 to 14, those a Vampire proof uses; the cut conjecture proved
%            again.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 14 -> 10.
fof(ex_gao_ex160_e201f,conjecture,
    ! [A,B,D,F,G,C] :
      ( ( perpendicular(A,B,B,D)
        & congruent(A,B,B,D)
        & collinear(F,G,A)
        & congruent(B,C,A,G)
        & foot(F,A,B,C)
        & not_equal(A,B)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(B,D)
        & sameOrientation(A,B,G,B,D,C)
        & not_equal(G,B)
        & not_equal(C,D) )
     => ( perpendicular(G,B,C,D) ) ) ).
