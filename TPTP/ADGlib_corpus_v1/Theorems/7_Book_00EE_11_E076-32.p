%------------------------------------------------------------------------------
% File     : 7_Book_00EE_11_E076-32 (original name: 7_Book/00EE/11/E076-32.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/11/E076-32
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA \perp CB$; $D$ is the midpoint of $BC$; $E$ is the foot of the perpendicular from
%            $C$ to $AD$. Non-degeneracy: $A \neq C$, $A \neq D$, $B \neq C$, \ldots (6 in all). Order and
%            orientation: $ABD$ and $BDE$ have the same orientation; \ldots (2 in all). Then
%            $\angle[AB,BC] = \angle[DE,EB]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/11/E076-32.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 66.304 s, urr 165.005 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 2.642 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 3.874 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 2.39 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.027 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.872 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.863 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 190.9 s / 62.0 s; tuned 24-strategy portfolio, 24 cores: 5.2 s.
% Syntax   : Number of points        :    5
%            Number of premises      :   11 (   3 main;    6 non-degeneracy;    2 order/orientation)
%            Predicates used         : perpendicular, midpoint, sameOrientation, foot, not_equal, fullAngle
%                                      = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E; R_TRIANGLE C A B; MIDPOINT D B C; FOOT E C A D
%          : JGEX goal: SHOW: EQANGLE A B B C D E E B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-24 ground cut (Vampire with only the axioms of its proof): all 15 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 15 -> 8.
fof(c_7_book_00ee_11_e076_32,conjecture,
    ! [C,A,B,D,E] :
      ( ( perpendicular(C,A,C,B)
        & midpoint(D,B,C)
        & sameOrientation(A,B,D,B,D,E)
        & sameOrientation(A,C,D,C,D,E)
        & foot(E,C,A,D)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(A,B)
        & not_equal(D,E)
        & not_equal(E,B) )
     => ( fullAngle(A,B,B,C) = fullAngle(D,E,E,B) ) ) ).
