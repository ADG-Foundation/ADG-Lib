%------------------------------------------------------------------------------
% File     : 7_Book_00EE_03_E044-4 (original name: 7_Book/00EE/03/E044-4.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/03/E044-4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$, $D$, $B$ are collinear; $AD = AB$; $EB \perp BA$; $FD \perp DA$; $CE \perp AC$;
%            $E$, $F$, $C$ are collinear. Non-degeneracy: $A$, $E$, $F$ are not collinear, $C$, $D$, $F$ are
%            not collinear, $A \neq B$, \ldots (9 in all). Then $C$ is the midpoint of $EF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/03/E044-4.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 43.772 s, urr 32.407 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 16.432 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 16.514 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 5.896 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.685 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.685 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.672 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 62.0 s / 41.5 s; tuned 24-strategy portfolio, 24 cores: 6.8 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   15 (   6 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, perpendicular, not_collinear, not_equal, midpoint
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; CIRCLE A B; ON_LINE D B C; ON_CIRCLE D A B;
%            LC_TANGENT E B A; LC_TANGENT F D A; ON_TLINE C E A C; ON_LINE F C E
%          : JGEX goal: SHOW: MIDPOINT C E F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 40 -> 21. Cutting premises makes the conjecture stronger.
%          : 2026-11-19: premises cut from 21 to 20, those a Vampire proof uses; the cut conjecture proved
%            again.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 14.
fof(c_7_book_00ee_03_e044_4_needed_axioms,conjecture,
    ! [C,D,B,A,E,F] :
      ( ( collinear(C,D,B)
        & congruent(A,D,A,B)
        & perpendicular(E,B,B,A)
        & perpendicular(F,D,D,A)
        & perpendicular(C,E,A,C)
        & collinear(E,F,C)
        & not_collinear(A,E,F)
        & not_collinear(C,D,F)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(C,E)
        & not_equal(F,D) )
     => ( midpoint(C,E,F) ) ) ).
