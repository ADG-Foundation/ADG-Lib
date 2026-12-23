%------------------------------------------------------------------------------
% File     : 7_Book_00EE_06_E051-30 (original name: 7_Book/00EE/06/E051-30.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/06/E051-30
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$ is the midpoint of $BA$; $CD = AC$; $ED \perp DC$; $B$, $E$, $A$ are collinear;
%            $\angle[ED,EF] = \angle[EF,EA]$; $D$, $F$, $A$ are collinear; $F$, $G$, $E$ are collinear; $D$,
%            $G$, $B$ are collinear. Non-degeneracy: $D$, $F$, $G$ are not collinear, $E \neq A$, $A \neq B$,
%            \ldots (8 in all). Then $DF = DG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/06/E051-30.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 21.954 s, urr 27.403 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.897 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.356 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.524 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.545 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.442 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.442 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.4 s / 1.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 31.9 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   16 (   8 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, congruent, perpendicular, collinear, fullAngle = ...,
%                                      not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; LINE A B; MIDPOINT C B A; ON_RCIRCLE D C A C;
%            LC_TANGENT E D C; ON_LINE E A B; ANGLE_BISECTOR F D E A; LINE A D; LINE D B; ON_LINE F A D;
%            ON_LINE G E F; ON_LINE G B D
%          : JGEX goal: SHOW: EQDISTANCE D F D G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameOrientation(A,C,D,A,C,D)
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 26 -> 24. Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 24 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 15.
fof(c_7_book_00ee_06_e051_30_needed_axioms,conjecture,
    ! [C,B,A,D,E,F,G] :
      ( ( midpoint(C,B,A)
        & congruent(C,D,A,C)
        & perpendicular(E,D,D,C)
        & collinear(B,E,A)
        & fullAngle(E,D,E,F) = fullAngle(E,F,E,A)
        & collinear(D,F,A)
        & collinear(F,G,E)
        & collinear(D,G,B)
        & not_collinear(D,F,G)
        & not_equal(E,A)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(E,F)
        & not_equal(E,D) )
     => ( congruent(D,F,D,G) ) ) ).
