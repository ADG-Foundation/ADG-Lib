%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_81-109_98 (original name: 6_GDD_FULL/81-109/98.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/81-109/98
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the circumcenter of $ABC$; $DF = DA$; $\angle[CA,CE] = \angle[CF,CB]$;
%            $DG = DC$; $E$, $G$, $C$ are collinear. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$,
%            $C$, $F$ are not collinear, $G \neq C$, \ldots (9 in all). Then $AB \parallel GF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/81-109/98.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 1.2 s, urr 24.704 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.423 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.361 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.582 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.645 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.538 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.544 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 1.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 31.8 s / 10.9 s; tuned 24-strategy portfolio, 24 cores: 3.0 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   5 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, fullAngle = ..., collinear, not_collinear,
%                                      not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRIANGLE A B C; CIRCLE D A B C; ON_LINE E A B; LINE C E;
%            ON_CIRCLE F D A; LINE C F; EQANGLE A C E F C B; ON_CIRCLE G D C; ON_LINE G C E; LINE G F
%          : JGEX goal: SHOW: PARALLEL A B G F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 premises cut 18 -> 17.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 17 -> 13.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 13 -> 12.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 12 -> 10.
fof(c_6_gdd_full_81_109_98,conjecture,
    ! [D,A,B,C,F,E,G] :
      ( ( circumcenter(D,A,B,C)
        & congruent(D,F,D,A)
        & fullAngle(C,A,C,E) = fullAngle(C,F,C,B)
        & congruent(D,G,D,C)
        & collinear(E,G,C)
        & not_collinear(A,B,C)
        & not_collinear(A,C,F)
        & not_equal(G,C)
        & not_equal(C,E)
        & not_equal(F,G)
        & not_equal(C,A)
        & not_equal(C,F)
        & not_equal(C,B)
        & not_equal(A,B) )
     => ( parallel(A,B,G,F) ) ) ).
