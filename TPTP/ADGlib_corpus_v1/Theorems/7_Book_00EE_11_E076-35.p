%------------------------------------------------------------------------------
% File     : 7_Book_00EE_11_E076-35 (original name: 7_Book/00EE/11/E076-35.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/11/E076-35
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC = AB$; $AD = AB$; $AE = AB$; $D$, $F$, $C$ are collinear; $E$, $F$, $B$ are
%            collinear; $G$ is the circumcenter of $BDF$; $E$, $H$, $C$ are collinear; $GH = GB$; $GI = GH$;
%            $E$, $I$, $H$ are collinear. Non-degeneracy: $B$, $C$, $E$ are not collinear, $B$, $D$, $F$ are
%            not collinear, $B$, $F$, $H$ are not collinear, \ldots (9 in all). Then
%            $\angle[HF,HI] = \angle[IH,IF]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/11/E076-35.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 8.708 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 6.440 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 6.48 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 4.932 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.799 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.455 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.846 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 2.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 46.5 s / 27.2 s; tuned 24-strategy portfolio, 24 cores: 5.8 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   19 (  10 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, circumcenter, not_collinear, not_equal, fullAngle =
%                                      ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; CIRCLE A B; ON_CIRCLE C A B; ON_CIRCLE D A B;
%            ON_CIRCLE E A B; LINE C D; LINE B E; ON_LINE F C D; ON_LINE F B E; CIRCLE G B D F; LINE C E;
%            ON_LINE H C E; ON_CIRCLE H G B; ON_CIRCLE I G H; ON_LINE I H E; LINE I F; LINE H F
%          : JGEX goal: SHOW: EQANGLE F H I H I F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 2026-11-17 proved again on the current axioms with full ADGlib (-s -11 -urr
%            full) in 105.879 s; cut 134 -> 39 not proved again, premises kept; 22 axioms used..
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 134 -> 32.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 32 -> 29.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 29 -> 18.
fof(c_7_book_00ee_11_e076_35,conjecture,
    ! [A,C,B,D,E,F,G,H,I] :
      ( ( congruent(A,C,A,B)
        & congruent(A,D,A,B)
        & congruent(A,E,A,B)
        & collinear(D,F,C)
        & collinear(E,F,B)
        & circumcenter(G,B,D,F)
        & collinear(E,H,C)
        & congruent(G,H,G,B)
        & congruent(G,I,G,H)
        & collinear(E,I,H)
        & not_collinear(B,C,E)
        & not_collinear(B,D,F)
        & not_collinear(B,F,H)
        & not_equal(I,H)
        & not_equal(A,B)
        & not_equal(C,D)
        & not_equal(E,H)
        & not_equal(F,I)
        & not_equal(H,F) )
     => ( fullAngle(H,F,H,I) = fullAngle(I,H,I,F) ) ) ).
