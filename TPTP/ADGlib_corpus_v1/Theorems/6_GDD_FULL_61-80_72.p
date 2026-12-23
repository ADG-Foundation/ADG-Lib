%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_61-80_72 (original name: 6_GDD_FULL/61-80/72.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/61-80/72
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the circumcenter of $ABC$; $DE = DA$; $F$ is the foot of the perpendicular
%            from $E$ to $AC$; $G$ is the foot of the perpendicular from $E$ to $AB$. Non-degeneracy: $A$,
%            $B$, $C$ are not collinear, $F \neq A$, $G \neq A$, \ldots (5 in all). Order and orientation:
%            $BCE$ and $EGF$ have the same orientation. Then \texttt{similarTrianglesDirectly(E,F,G,E,C,B)}.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/61-80/72.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 3.496 s, urr 68.069 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 6.984 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 2.916 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 9.399 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 4.519 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.512 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.047 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 12.6 s / 44.7 s; tuned 24-strategy portfolio, 24 cores: 11.8 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   10 (   4 main;    5 non-degeneracy;    1 order/orientation)
%            Predicates used         : circumcenter, congruent, sameOrientation, foot, not_collinear, not_equal,
%                                      similarTrianglesDirectly
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRIANGLE A B C; CIRCLE D A B C; ON_CIRCLE E D A;
%            FOOT F E A C; FOOT G E A B
%          : JGEX goal: SHOW: SIM_TRIANGLE E F G E C B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 65 -> 20; proved
%            again with the full ADGlib (33.851 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 20 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 20 -> 16.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 16 -> 10.
fof(c_6_gdd_full_61_80_72,conjecture,
    ! [D,A,B,C,E,G,F] :
      ( ( circumcenter(D,A,B,C)
        & congruent(D,E,D,A)
        & sameOrientation(B,C,E,E,G,F)
        & foot(F,E,A,C)
        & foot(G,E,A,B)
        & not_collinear(A,B,C)
        & not_equal(F,A)
        & not_equal(G,A)
        & not_equal(A,B)
        & not_equal(A,C) )
     => ( similarTrianglesDirectly(E,F,G,E,C,B) ) ) ).
