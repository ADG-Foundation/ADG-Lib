%------------------------------------------------------------------------------
% File     : Other_Auxiliary_ye_aux_x_1 (original name: Other/Auxiliary/ye_aux/x_1.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/Auxiliary/ye_aux/x_1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AO] = \angle[AO,AC]$; $\angle[BA,BO] = \angle[BO,BC]$; $AE \perp AO$; $I$
%            is the foot of the perpendicular from $C$ to $AO$; $J$ is the foot of the perpendicular from $C$
%            to $AE$; $L$ is the foot of the perpendicular from $C$ to $BO$. Non-degeneracy: $A$, $B$, $C$ are
%            not collinear, $A$, $C$, $J$ are not collinear, $C$, $O$, $L$ are not collinear, \ldots (13 in
%            all). Then $J$, $I$, $L$ are collinear.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/Auxiliary/ye_aux/x_1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 20.905 s, urr 108.29 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 13.944 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 24.224 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 39.173 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.674 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.633 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.619 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.5 s / 5.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 98.2 s / 43.3 s; tuned 24-strategy portfolio, 24 cores: 6.5 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   19 (   6 main;   13 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., perpendicular, foot, not_collinear, not_equal,
%                                      collinear
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O I E J L; TRIANGLE A B C; INCENTER O A B C; LINE A O;
%            FOOT I C A O; ON_TLINE A E A O; FOOT J C A E; LINE B O; FOOT L C B O
%          : JGEX goal: SHOW: COLLINEAR I L J
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 87 -> 26. Cutting
%            premises makes the conjecture stronger.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 26 -> 24.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 16.
fof(other_auxiliary_ye_aux_x_1,conjecture,
    ! [A,B,O,C,E,I,J,L] :
      ( ( fullAngle(A,B,A,O) = fullAngle(A,O,A,C)
        & fullAngle(B,A,B,O) = fullAngle(B,O,B,C)
        & perpendicular(A,E,A,O)
        & foot(I,C,A,O)
        & foot(J,C,A,E)
        & foot(L,C,B,O)
        & not_collinear(A,B,C)
        & not_collinear(A,C,J)
        & not_collinear(C,O,L)
        & not_equal(I,A)
        & not_equal(A,O)
        & not_equal(A,E)
        & not_equal(B,O)
        & not_equal(C,I)
        & not_equal(O,I)
        & not_equal(I,L)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C) )
     => ( collinear(J,I,L) ) ) ).
