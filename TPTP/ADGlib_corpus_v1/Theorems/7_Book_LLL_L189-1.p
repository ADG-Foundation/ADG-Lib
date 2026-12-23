%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L189-1 (original name: 7_Book/LLL/L189-1.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L189-1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CB \perp AB$; $DC \perp BC$; $DA \perp AB$; $E$ is the midpoint of $CD$; $G$ is the
%            midpoint of $AB$; $H$ is the midpoint of $DA$. Non-degeneracy: $A \neq B$, $A \neq D$,
%            $A \neq G$, \ldots (6 in all). Then $HG = HE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L189-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 202.578 s, urr 375.773 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 31.120 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 43.8 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 28.286 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 11.218 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.910 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.923 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.3 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 103.2 s / 163.3 s; tuned 24-strategy portfolio, 24 cores: 56.0 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   12 (   6 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, midpoint, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; ON_TLINE C B A B; ON_TLINE D C B C; ON_TLINE D A A B;
%            MIDPOINT E C D; MIDPOINT F B C; MIDPOINT G A B; MIDPOINT H D A
%          : JGEX goal: SHOW: EQDISTANCE H G H E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 61 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 all 29 premises are used by Vampire's proof with the full ADGlib.
%          : Rerun: 2026-11-17 premises cut 29 -> 28.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 28 -> 24.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 12.
fof(c_7_book_lll_l189_1,conjecture,
    ! [C,B,A,D,E,G,H] :
      ( ( perpendicular(C,B,A,B)
        & perpendicular(D,C,B,C)
        & perpendicular(D,A,A,B)
        & midpoint(E,C,D)
        & midpoint(G,A,B)
        & midpoint(H,D,A)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,G)
        & not_equal(A,H)
        & not_equal(B,C)
        & not_equal(C,D) )
     => ( congruent(H,G,H,E) ) ) ).
