%------------------------------------------------------------------------------
% File     : 7_Book_00EE_11_E075-28 (original name: 7_Book/00EE/11/E075-28.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/11/E075-28
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \parallel CD$; $AD \parallel BC$; $AB \perp BC$; $AB = BC$; $E$ is the midpoint
%            of $BA$; $BF \parallel BC$; $\frac{BF}{BC} = \frac{1}{4}$. Non-degeneracy: $A \neq B$,
%            $B \neq C$, $B \neq F$, \ldots (8 in all). Order and orientation: $ACE$ and $BED$ have the same
%            orientation; \ldots (2 in all). Then $\angle[DA,DE] = \angle[DE,DF]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/11/E075-28.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 117.803 s, urr 42.537 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 74.701 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 39.592 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 79.14 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 13.831 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 13.825 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 22.102 s (one run of all 548 Theorems, 2026-12-06).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library a2814fc with cgt_of_pgram moved from ADGlib_GM.ax to ADGlib.ax, 400 s, 48-core server: 31.654 s (reformulated, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 62.1 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   17 (   7 main;    8 non-degeneracy;    2 order/orientation)
%            Predicates used         : parallel, perpendicular, congruent, midpoint, ratio = ..., not_equal,
%                                      sameOrientation, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; SQUARE A B C D; MIDPOINT E B A; LRATIO F B F C 1 3;
%            LINE D E; LINE D F
%          : JGEX goal: SHOW: EQANGLE A D E E D F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation/betweenness premises from the diagram: the facts Newclid's proof
%            checks numerically (sameclock -> sameOrientation, sameside -> sameBetweenness, nperp ->
%            not_perpendicular); each holds in JGEX's drawing.
%          : Reduced: 2026-11-14 premises cut to those used in Vampire's proofs of Newclid's proof steps
%            (chain) plus Newclid's dependencies: 48 -> 26
%          : Rerun: 2026-11-17 premises cut 26 -> 25.
%          : Reformulated: 2026-12-06 congruent(B,C,C,D) and congruent(A,C,B,D) removed: both follow from the remaining premises (parallelogram, right angle at B, AB = BC); checked with Vampire. The Proved lines
%            before the last are for the earlier formulation.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 14.
fof(c_7_book_00ee_11_e075_28,conjecture,
    ! [A,B,C,D,E,F] :
      ( ( parallel(A,B,C,D)
        & parallel(A,D,B,C)
        & perpendicular(A,B,B,C)
        & congruent(A,B,B,C)
        & midpoint(E,B,A)
        & parallel(B,F,B,C)
        & ratio(length(B,F),length(B,C)) = r_1_4
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(C,F)
        & sameOrientation(A,C,E,B,E,D)
        & sameOrientation(B,C,E,B,F,E)
        & not_equal(A,D)
        & not_equal(D,E)
        & not_equal(D,F) )
     => ( fullAngle(D,A,D,E) = fullAngle(D,E,D,F) ) ) ).
