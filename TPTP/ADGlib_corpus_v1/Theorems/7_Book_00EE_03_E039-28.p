%------------------------------------------------------------------------------
% File     : 7_Book_00EE_03_E039-28 (original name: 7_Book/00EE/03/E039-28.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/03/E039-28
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AD = AB$; $CD = CB$; $C$ is the midpoint of $ED$; $AF = AB$; $E$, $F$, $B$ are
%            collinear. Non-degeneracy: $F \neq B$, $A \neq D$, $B \neq D$, \ldots (6 in all). Then $F$, $D$,
%            $A$ are collinear.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/03/E039-28.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 4.719 s, urr 9.58 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.358 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.013 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 2.507 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.006 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.797 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.848 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 19.0 s / 14.0 s; tuned 24-strategy portfolio, 24 cores: 7.4 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   11 (   5 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, midpoint, collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; CIRCLE A B; ON_CIRCLE C A B; LINE B C; ON_CIRCLE D A B;
%            LINE C D; EQDISTANCE C D C B; REFLECTION E D C; LINE E B; ON_CIRCLE F A B; ON_LINE F B E
%          : JGEX goal: SHOW: COLLINEAR D A F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 premises cut 15 -> 14.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 14 -> 13.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 13 -> 11.
fof(c_7_book_00ee_03_e039_28,conjecture,
    ! [A,D,B,C,E,F] :
      ( ( congruent(A,D,A,B)
        & congruent(C,D,C,B)
        & midpoint(C,E,D)
        & congruent(A,F,A,B)
        & collinear(E,F,B)
        & not_equal(F,B)
        & not_equal(A,D)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(D,E) )
     => ( collinear(F,D,A) ) ) ).
