%------------------------------------------------------------------------------
% File     : 7_Book_00EE_03_E043-3 (original name: 7_Book/00EE/03/E043-3.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/03/E043-3
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DB \perp BA$; $AC = AB$; $DC \perp CA$; $C$, $E$, $B$ are collinear; $EF \perp AE$;
%            $D$, $H$, $C$ are collinear; $F$, $H$, $E$ are collinear; $F$, $I$, $E$ are collinear; $D$, $I$,
%            $B$ are collinear. Non-degeneracy: $A$, $B$, $E$ are not collinear, $A$, $B$, $I$ are not
%            collinear, $C$, $E$, $H$ are not collinear, \ldots (10 in all). Then $CH = BI$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/03/E043-3.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 68.011 s, urr 293.509 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 19.792 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 22.237 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 21.483 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 13.058 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 12.959 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 12.889 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 86.7 s / 46.4 s; tuned 24-strategy portfolio, 24 cores: 7.7 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   19 (   9 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; CIRCLE A B; LC_TANGENT D B A; ON_CIRCLE C A B;
%            LC_TANGENT D C A; ON_LINE E B C; ON_TLINE E F A E; ON_CIRCLE F A B; INTERSECTION_LC G F E A F;
%            ON_LINE H C D; ON_LINE H E F; ON_LINE I E F; ON_LINE I B D
%          : JGEX goal: SHOW: EQDISTANCE C H B I
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 121 -> 32.
%            Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 32 -> 30.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 30 -> 27.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 27 -> 26.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 26 -> 17.
fof(c_7_book_00ee_03_e043_3_needed_axioms,conjecture,
    ! [D,B,A,C,E,F,H,I] :
      ( ( perpendicular(D,B,B,A)
        & congruent(A,C,A,B)
        & perpendicular(D,C,C,A)
        & collinear(C,E,B)
        & perpendicular(E,F,A,E)
        & collinear(D,H,C)
        & collinear(F,H,E)
        & collinear(F,I,E)
        & collinear(D,I,B)
        & not_collinear(A,B,E)
        & not_collinear(A,B,I)
        & not_collinear(C,E,H)
        & not_equal(I,E)
        & not_equal(A,C)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(E,F)
        & not_equal(B,A)
        & not_equal(A,E) )
     => ( congruent(C,H,B,I) ) ) ).
