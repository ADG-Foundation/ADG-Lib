%------------------------------------------------------------------------------
% File     : 7_Book_00EE_05_E051-18 (original name: 7_Book/00EE/05/E051-18.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/05/E051-18
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[CB,CD] = \angle[CD,CA]$; $\angle[AC,AD] = \angle[AD,AB]$; $E$ is the
%            circumcenter of $ACB$; $EF = EC$; $D$, $F$, $C$ are collinear. Non-degeneracy: $A$, $B$, $C$ are
%            not collinear, $A$, $D$, $F$ are not collinear, $F \neq C$, \ldots (8 in all). Then $AF = FD$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/05/E051-18.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 3.423 s, urr 878.572 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 5.065 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 4.111 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 4.058 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.175 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.591 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.919 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 29.4 s; tuned 24-strategy portfolio, 24 cores: 53.2 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   13 (   5 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., circumcenter, congruent, collinear, not_collinear,
%                                      not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; TRIANGLE A B C; ANGLE_BISECTOR D B C A;
%            ANGLE_BISECTOR D C A B; CIRCLE E A C B; ON_CIRCLE F E C; ON_LINE F C D; LINE A F
%          : JGEX goal: SHOW: EQDISTANCE A F F D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameOrientation(A,B,E,A,B,E),
%            sameOrientation(A,E,F,A,E,F), sameOrientation(B,C,E,B,C,E), sameOrientation(C,E,F,C,E,F)
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 16 -> 12. Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 12 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 12 -> 9.
fof(c_7_book_00ee_05_e051_18_needed_axioms,conjecture,
    ! [C,B,D,A,E,F] :
      ( ( fullAngle(C,B,C,D) = fullAngle(C,D,C,A)
        & fullAngle(A,C,A,D) = fullAngle(A,D,A,B)
        & circumcenter(E,A,C,B)
        & congruent(E,F,E,C)
        & collinear(D,F,C)
        & not_collinear(A,B,C)
        & not_collinear(A,D,F)
        & not_equal(F,C)
        & not_equal(C,D)
        & not_equal(C,B)
        & not_equal(C,A)
        & not_equal(A,D)
        & not_equal(A,B) )
     => ( congruent(A,F,F,D) ) ) ).
