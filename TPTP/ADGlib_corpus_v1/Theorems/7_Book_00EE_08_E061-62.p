%------------------------------------------------------------------------------
% File     : 7_Book_00EE_08_E061-62 (original name: 7_Book/00EE/08/E061-62.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/08/E061-62
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC = AB$; $AD = AB$; $BD = BC$; $AE = AB$; $BF = BC$; $E$, $F$, $C$ are collinear.
%            Non-degeneracy: $B$, $C$, $E$ are not collinear, $D$, $E$, $F$ are not collinear, $F \neq C$,
%            \ldots (4 in all). Then $ED = EF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/08/E061-62.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 21.453 s, urr 18.153 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 16.283 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 12.56 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 14.42 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 4.008 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.319 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.221 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 12.8 s / 7.0 s; tuned 24-strategy portfolio, 24 cores: 4.9 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   10 (   6 main;    4 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; CIRCLE A B; ON_CIRCLE C A B; CIRCLE B C; ON_CIRCLE D A B;
%            ON_CIRCLE D B C; ON_CIRCLE E A B; LINE E C; ON_CIRCLE F B C; ON_LINE F C E; LINE E D
%          : JGEX goal: SHOW: EQDISTANCE E D E F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 20 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 20 -> 20.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 10.
fof(c_7_book_00ee_08_e061_62,conjecture,
    ! [A,C,B,D,E,F] :
      ( ( congruent(A,C,A,B)
        & congruent(A,D,A,B)
        & congruent(B,D,B,C)
        & congruent(A,E,A,B)
        & congruent(B,F,B,C)
        & collinear(E,F,C)
        & not_collinear(B,C,E)
        & not_collinear(D,E,F)
        & not_equal(F,C)
        & not_equal(A,B) )
     => ( congruent(E,D,E,F) ) ) ).
