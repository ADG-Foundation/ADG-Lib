%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L190-7 (original name: 7_Book/LLL/L190-7.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L190-7
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CB \perp BA$; $CB = BA$; $DA \perp AB$; $DA = AB$; $D$, $E$, $B$ are collinear; $F$
%            is the foot of the perpendicular from $E$ to $BC$; $G$ is the foot of the perpendicular from $E$
%            to $DC$. Non-degeneracy: $A \neq B$, $A \neq D$, $B \neq C$, \ldots (4 in all). Order and
%            orientation: $ABC$ and $ACD$ have the same orientation; \ldots (4 in all). Then $EA = GF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L190-7.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 63.635 s, urr 45.741 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 90.899 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 150.584 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 44.667 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 31.079 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 27.574 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 27.792 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.2 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    7
%            Number of premises      :   15 (   7 main;    4 non-degeneracy;    4 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, sameOrientation, foot,
%                                      not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; NSQUARE C B A; PSQUARE D A B; ON_LINE E B D;
%            FOOT F E B C; FOOT G E D C
%          : JGEX goal: SHOW: EQDISTANCE E A G F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 35 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 34 -> 33; proved
%            again with the full ADGlib (30.860 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 33 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 33 -> 15.
fof(c_7_book_lll_l190_7,conjecture,
    ! [C,B,A,D,E,F,G] :
      ( ( perpendicular(C,B,B,A)
        & congruent(C,B,B,A)
        & perpendicular(D,A,A,B)
        & congruent(D,A,A,B)
        & collinear(D,E,B)
        & sameOrientation(A,B,C,A,C,D)
        & sameOrientation(A,E,F,B,G,F)
        & sameOrientation(A,C,F,B,D,G)
        & sameOrientation(B,E,F,D,G,E)
        & foot(F,E,B,C)
        & foot(G,E,D,C)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(C,D) )
     => ( congruent(E,A,G,F) ) ) ).
