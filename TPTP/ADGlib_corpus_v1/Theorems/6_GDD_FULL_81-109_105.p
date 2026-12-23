%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_81-109_105 (original name: 6_GDD_FULL/81-109/105.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/81-109/105
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AP = AQ$; $PN \perp PA$; $QN \perp QA$; $N$, $D$, $A$ are collinear; $ND = NP$; $O$
%            is the midpoint of $DA$; $A$, $B$, $P$ are collinear; $OB = OD$; $A$, $C$, $Q$ are collinear;
%            $OC = OD$; $Q$, $E$, $P$ are collinear; $N$, $E$, $A$ are collinear. Non-degeneracy: $P$, $Q$,
%            $N$ are not collinear, $P$, $B$, $C$ are not collinear, $A$, $D$, $B$ are not collinear, \ldots
%            (14 in all). Then $\angle[BA,BE] = \angle[BE,BC]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/81-109/105.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 99.655 s, urr 710.071 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 26.258 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 27.665 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 55.996 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 5.787 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.884 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.825 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.3 s / 3.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 27.0 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   26 (  12 main;   14 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, perpendicular, collinear, midpoint, not_collinear, not_equal,
%                                      fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT P Q A N D O B C E; ISO_TRIANGLE A P Q; ON_TLINE P N P A;
%            ON_TLINE Q N Q A; CIRCLE N P; LINE A N; ON_LINE D A N; ON_CIRCLE D N P; MIDPOINT O D A;
%            CIRCLE O D; ON_LINE B P A; ON_CIRCLE B O D; ON_LINE C Q A; ON_CIRCLE C O D; LINE B C;
%            ON_LINE E P Q; ON_LINE E A N; LINE B E
%          : JGEX goal: SHOW: EQANGLE A B E E B C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-24 proved as a whole (Vampire casc, 48 cores, full library, 433.541 s on a 48-core server),
%            after the failed steps of Newclid's proof were proved there; premises: ground cut (points as
%            constants, each premise a hypothesis, only the axioms of the proof) 124 -> 42. Cutting premises makes
%            the conjecture stronger.
%          : 2026-11-24 the cut conjecture proved as a whole on the same server in 99.655 s; moved from
%            Unknown/newclid_proved_vampire_failed.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 42 -> 40.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 40 -> 39.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 39 -> 23.
fof(c_6_gdd_full_81_109_105,conjecture,
    ! [A,P,Q,N,D,O,B,C,E] :
      ( ( congruent(A,P,A,Q)
        & perpendicular(P,N,P,A)
        & perpendicular(Q,N,Q,A)
        & collinear(N,D,A)
        & congruent(N,D,N,P)
        & midpoint(O,D,A)
        & collinear(A,B,P)
        & congruent(O,B,O,D)
        & collinear(A,C,Q)
        & congruent(O,C,O,D)
        & collinear(Q,E,P)
        & collinear(N,E,A)
        & not_collinear(P,Q,N)
        & not_collinear(P,B,C)
        & not_collinear(A,D,B)
        & not_collinear(A,B,C)
        & not_collinear(D,B,E)
        & not_equal(E,P)
        & not_equal(P,A)
        & not_equal(P,N)
        & not_equal(Q,A)
        & not_equal(Q,N)
        & not_equal(A,O)
        & not_equal(B,A)
        & not_equal(B,E)
        & not_equal(B,C) )
     => ( fullAngle(B,A,B,E) = fullAngle(B,E,B,C) ) ) ).
