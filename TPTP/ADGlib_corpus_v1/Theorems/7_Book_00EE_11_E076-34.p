%------------------------------------------------------------------------------
% File     : 7_Book_00EE_11_E076-34 (original name: 7_Book/00EE/11/E076-34.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/11/E076-34
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC = AB$; $AD = AB$; $CD = CB$; $AE = AB$; $CF = CB$; $E$, $F$, $B$ are collinear.
%            Non-degeneracy: $C$, $D$, $E$ are not collinear, $F \neq B$, $A \neq C$, \ldots (7 in all). Then
%            $\angle[DE,DF] = \angle[FD,FE]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/11/E076-34.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 1.259 s, urr 39.795 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.119 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.374 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.269 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.644 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.697 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.697 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 2.7 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   13 (   6 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; CIRCLE A B; ON_CIRCLE C A B; CIRCLE C B; ON_CIRCLE D A B;
%            ON_CIRCLE D C B; ON_CIRCLE E A B; LINE E B; ON_CIRCLE F C B; ON_LINE F B E; LINE D E; LINE D F
%          : JGEX goal: SHOW: EQANGLE E D F D F E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 18 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 18 -> 12.
fof(c_7_book_00ee_11_e076_34,conjecture,
    ! [A,C,B,D,E,F] :
      ( ( congruent(A,C,A,B)
        & congruent(A,D,A,B)
        & congruent(C,D,C,B)
        & congruent(A,E,A,B)
        & congruent(C,F,C,B)
        & collinear(E,F,B)
        & not_collinear(C,D,E)
        & not_equal(F,B)
        & not_equal(A,C)
        & not_equal(B,E)
        & not_equal(D,F)
        & not_equal(E,F)
        & not_equal(D,E) )
     => ( fullAngle(D,E,D,F) = fullAngle(F,D,F,E) ) ) ).
