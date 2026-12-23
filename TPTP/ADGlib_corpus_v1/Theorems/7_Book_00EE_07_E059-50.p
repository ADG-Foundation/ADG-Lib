%------------------------------------------------------------------------------
% File     : 7_Book_00EE_07_E059-50 (original name: 7_Book/00EE/07/E059-50.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/07/E059-50
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC = AB$; $AD = AB$; $E$ is the circumcenter of $CAD$; $C$, $F$, $B$ are collinear;
%            $EF = EA$. Non-degeneracy: $A$, $C$, $D$ are not collinear, $B$, $D$, $F$ are not collinear,
%            $B \neq C$, \ldots (4 in all). Then $DF = FB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/07/E059-50.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 2.788 s, urr 30.575 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.356 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 4.236 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 4.783 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.071 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.171 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.214 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 86.4 s / 156.4 s; tuned 24-strategy portfolio, 24 cores: 9.6 s.
% Syntax   : Number of points        :    6
%            Number of premises      :    9 (   5 main;    4 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, circumcenter, collinear, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; CIRCLE A B; ON_CIRCLE C A B; ON_CIRCLE D A B;
%            CIRCLE E C A D; LINE C B; ON_LINE F B C; ON_CIRCLE F E A; LINE D F
%          : JGEX goal: SHOW: EQDISTANCE D F F B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameOrientation(A,B,C,A,B,C),
%            sameOrientation(A,B,D,A,B,D), sameOrientation(A,C,E,A,C,E), sameOrientation(A,D,E,A,D,E),
%            sameOrientation(C,E,F,C,E,F), sameOrientation(D,E,F,D,E,F)
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 27 -> 16. Cutting
%            premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 16 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 16 -> 9.
fof(c_7_book_00ee_07_e059_50_needed_axioms,conjecture,
    ! [A,C,B,D,E,F] :
      ( ( congruent(A,C,A,B)
        & congruent(A,D,A,B)
        & circumcenter(E,C,A,D)
        & collinear(C,F,B)
        & congruent(E,F,E,A)
        & not_collinear(A,C,D)
        & not_collinear(B,D,F)
        & not_equal(B,C)
        & not_equal(C,F) )
     => ( congruent(D,F,F,B) ) ) ).
