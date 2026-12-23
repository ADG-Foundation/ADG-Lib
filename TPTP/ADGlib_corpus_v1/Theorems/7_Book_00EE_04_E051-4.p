%------------------------------------------------------------------------------
% File     : 7_Book_00EE_04_E051-4 (original name: 7_Book/00EE/04/E051-4.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/04/E051-4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$ is the midpoint of $BA$; $AE \perp AB$; $CD = AC$; $ED \perp DC$; $F$, $G$, $D$
%            are collinear; $E$, $G$, $B$ are collinear; $F$ is the foot of the perpendicular from $D$ to
%            $AB$. Non-degeneracy: $A$, $D$, $E$ are not collinear, $D$, $E$, $G$ are not collinear,
%            $A \neq B$, \ldots (9 in all). Then $DG = GF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/04/E051-4.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 729.458 s (28 premises, 2026-11-25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 106.104 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 75.982 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 249.946 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 12.762 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 15.990 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 12.700 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    7
%            Number of premises      :   16 (   7 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, perpendicular, congruent, collinear, foot, not_collinear,
%                                      not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; LINE A B; MIDPOINT C B A; ON_TLINE A E A B;
%            ON_RCIRCLE D C A C; LC_TANGENT E D C; FOOT F D A B; LINE E B; ON_LINE G D F; ON_LINE G B E
%          : JGEX goal: SHOW: EQDISTANCE D G G F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 59 -> 28. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 415.163 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 30 axioms used) 28 -> 24.
%          : 2026-11-25 the 4 premises removed by the ground cut restored (sameOrientation(A,C,D,A,C,D),
%            not_collinear(B,C,D), not_equal(A,E), not_equal(D,E)): 28 premises, as in the version proved as a
%            whole on 2026-11-23; the cut version (24) was proved only with its own axioms.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 28 -> 26.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 26 -> 16.
fof(c_7_book_00ee_04_e051_4_needed_axioms,conjecture,
    ! [C,B,A,E,D,F,G] :
      ( ( midpoint(C,B,A)
        & perpendicular(A,E,A,B)
        & congruent(C,D,A,C)
        & perpendicular(E,D,D,C)
        & collinear(F,G,D)
        & collinear(E,G,B)
        & foot(F,D,A,B)
        & not_collinear(A,D,E)
        & not_collinear(D,E,G)
        & not_equal(A,B)
        & not_equal(A,E)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(F,G) )
     => ( congruent(D,G,G,F) ) ) ).
