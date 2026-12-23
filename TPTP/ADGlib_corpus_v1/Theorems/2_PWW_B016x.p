%------------------------------------------------------------------------------
% File     : 2_PWW_B016x (original name: 2_PWW/B016x.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 2_PWW/B016x
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the midpoint of $BC$; $E$ is the midpoint of $CA$; $F$ is the midpoint of
%            $BA$; $EG \parallel AD$; $\frac{EG}{AD} = \frac{1}{1}$. Non-degeneracy: $A \neq B$, $A \neq C$,
%            $A \neq D$, \ldots (4 in all). Order and orientation: $ADG$ and $AGE$ have the same orientation;
%            \ldots (3 in all). Then $CF = GB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/2_PWW/B016x.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 218.629 s, urr 20.214 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 103.572 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 125.804 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 103.491 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 44.764 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 30.396 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 31.270 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 4.0 s / 4.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 85.9 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   12 (   5 main;    4 non-degeneracy;    3 order/orientation)
%            Predicates used         : midpoint, parallel, ratio = ..., sameOrientation, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRIANGLE A B C; MIDPOINT D B C; LINE A D;
%            MIDPOINT E C A; LINE E B; MIDPOINT F B A; LINE C F; PRATIO G E A D 1 1; LINE E G; LINE G B
%          : JGEX goal: SHOW: EQDISTANCE C F G B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 36 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 all 25 premises are used by Vampire's proof with the full ADGlib.
%          : Rerun: 2026-11-17 all 25 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 25 -> 24.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 12.
fof(c_2_pww_b016x,conjecture,
    ! [D,B,C,E,A,F,G] :
      ( ( midpoint(D,B,C)
        & midpoint(E,C,A)
        & midpoint(F,B,A)
        & parallel(E,G,A,D)
        & ratio(length(E,G),length(A,D)) = r_1_1
        & sameOrientation(A,D,G,A,G,E)
        & sameOrientation(B,C,F,B,G,C)
        & sameOrientation(B,D,F,C,D,G)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(E,G) )
     => ( congruent(C,F,G,B) ) ) ).
