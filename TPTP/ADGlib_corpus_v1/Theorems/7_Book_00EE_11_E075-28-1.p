%------------------------------------------------------------------------------
% File     : 7_Book_00EE_11_E075-28-1 (original name: 7_Book/00EE/11/E075-28-1.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/11/E075-28-1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AD \parallel BC$; $AB \perp BC$; $AB = BC$; $AB \parallel CD$; $E$ is the midpoint
%            of $BA$; $F$ is the midpoint of $BC$; $G$ is the midpoint of $BF$. Non-degeneracy: $A \neq B$,
%            $A \neq D$, $B \neq C$, \ldots (6 in all). Order and orientation: $ADE$ and $DGE$ have the same
%            orientation; \ldots (2 in all). Then $\angle[DA,DE] = \angle[DE,DG]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/11/E075-28-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 10.044 s, urr 2.703 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 22.767 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 11.548 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 42.072 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 22.061 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 9.517 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 9.976 s (one run of all 548 Theorems, 2026-12-06).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library a2814fc with cgt_of_pgram moved from ADGlib_GM.ax to ADGlib.ax, 400 s, 48-core server: 31.101 s (reformulated, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.4 s / 2.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    7
%            Number of premises      :   15 (   7 main;    6 non-degeneracy;    2 order/orientation)
%            Predicates used         : parallel, perpendicular, congruent, midpoint, sameOrientation,
%                                      not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; SQUARE A B C D; MIDPOINT E B A; MIDPOINT F B C;
%            MIDPOINT G B F; LINE D E; LINE D G
%          : JGEX goal: SHOW: EQANGLE A D E E D G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 64 -> 23; proved
%            again with the full ADGlib (1.625 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 23 -> 21.
%          : Reformulated: 2026-12-06 square ABCD stated as a parallelogram with a right angle and two equal adjacent sides: congruent(B,C,C,D), congruent(C,D,D,A) replaced by parallel(A,B,C,D), not_collinear(A,B,C); the removed premises follow from the new ones (cgt_of_pgram); conversely, the original premises imply the new ones
%            (with ncoll_of_perp): equivalent, both directions checked with Vampire. The Proved lines
%            before the last are for the earlier formulation.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 21 -> 12.
fof(c_7_book_00ee_11_e075_28_1,conjecture,
    ! [A,B,C,D,E,F,G] :
      ( ( parallel(A,D,B,C)
        & perpendicular(A,B,B,C)
        & congruent(A,B,B,C)
        & parallel(A,B,C,D)
        & midpoint(E,B,A)
        & midpoint(F,B,C)
        & midpoint(G,B,F)
        & sameOrientation(A,D,E,D,G,E)
        & sameOrientation(A,D,E,B,E,G)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(D,E)
        & not_equal(D,G) )
     => ( fullAngle(D,A,D,E) = fullAngle(D,E,D,G) ) ) ).
