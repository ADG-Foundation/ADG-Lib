%------------------------------------------------------------------------------
% File     : 7_Book_00EE_04_E046-8y (original name: 7_Book/00EE/04/E046-8y.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/04/E046-8y
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the midpoint of $BA$; $\angle[CA,CE] = \angle[CE,CB]$; $B$, $E$, $A$ are
%            collinear; $F$ is the circumcenter of $DEC$; $C$, $G$, $A$ are collinear; $FG = FC$; $C$, $H$,
%            $B$ are collinear; $FH = FC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $E$, $G$ are
%            not collinear, $B$, $D$, $H$ are not collinear, \ldots (10 in all). Then $AG = BH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/04/E046-8y.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 232.329 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 130.905 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 452.747 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 timeout (1000 s).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 191.663 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 191.318 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 190.670 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 1.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 107.7 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   18 (   8 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, fullAngle = ..., collinear, circumcenter, congruent,
%                                      not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; TRIANGLE A B C; MIDPOINT D B A;
%            ANGLE_BISECTOR E A C B; ON_LINE E A B; CIRCLE F D E C; ON_LINE G A C; ON_CIRCLE G F C;
%            ON_LINE H B C; ON_CIRCLE H F C
%          : JGEX goal: SHOW: EQDISTANCE A G B H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 95 -> 38. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 231.412 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 30 axioms used) 38 -> 33.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 33 -> 15.
fof(c_7_book_00ee_04_e046_8y_needed_axioms,conjecture,
    ! [D,B,A,C,E,F,G,H] :
      ( ( midpoint(D,B,A)
        & fullAngle(C,A,C,E) = fullAngle(C,E,C,B)
        & collinear(B,E,A)
        & circumcenter(F,D,E,C)
        & collinear(C,G,A)
        & congruent(F,G,F,C)
        & collinear(C,H,B)
        & congruent(F,H,F,C)
        & not_collinear(A,B,C)
        & not_collinear(A,E,G)
        & not_collinear(B,D,H)
        & not_collinear(C,D,E)
        & not_equal(B,E)
        & not_equal(C,G)
        & not_equal(C,H)
        & not_equal(C,A)
        & not_equal(C,E)
        & not_equal(C,B) )
     => ( congruent(A,G,B,H) ) ) ).
