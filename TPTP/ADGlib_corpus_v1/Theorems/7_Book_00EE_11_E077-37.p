%------------------------------------------------------------------------------
% File     : 7_Book_00EE_11_E077-37 (original name: 7_Book/00EE/11/E077-37.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/11/E077-37
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$ is the midpoint of $BA$; $CD = CB$; $FD \perp DC$; $E$ is the foot of the
%            perpendicular from $D$ to $AB$. Non-degeneracy: $A \neq B$, $A \neq D$, $C \neq D$, \ldots (5 in
%            all). Then $\angle[DF,DA] = \angle[DA,DE]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/11/E077-37.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.505 s, urr 1.966 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.153 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.151 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.27 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.395 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.422 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.241 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            23.7 s / 9.9 s; 24 / 48 cores: 2.6 s / 3.0 s; tuned 24-strategy portfolio, 24 cores: 0.7 s.
% Syntax   : Number of points        :    6
%            Number of premises      :    9 (   4 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, congruent, perpendicular, foot, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; LINE A B; MIDPOINT C B A; CIRCLE C B; ON_CIRCLE D C B;
%            FOOT E D A B; LC_TANGENT F D C; LC_TANGENT F D C; ON_LINE G D F; ON_LINE G D F; LINE A D
%          : JGEX goal: SHOW: EQANGLE F D A A D E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-14 premises not used in Vampire's proof (urr, 5.669 s) dropped: 56 -> 10
%          : Premises: 2026-11-16 all 10 premises are used by Vampire's proof with the full ADGlib.
%          : Variables: 2026-11-16 quantified variables that occur nowhere in the formula removed: G (left
%            over from earlier premise cuts).
%          : Rerun: 2026-11-17 premises cut 10 -> 9.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 9 -> 8.
fof(c_7_book_00ee_11_e077_37,conjecture,
    ! [C,B,A,D,F,E] :
      ( ( midpoint(C,B,A)
        & congruent(C,D,C,B)
        & perpendicular(F,D,D,C)
        & foot(E,D,A,B)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(C,D)
        & not_equal(D,E)
        & not_equal(F,D) )
     => ( fullAngle(D,F,D,A) = fullAngle(D,A,D,E) ) ) ).
