%------------------------------------------------------------------------------
% File     : 7_Book_00EE_03_E037-24 (original name: 7_Book/00EE/03/E037-24.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/03/E037-24
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the circumcenter of $BAC$; $EA \perp AD$; $C$, $E$, $B$ are collinear;
%            $\angle[EB,EF] = \angle[EF,EA]$; $\angle[AB,AH] = \angle[AH,AC]$. Non-degeneracy: $A$, $B$, $C$
%            are not collinear, $E \neq B$, $A \neq D$, \ldots (9 in all). Then $FE \perp AH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/03/E037-24.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: not proved (in Unknown/newclid_proved_vampire_failed).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 9.908 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 7.96 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 8.12 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.942 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.894 s (2026-12-05, after removing an unused quantified point).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.952 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.0 s / 2.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 11.1 s / 7.2 s; tuned 24-strategy portfolio, 24 cores: 2.0 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   5 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, perpendicular, collinear, fullAngle = ...,
%                                      not_collinear, not_equal, not_parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; TRIANGLE A B C; CIRCLE D B A C; LC_TANGENT E A D;
%            ON_LINE E B C; ANGLE_BISECTOR F B E A; ON_LINE F A B; ON_LINE G A C; ON_LINE G E F;
%            ANGLE_BISECTOR H B A C; ON_LINE H B C
%          : JGEX goal: SHOW: PERPENDICULAR F E A H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Diagram: 2026-11-16 added as a premise: not_parallel(A,H,E,F). WITHOUT IT THE CONJECTURE IS NOT
%            VALID: the full-angle premises fix AH (bisector at A) and EF (bisector at E) only up to 90
%            degrees (internal or external bisector); with one internal and one external bisector, EF is
%            parallel to AH. It holds in Newclid's diagram (its AR halving step concludes the goal's
%            perpendicular/parallel); not derived by Vampire from the premises (urr, casc, sine 30 s).
%          : Moved: 2026-12-02 from Unknown/newclid_proved_vampire_failed to Theorems (proved by casc with the full point-only library).
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 90 -> 18.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 18 -> 14.
%          : 2026-12-05: point G, no longer occurring after the premise cut, removed from the quantifier.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 14 -> 12.
fof(c_7_book_00ee_03_e037_24,conjecture,
    ! [D,B,A,C,E,F,H] :
      ( ( circumcenter(D,B,A,C)
        & perpendicular(E,A,A,D)
        & collinear(C,E,B)
        & fullAngle(E,B,E,F) = fullAngle(E,F,E,A)
        & fullAngle(A,B,A,H) = fullAngle(A,H,A,C)
        & not_collinear(A,B,C)
        & not_equal(E,B)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,H)
        & not_equal(E,F)
        & not_parallel(A,H,E,F)
        & not_equal(A,B)
        & not_equal(A,C) )
     => ( perpendicular(F,E,A,H) ) ) ).
