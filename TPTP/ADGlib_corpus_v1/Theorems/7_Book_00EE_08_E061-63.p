%------------------------------------------------------------------------------
% File     : 7_Book_00EE_08_E061-63 (original name: 7_Book/00EE/08/E061-63.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/08/E061-63
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$ is the midpoint of $BA$; $\angle[AB,AD] = 150^\circ$; $CD = AC$; $ED \perp DC$;
%            $B$, $E$, $A$ are collinear. Non-degeneracy: $A$, $D$, $E$ are not collinear, $A \neq B$,
%            $C \neq D$, \ldots (5 in all). Then $DA = DE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/08/E061-63.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.669 s, urr 5.739 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.769 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.927 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.872 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.443 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.483 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.494 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 113.1 s / 45.7 s; tuned 24-strategy portfolio, 24 cores: 1.3 s.
% Syntax   : Number of points        :    5
%            Number of premises      :   10 (   5 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, fullAngle = ..., congruent, perpendicular, collinear,
%                                      not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E; LINE A B; MIDPOINT C B A; S_ANGLE B A D 30;
%            ON_RCIRCLE D C A C; LC_TANGENT E D C; ON_LINE E A B
%          : JGEX goal: SHOW: EQDISTANCE D A D E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 premises cut 13 -> 11.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 11 -> 8.
fof(c_7_book_00ee_08_e061_63,conjecture,
    ! [C,B,A,D,E] :
      ( ( midpoint(C,B,A)
        & fullAngle(A,B,A,D) = deg_150
        & congruent(C,D,A,C)
        & perpendicular(E,D,D,C)
        & collinear(B,E,A)
        & not_collinear(A,D,E)
        & not_equal(A,B)
        & not_equal(C,D)
        & not_equal(A,D)
        & not_equal(E,D) )
     => ( congruent(D,A,D,E) ) ) ).
