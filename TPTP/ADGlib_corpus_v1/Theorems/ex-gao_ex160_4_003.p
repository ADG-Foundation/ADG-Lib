%------------------------------------------------------------------------------
% File     : ex-gao_ex160_4_003 (original name: ex-gao/ex160/4/003.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/4/003
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC = AB$; $CD \perp AC$; $BD \perp AB$; $C$, $E$, $B$ are collinear; $EF \perp AE$;
%            $D$, $F$, $C$ are collinear; $F$, $H$, $E$ are collinear; $D$, $H$, $B$ are collinear.
%            Non-degeneracy: $A$, $B$, $E$ are not collinear, $A$, $B$, $H$ are not collinear, $A$, $C$, $F$
%            are not collinear, \ldots (11 in all). Then $CF = HB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/4/003.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 63.542 s, urr 55.275 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 5.932 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 37.239 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 6.149 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 6.082 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.940 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.876 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 78.0 s / 102.6 s; tuned 24-strategy portfolio, 24 cores: 6.9 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   19 (   8 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, perpendicular, collinear, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; CIRCLE A B; LINE A B; ON_CIRCLE C A B; LINE A C;
%            ON_TLINE C D A C; ON_TLINE B D A B; LINE C B; ON_LINE E B C; LINE A E; ON_TLINE E F A E;
%            ON_LINE F C D; ON_LINE G E F; ON_CIRCLE G A B; ON_LINE H E F; ON_LINE H B D
%          : JGEX goal: SHOW: EQDISTANCE C F H B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 89 -> 28. Cutting
%            premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 28 -> 25.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 25 -> 24.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 17.
fof(ex_gao_ex160_4_003_needed_axioms,conjecture,
    ! [A,C,B,D,E,F,H] :
      ( ( congruent(A,C,A,B)
        & perpendicular(C,D,A,C)
        & perpendicular(B,D,A,B)
        & collinear(C,E,B)
        & perpendicular(E,F,A,E)
        & collinear(D,F,C)
        & collinear(F,H,E)
        & collinear(D,H,B)
        & not_collinear(A,B,E)
        & not_collinear(A,B,H)
        & not_collinear(A,C,F)
        & not_equal(H,E)
        & not_equal(A,C)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(E,F)
        & not_equal(A,B)
        & not_equal(A,E) )
     => ( congruent(C,F,H,B) ) ) ).
