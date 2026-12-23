%------------------------------------------------------------------------------
% File     : 7_Book_00EE_02_E023-21 (original name: 7_Book/00EE/02/E023-21.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/02/E023-21
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $BC \perp AB$; $AD = AB$; $D$, $E$, $C$ are collinear; $AE = AB$; $F$ is the midpoint
%            of $CB$; $F$, $G$, $D$ are collinear; $AG = AB$; $C$, $H$, $G$ are collinear; $AH = AG$.
%            Non-degeneracy: $D$, $E$, $G$ are not collinear, $H \neq G$, $A \neq B$, \ldots (5 in all). Order
%            and orientation: $CDF$ and $CGF$ have the same orientation; \ldots (2 in all). Then
%            $BC \parallel HE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/02/E023-21.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 19.834 s, urr 6.982 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 17.869 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 15.969 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 27.086 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 18.261 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 16.612 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 16.824 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.7 s / 2.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 23.5 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   16 (   9 main;    5 non-degeneracy;    2 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, midpoint, sameOrientation,
%                                      not_collinear, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; CIRCLE A B; ON_TLINE B C A B; ON_CIRCLE D A B;
%            ON_LINE E C D; ON_CIRCLE E A B; MIDPOINT F C B; ON_LINE G D F; ON_CIRCLE G A B;
%            INTERSECTION_LC H G C A G
%          : JGEX goal: SHOW: PARALLEL B C H E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameOrientation(A,D,E,A,D,E),
%            sameOrientation(A,D,G,A,D,G), sameOrientation(A,E,H,A,E,H), sameOrientation(A,G,H,A,G,H),
%            sameOrientation(A,B,D,A,B,D), sameOrientation(A,B,G,A,B,G)
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 44 -> 34. Cutting premises makes the conjecture stronger.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 34 -> 33.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 33 -> 16.
fof(c_7_book_00ee_02_e023_21_needed_axioms,conjecture,
    ! [B,C,A,D,E,F,G,H] :
      ( ( perpendicular(B,C,A,B)
        & congruent(A,D,A,B)
        & collinear(D,E,C)
        & congruent(A,E,A,B)
        & midpoint(F,C,B)
        & collinear(F,G,D)
        & congruent(A,G,A,B)
        & collinear(C,H,G)
        & congruent(A,H,A,G)
        & sameOrientation(C,D,F,C,G,F)
        & sameOrientation(B,D,F,B,G,F)
        & not_collinear(D,E,G)
        & not_equal(H,G)
        & not_equal(A,B)
        & not_equal(E,H)
        & not_equal(B,C) )
     => ( parallel(B,C,H,E) ) ) ).
