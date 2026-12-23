%------------------------------------------------------------------------------
% File     : 7_Book_00EE_03_E038-27 (original name: 7_Book/00EE/03/E038-27.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/03/E038-27
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the circumcenter of $ABC$; $F$ is the midpoint of $EA$; $B$, $G$, $A$ are
%            collinear; $FG = FA$; $C$, $H$, $A$ are collinear; $FH = FA$; $E$ is the foot of the
%            perpendicular from $A$ to $BC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $G$, $H$
%            are not collinear, $A \neq E$, \ldots (7 in all). Then $AD \perp GH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/03/E038-27.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.82 s, urr 10.258 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.663 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.794 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.207 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.973 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.308 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.902 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.8 s / 1.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            158.9 s / 167.2 s; 24 / 48 cores: 9.6 s / 3.1 s; tuned 24-strategy portfolio, 24 cores: 5.4 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   14 (   7 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, midpoint, collinear, congruent, foot, not_collinear,
%                                      not_equal, perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; TRIANGLE A B C; CIRCLE D A B C; FOOT E A B C;
%            MIDPOINT F E A; CIRCLE F A; ON_LINE G A B; ON_CIRCLE G F A; ON_LINE H A C; ON_CIRCLE H F A;
%            LINE G H; LINE A D
%          : JGEX goal: SHOW: PERPENDICULAR A D G H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the ADGlib restricted to the 90
%            most used axioms: 173 -> 23; proved again with the full ADGlib (7.321 s). Cutting premises makes
%            the conjecture stronger.
%          : Rerun: 2026-11-17 all 23 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 23 -> 20.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 12.
fof(c_7_book_00ee_03_e038_27,conjecture,
    ! [D,A,B,C,F,E,G,H] :
      ( ( circumcenter(D,A,B,C)
        & midpoint(F,E,A)
        & collinear(B,G,A)
        & congruent(F,G,F,A)
        & collinear(C,H,A)
        & congruent(F,H,F,A)
        & foot(E,A,B,C)
        & not_collinear(A,B,C)
        & not_collinear(A,G,H)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(A,D)
        & not_equal(G,H) )
     => ( perpendicular(A,D,G,H) ) ) ).
