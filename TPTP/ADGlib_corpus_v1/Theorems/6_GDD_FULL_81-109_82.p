%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_81-109_82 (original name: 6_GDD_FULL/81-109/82.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/81-109/82
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AO] = \angle[AO,AC]$; $\angle[BA,BO] = \angle[BO,BC]$; $AE \perp AO$; $I$
%            is the foot of the perpendicular from $C$ to $AO$; $J$ is the foot of the perpendicular from $C$
%            to $AE$; $L$ is the foot of the perpendicular from $C$ to $BO$. Non-degeneracy: $A$, $B$, $C$ are
%            not collinear, $A$, $I$, $J$ are not collinear, $C \neq I$, \ldots (14 in all). Then $J$, $I$,
%            $L$ are collinear.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/81-109/82.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 28.486 s, urr 112.819 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 13.847 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 6.686 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 22.584 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 25.689 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 13.324 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 13.374 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.6 s / 2.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 114.2 s; tuned 24-strategy portfolio, 24 cores: 10.0 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   20 (   6 main;   14 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., perpendicular, foot, not_collinear, not_equal,
%                                      collinear
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O I E J L; TRIANGLE A B C; INCENTER O A B C; LINE A O;
%            FOOT I C A O; ON_TLINE A E A O; FOOT J C A E; LINE B O; FOOT L C B O
%          : JGEX goal: SHOW: COLLINEAR I L J
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 28 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 28 -> 26.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 26 -> 24.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 17.
fof(c_6_gdd_full_81_109_82,conjecture,
    ! [A,B,O,C,E,I,J,L] :
      ( ( fullAngle(A,B,A,O) = fullAngle(A,O,A,C)
        & fullAngle(B,A,B,O) = fullAngle(B,O,B,C)
        & perpendicular(A,E,A,O)
        & foot(I,C,A,O)
        & foot(J,C,A,E)
        & foot(L,C,B,O)
        & not_collinear(A,B,C)
        & not_collinear(A,I,J)
        & not_equal(C,I)
        & not_equal(C,J)
        & not_equal(C,L)
        & not_equal(I,L)
        & not_equal(A,O)
        & not_equal(I,O)
        & not_equal(A,E)
        & not_equal(B,O)
        & not_equal(L,O)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C) )
     => ( collinear(J,I,L) ) ) ).
