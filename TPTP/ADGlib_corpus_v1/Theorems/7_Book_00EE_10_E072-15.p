%------------------------------------------------------------------------------
% File     : 7_Book_00EE_10_E072-15 (original name: 7_Book/00EE/10/E072-15.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/10/E072-15
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DC \perp CA$; $DB \perp BA$; $AE = AC$; $EA \perp ED$. Non-degeneracy: $A$, $B$, $C$
%            are not collinear, $A \neq C$, $A \neq E$, \ldots (10 in all). Then
%            $\angle[BE,BA] = \angle[BA,BC]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/10/E072-15.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 11.734 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.027 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.877 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.604 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.258 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.210 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.250 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            18.6 s / 18.3 s; 24 / 48 cores: 1.4 s / 1.0 s; tuned 24-strategy portfolio, 24 cores: 0.8 s.
% Syntax   : Number of points        :    5
%            Number of premises      :   14 (   4 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E; CIRCLE A B; CIRCLE A C; LC_TANGENT D C A; LC_TANGENT D B A;
%            ON_CIRCLE E A C; R_TRIANGLE E A D; LINE E B; LINE C B; LINE A B
%          : JGEX goal: SHOW: EQANGLE E B A A B C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-14 premises not used in Vampire's proof (urr, 33.506 s) dropped: 24 -> 17
%          : Premises: 2026-11-16 all 17 premises are used by Vampire's proof with the full ADGlib.
%          : Rerun: 2026-11-17 all 17 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 17 -> 16.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 16 -> 15.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 15 -> 12.
fof(c_7_book_00ee_10_e072_15,conjecture,
    ! [D,C,A,B,E] :
      ( ( perpendicular(D,C,C,A)
        & perpendicular(D,B,B,A)
        & congruent(A,E,A,C)
        & perpendicular(E,A,E,D)
        & not_collinear(A,B,C)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(D,E)
        & not_equal(B,A)
        & not_equal(B,C) )
     => ( fullAngle(B,E,B,A) = fullAngle(B,A,B,C) ) ) ).
