%------------------------------------------------------------------------------
% File     : 7_Book_00EE_09_E071-5 (original name: 7_Book/00EE/09/E071-5.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/09/E071-5
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the circumcenter of $ABC$; $EC \perp CD$; $B$, $E$, $A$ are collinear; $B$,
%            $F$, $A$ are collinear; $EF = EC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $C \neq D$,
%            $C \neq E$, \ldots (6 in all). Then $\angle[CB,CF] = \angle[CF,CA]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/09/E071-5.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.661 s, urr 8.24 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.852 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.091 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 2.242 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.638 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.535 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.647 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            24.2 s / 24.1 s; 24 / 48 cores: 1.8 s / 2.6 s; tuned 24-strategy portfolio, 24 cores: 1.0 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   11 (   5 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, perpendicular, collinear, congruent, not_collinear, not_equal,
%                                      fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; TRIANGLE A B C; CIRCLE D A B C; LC_TANGENT E C D;
%            ON_LINE E A B; ON_LINE F A B; EQDISTANCE E F E C; LINE F C
%          : JGEX goal: SHOW: EQANGLE B C F F C A
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 14 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 14 -> 13.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 13 -> 9.
fof(c_7_book_00ee_09_e071_5,conjecture,
    ! [D,A,B,C,E,F] :
      ( ( circumcenter(D,A,B,C)
        & perpendicular(E,C,C,D)
        & collinear(B,E,A)
        & collinear(B,F,A)
        & congruent(E,F,E,C)
        & not_collinear(A,B,C)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,B)
        & not_equal(C,A) )
     => ( fullAngle(C,B,C,F) = fullAngle(C,F,C,A) ) ) ).
