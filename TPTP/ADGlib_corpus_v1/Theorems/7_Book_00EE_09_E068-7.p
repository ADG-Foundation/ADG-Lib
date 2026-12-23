%------------------------------------------------------------------------------
% File     : 7_Book_00EE_09_E068-7 (original name: 7_Book/00EE/09/E068-7.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/09/E068-7
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA \perp CB$; $\angle[CA,CD] = \angle[CD,CB]$; $E$ is the midpoint of $BA$;
%            $FC \perp AB$. Non-degeneracy: $A \neq B$, $A \neq C$, $A \neq E$, \ldots (7 in all). Then
%            $\angle[CE,CD] = \angle[CD,CF]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/09/E068-7.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 3.87 s, urr 2.246 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.402 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 3.005 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 2.866 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.856 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.004 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.952 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            140.6 s / 5.2 s; 24 / 48 cores: 0.8 s / 2.6 s; tuned 24-strategy portfolio, 24 cores: 0.8 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   11 (   4 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, fullAngle = ..., midpoint, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; R_TRIANGLE C A B; ANGLE_BISECTOR D A C B; ON_LINE D A B;
%            MIDPOINT E B A; FOOT F C A B; LINE C E
%          : JGEX goal: SHOW: EQANGLE E C D D C F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 premises cut 11 -> 9.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 9 -> 8.
fof(c_7_book_00ee_09_e068_7,conjecture,
    ! [C,A,B,D,E,F] :
      ( ( perpendicular(C,A,C,B)
        & fullAngle(C,A,C,D) = fullAngle(C,D,C,B)
        & midpoint(E,B,A)
        & perpendicular(F,C,A,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(F,C)
        & not_equal(C,E) )
     => ( fullAngle(C,E,C,D) = fullAngle(C,D,C,F) ) ) ).
