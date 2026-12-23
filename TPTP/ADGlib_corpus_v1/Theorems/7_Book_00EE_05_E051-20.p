%------------------------------------------------------------------------------
% File     : 7_Book_00EE_05_E051-20 (original name: 7_Book/00EE/05/E051-20.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/05/E051-20
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $BC \perp AB$; $D$ is the midpoint of $AB$; $C$, $E$, $A$ are collinear; $DE = BD$;
%            $FE \perp ED$; $C$, $F$, $B$ are collinear. Non-degeneracy: $B$, $E$, $F$ are not collinear, $C$,
%            $E$, $F$ are not collinear, $E \neq A$, \ldots (7 in all). Then $FC = FB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/05/E051-20.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 4.125 s, urr 63.948 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 4.622 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 3.275 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 3.902 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.952 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.358 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.293 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 9.8 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   13 (   6 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, midpoint, collinear, congruent, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; LINE A B; ON_TLINE B C A B; MIDPOINT D A B; LINE C A;
%            ON_LINE E A C; ON_RCIRCLE E D B D; LC_TANGENT F E D; ON_LINE F B C
%          : JGEX goal: SHOW: EQDISTANCE F C F B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 all 19 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 19 -> 12.
fof(c_7_book_00ee_05_e051_20,conjecture,
    ! [B,C,A,D,E,F] :
      ( ( perpendicular(B,C,A,B)
        & midpoint(D,A,B)
        & collinear(C,E,A)
        & congruent(D,E,B,D)
        & perpendicular(F,E,E,D)
        & collinear(C,F,B)
        & not_collinear(B,E,F)
        & not_collinear(C,E,F)
        & not_equal(E,A)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(D,E)
        & not_equal(F,E) )
     => ( congruent(F,C,F,B) ) ) ).
