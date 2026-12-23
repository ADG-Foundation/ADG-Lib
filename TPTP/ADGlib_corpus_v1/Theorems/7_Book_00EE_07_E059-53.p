%------------------------------------------------------------------------------
% File     : 7_Book_00EE_07_E059-53 (original name: 7_Book/00EE/07/E059-53.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/07/E059-53
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the circumcenter of $CAB$; $E$ is the circumcenter of $CDB$; $C$, $G$, $A$ are
%            collinear; $EG = EB$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $G$ are not
%            collinear, $B$, $C$, $D$ are not collinear, \ldots (4 in all). Then $GB = GA$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/07/E059-53.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 2.829 s, urr 189.988 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.582 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 3.837 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 5.001 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.695 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.697 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.797 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 29.0 s / 13.8 s; tuned 24-strategy portfolio, 24 cores: 14.7 s.
% Syntax   : Number of points        :    6
%            Number of premises      :    8 (   4 main;    4 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRIANGLE A B C; CIRCLE D C A B; CIRCLE E C D B;
%            ON_LINE F A B; ON_CIRCLE F E B; ON_LINE G A C; ON_CIRCLE G E B
%          : JGEX goal: SHOW: EQDISTANCE G B G A
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-24 ground cut (Vampire with only the axioms of its proof): all 13 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 13 -> 8.
fof(c_7_book_00ee_07_e059_53,conjecture,
    ! [D,C,A,B,E,G] :
      ( ( circumcenter(D,C,A,B)
        & circumcenter(E,C,D,B)
        & collinear(C,G,A)
        & congruent(E,G,E,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,G)
        & not_collinear(B,C,D)
        & not_equal(C,G) )
     => ( congruent(G,B,G,A) ) ) ).
