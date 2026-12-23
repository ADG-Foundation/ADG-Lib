%------------------------------------------------------------------------------
% File     : 7_Book_00EE_06_E056-33 (original name: 7_Book/00EE/06/E056-33.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/06/E056-33
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC \perp AB$; $AC = AB$; $\angle[AB,AD] = 150^\circ$; $\angle[AB,AE] = 120^\circ$;
%            $E$, $F$, $A$ are collinear; $C$, $F$, $B$ are collinear; $D$, $G$, $A$ are collinear; $C$, $G$,
%            $B$ are collinear. Non-degeneracy: $A$, $B$, $F$ are not collinear, $A$, $C$, $G$ are not
%            collinear, $A$, $F$, $G$ are not collinear, \ldots (9 in all). Then $CF = GB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/06/E056-33.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 46.915 s, urr 147.146 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 7.289 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 13.975 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 24.144 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 6.157 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.105 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.000 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 98.3 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   17 (   8 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, fullAngle = ..., collinear, not_collinear,
%                                      not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; CIRCLE A B; LINE A B; ON_TLINE A C A B; ON_CIRCLE C A B;
%            S_ANGLE B A D 30; ON_CIRCLE D A B; S_ANGLE B A E 60; ON_CIRCLE E A B; LINE C B; ON_LINE F A E;
%            ON_LINE F B C; ON_LINE G A D; ON_LINE G B C
%          : JGEX goal: SHOW: EQDISTANCE C F G B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 61 -> 25; proved
%            again with the full ADGlib (156.767 s). Cutting premises makes the conjecture stronger.
%          : 2026-11-18: premises cut from 25 to 24, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 24 -> 22.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 22 -> 17.
fof(c_7_book_00ee_06_e056_33,conjecture,
    ! [A,C,B,D,E,F,G] :
      ( ( perpendicular(A,C,A,B)
        & congruent(A,C,A,B)
        & fullAngle(A,B,A,D) = deg_150
        & fullAngle(A,B,A,E) = deg_120
        & collinear(E,F,A)
        & collinear(C,F,B)
        & collinear(D,G,A)
        & collinear(C,G,B)
        & not_collinear(A,B,F)
        & not_collinear(A,C,G)
        & not_collinear(A,F,G)
        & not_equal(G,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(C,F) )
     => ( congruent(C,F,G,B) ) ) ).
