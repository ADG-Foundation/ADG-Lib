%------------------------------------------------------------------------------
% File     : 7_Book_00EE_10_E072-11 (original name: 7_Book/00EE/10/E072-11.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/10/E072-11
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $B$, $C$, $A$ are collinear; $AD = AB$; $AE = AB$; $E$, $F$, $D$ are collinear;
%            $CF = CB$; $E$, $G$, $D$ are collinear; $CG = CB$. Non-degeneracy: $B$, $D$, $E$ are not
%            collinear, $B$, $F$, $G$ are not collinear, $A \neq B$, \ldots (8 in all). Then
%            $\angle[BE,BF] = \angle[BG,BD]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/10/E072-11.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 5.153 s, urr 20.23 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 12.828 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 15.401 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 15.796 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.602 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.431 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.384 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 16.8 s / 6.6 s; tuned 24-strategy portfolio, 24 cores: 4.0 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   15 (   7 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; CIRCLE A B; LINE A B; ON_LINE C A B; CIRCLE C B;
%            ON_CIRCLE D A B; ON_CIRCLE E A B; LINE D E; ON_LINE F D E; ON_CIRCLE F C B; ON_LINE G D E;
%            ON_CIRCLE G C B; LINE G B; LINE D B; LINE E B; LINE F B
%          : JGEX goal: SHOW: EQANGLE E B F G B D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 2 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 all 19 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 19 -> 11.
fof(c_7_book_00ee_10_e072_11,conjecture,
    ! [B,C,A,D,E,F,G] :
      ( ( collinear(B,C,A)
        & congruent(A,D,A,B)
        & congruent(A,E,A,B)
        & collinear(E,F,D)
        & congruent(C,F,C,B)
        & collinear(E,G,D)
        & congruent(C,G,C,B)
        & not_collinear(B,D,E)
        & not_collinear(B,F,G)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(B,D) )
     => ( fullAngle(B,E,B,F) = fullAngle(B,G,B,D) ) ) ).
