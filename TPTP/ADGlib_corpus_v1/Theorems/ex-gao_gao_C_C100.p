%------------------------------------------------------------------------------
% File     : ex-gao_gao_C_C100 (original name: ex-gao/gao/C/C100.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/gao/C/C100
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA \perp BC$; $AD = AC$; $BD = BC$; $BE = BC$; $E$, $F$, $C$ are collinear;
%            $AF = AC$; $B$, $G$, $E$ are collinear; $BG = BE$. Non-degeneracy: $C$, $D$, $E$ are not
%            collinear, $C$, $D$, $F$ are not collinear, $G \neq E$, \ldots (6 in all). Then $G$, $D$, $F$ are
%            collinear.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/gao/C/C100.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 16.021 s, urr 5.662 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.473 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.383 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.545 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.153 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.257 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.205 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.5 s / 1.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 13.9 s / 5.1 s; tuned 24-strategy portfolio, 24 cores: 4.8 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   8 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; ON_TLINE C A B C; ON_CIRCLE D A C; ON_CIRCLE D B C;
%            ON_CIRCLE E B C; ON_LINE F C E; ON_CIRCLE F A C; ON_LINE G E B; ON_CIRCLE G B E
%          : JGEX goal: SHOW: COLLINEAR D F G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-14 premises not used in Vampire's proof (urr, 17.920 s) dropped: 62 -> 26
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 26 -> 24; proved
%            again with the full ADGlib (21.927 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 24 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 24 -> 23.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 14.
fof(ex_gao_gao_c_c100,conjecture,
    ! [C,A,B,D,E,F,G] :
      ( ( perpendicular(C,A,B,C)
        & congruent(A,D,A,C)
        & congruent(B,D,B,C)
        & congruent(B,E,B,C)
        & collinear(E,F,C)
        & congruent(A,F,A,C)
        & collinear(B,G,E)
        & congruent(B,G,B,E)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_equal(G,E)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(D,G) )
     => ( collinear(G,D,F) ) ) ).
