%------------------------------------------------------------------------------
% File     : ex-gao_ex160_100 (original name: ex-gao/ex160/100.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/100
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $H$ is the midpoint of $BC$; $M$ is the midpoint of $AC$; $OM \perp MC$;
%            $OH \perp HC$; $EA \perp AO$; $EC \perp CO$; $B$, $D$, $A$ are collinear; $H$, $D$, $O$ are
%            collinear. Non-degeneracy: $A$, $E$, $D$ are not collinear, $H$, $M$, $O$ are not collinear,
%            $D \neq O$, \ldots (14 in all). Then $D$, $A$, $O$, $E$ are concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/100.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 3.337 s, urr 44.3 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.184 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.394 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 6.274 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.698 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.597 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.736 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 18.4 s / 7.7 s; tuned 24-strategy portfolio, 24 cores: 22.8 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   22 (   8 main;   14 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, perpendicular, collinear, not_collinear, not_equal, concyclic
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C H M O E D; MIDPOINT H B C; MIDPOINT M A C;
%            INTERSECTION_TT O M M C H H C; INTERSECTION_TT E A A O C C O; INTERSECTION_LL D A B O H
%          : JGEX goal: SHOW: CYCLIC A O E D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 123 -> 31.
%            Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 31 -> 27.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 27 -> 22.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 22 -> 19.
fof(ex_gao_ex160_100_needed_axioms,conjecture,
    ! [H,B,C,M,A,O,E,D] :
      ( ( midpoint(H,B,C)
        & midpoint(M,A,C)
        & perpendicular(O,M,M,C)
        & perpendicular(O,H,H,C)
        & perpendicular(E,A,A,O)
        & perpendicular(E,C,C,O)
        & collinear(B,D,A)
        & collinear(H,D,O)
        & not_collinear(A,E,D)
        & not_collinear(H,M,O)
        & not_equal(D,O)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(C,H)
        & not_equal(C,M)
        & not_equal(C,O)
        & not_equal(C,E)
        & not_equal(H,O)
        & not_equal(O,M)
        & not_equal(E,A)
        & not_equal(A,O) )
     => ( concyclic(D,A,O,E) ) ) ).
