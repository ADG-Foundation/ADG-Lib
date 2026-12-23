%------------------------------------------------------------------------------
% File     : Other_Auxiliary_aux2_aa (original name: Other/Auxiliary/aux2/aa.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/Auxiliary/aux2/aa
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA = CB$; $A$ is the midpoint of $DC$; $E$ is the midpoint of $AC$. Order and
%            orientation: $BCD$ and $BCE$ have the same orientation. Then $\frac{BD}{BE} = \frac{2}{1}$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/Auxiliary/aux2/aa.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 11.918 s, urr 66.454 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 8.967 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 22.376 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 10.551 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.496 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.425 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.586 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 5.8 s.
% Syntax   : Number of points        :    5
%            Number of premises      :    4 (   3 main;    0 non-degeneracy;    1 order/orientation)
%            Predicates used         : congruent, midpoint, sameOrientation, ratio = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E; ISO_TRIANGLE C A B; REFLECTION D C A; MIDPOINT E A C;
%            LINE B E; LINE D B
%          : JGEX goal: SHOW: RATIO B D B E 2 1
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 9 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the ADGlib restricted to the 120
%            most used axioms: 12 -> 11; proved again with the 120 most used ADGlib axioms (9.291 s). Cutting
%            premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 11 -> 10.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 10 -> 4.
fof(other_auxiliary_aux2_aa,conjecture,
    ! [C,A,B,D,E] :
      ( ( congruent(C,A,C,B)
        & midpoint(A,D,C)
        & midpoint(E,A,C)
        & sameOrientation(B,C,D,B,C,E) )
     => ( ratio(length(B,D),length(B,E)) = r_2_1 ) ) ).
