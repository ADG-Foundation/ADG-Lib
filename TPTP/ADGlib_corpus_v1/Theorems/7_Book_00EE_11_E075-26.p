%------------------------------------------------------------------------------
% File     : 7_Book_00EE_11_E075-26 (original name: 7_Book/00EE/11/E075-26.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/11/E075-26
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$ is the midpoint of $CB$; $EF = EC$; $FA \perp FE$. Non-degeneracy: $B \neq C$,
%            $B \neq F$, $C \neq F$, \ldots (5 in all). Then $\angle[BF,AF] = \angle[CF,EF]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/11/E075-26.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.843 s, urr 1.546 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.676 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.242 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.837 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.333 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.395 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.395 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 13.4 s / 5.5 s; tuned 24-strategy portfolio, 24 cores: 1.2 s.
% Syntax   : Number of points        :    5
%            Number of premises      :    8 (   3 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, congruent, perpendicular, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; REFLECTION C A B; REFLECTION D B C; MIDPOINT E C B;
%            CIRCLE E C; ON_CIRCLE F E C; R_TRIANGLE F A E; ON_LINE G A F
%          : JGEX goal: SHOW: EQANGLE B F A F C F E F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-14 premises not used in Vampire's proof (urr, 23.261 s) dropped: 51 -> 16
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 16 -> 9; proved
%            again with the full ADGlib (0.705 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 9 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 9 -> 7.
fof(c_7_book_00ee_11_e075_26,conjecture,
    ! [B,C,A,E,F] :
      ( ( midpoint(E,C,B)
        & congruent(E,F,E,C)
        & perpendicular(F,A,F,E)
        & not_equal(B,C)
        & not_equal(B,F)
        & not_equal(C,F)
        & not_equal(E,F)
        & not_equal(F,A) )
     => ( fullAngle(B,F,A,F) = fullAngle(C,F,E,F) ) ) ).
