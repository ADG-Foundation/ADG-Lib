%------------------------------------------------------------------------------
% File     : 5_MANUAL_54-46 (original name: 5_MANUAL/54-46.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 5_MANUAL/54-46
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $B$, $D$, $A$ are collinear; $C$, $E$, $A$ are collinear; $BD = CE$; $F$ is the
%            midpoint of $EB$; $G$ is the midpoint of $CD$; $B$, $H$, $A$ are collinear; $G$, $H$, $F$ are
%            collinear; $C$, $I$, $A$ are collinear; $G$, $I$, $F$ are collinear; $J$ is the midpoint of $CB$.
%            Non-degeneracy: $A \neq B$, $A \neq C$. Order and orientation: $AHI$ and $FJG$ have the same
%            orientation; \ldots (3 in all). Then $AH = AI$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/5_MANUAL/54-46.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 99.058 s, urr 38.027 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 13.774 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 19.857 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 27.705 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 4.209 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.266 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.209 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.7 s / 1.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 8.0 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   15 (  10 main;    2 non-degeneracy;    3 order/orientation)
%            Predicates used         : collinear, congruent, midpoint, not_equal, sameOrientation
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I J; TRIANGLE A B C; TRIANGLE A B C; ON_LINE D A B;
%            ON_LINE D A B; ON_LINE E A C; ON_LINE E A C; EQDISTANCE B D C E; EQDISTANCE B D C E;
%            MIDPOINT F E B; MIDPOINT F E B; MIDPOINT G C D; MIDPOINT G C D; INTERSECTION_LL H A B F G;
%            INTERSECTION_LL H A B F G; INTERSECTION_LL I A C F G; INTERSECTION_LL I A C F G; MIDPOINT J C B
%          : JGEX goal: SHOW: EQDISTANCE A H A I
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation premises from the diagram: sameOrientation facts that Newclid's
%            proof checks numerically (sameclock), and those JGEX's GDD prover reads off its drawing in
%            triangle congruence/similarity steps; each holds in JGEX's drawing.
%          : Reduced: 2026-11-13 premises cut to those used in Vampire's proofs of Newclid's proof steps
%            (chain) plus Newclid's dependencies: 163 -> 40 (sameOrientation premises kept: 3)
%          : Rerun: 2026-11-17 all 40 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 40 -> 38.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 38 -> 15.
fof(c_5_manual_54_46,conjecture,
    ! [B,D,A,C,E,F,G,H,I,J] :
      ( ( collinear(B,D,A)
        & collinear(C,E,A)
        & congruent(B,D,C,E)
        & midpoint(F,E,B)
        & midpoint(G,C,D)
        & collinear(B,H,A)
        & collinear(G,H,F)
        & collinear(C,I,A)
        & collinear(G,I,F)
        & midpoint(J,C,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & sameOrientation(A,H,I,F,J,G)
        & sameOrientation(B,C,E,B,J,F)
        & sameOrientation(B,C,D,C,G,J) )
     => ( congruent(A,H,A,I) ) ) ).
