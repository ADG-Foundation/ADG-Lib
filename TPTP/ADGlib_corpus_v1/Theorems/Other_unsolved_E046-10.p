%------------------------------------------------------------------------------
% File     : Other_unsolved_E046-10 (original name: Other/unsolved/E046-10.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/unsolved/E046-10
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \perp BC$; $AB = BC$; $AC \perp BD$; $E$ is the midpoint of $BA$; $B$, $F$, $A$
%            are collinear; $EG \perp DE$; $\angle[BC,BG] = \angle[BG,BF]$. Non-degeneracy:
%            $BD \nparallel BG$, $D$, $E$, $G$ are not collinear, $A \neq B$, \ldots (11 in all). Then
%            $DE = EG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/unsolved/E046-10.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 39.976 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 5.886 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 18.119 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 17 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 4.160 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.213 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.099 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.5 s / 2.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 72.5 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   18 (   7 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, midpoint, collinear, fullAngle = ...,
%                                      not_parallel, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; SQUARE A B C D; MIDPOINT E B A; LINE D E; ON_LINE F A B;
%            ON_TLINE E G D E; ANGLE_BISECTOR G C B F
%          : JGEX goal: SHOW: EQDISTANCE D E E G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-24 proved as a whole (Vampire casc, 48 cores, full library, 322.1 s on a 48-core server),
%            after the failed steps of Newclid's proof were proved there; premises: ground cut (points as
%            constants, each premise a hypothesis, only the axioms of the proof) 66 -> 17. Cutting premises makes
%            the conjecture stronger.
%          : 2026-11-24 the cut conjecture proved as a whole on the same server in 39.976 s; moved from
%            Unknown/newclid_proved_vampire_failed.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 17 -> 16.
fof(other_unsolved_e046_10,conjecture,
    ! [A,B,C,D,E,F,G] :
      ( ( perpendicular(A,B,B,C)
        & congruent(A,B,B,C)
        & perpendicular(A,C,B,D)
        & midpoint(E,B,A)
        & collinear(B,F,A)
        & perpendicular(E,G,D,E)
        & fullAngle(B,C,B,G) = fullAngle(B,G,B,F)
        & not_parallel(B,D,B,G)
        & not_collinear(D,E,G)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(E,G)
        & not_equal(D,E) )
     => ( congruent(D,E,E,G) ) ) ).
