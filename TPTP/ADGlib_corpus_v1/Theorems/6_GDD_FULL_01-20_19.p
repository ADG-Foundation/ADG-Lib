%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_01-20_19 (original name: 6_GDD_FULL/01-20/19.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/01-20/19
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $P$ is the circumcenter of $ABF$; $PE = PA$; $C$,
%            $E$, $A$ are collinear; $OD = OB$; $F$, $D$, $B$ are collinear. Non-degeneracy: $A$, $B$, $C$ are
%            not collinear, $A$, $B$, $F$ are not collinear, $E \neq A$, \ldots (6 in all). Then
%            $CD \parallel EF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/01-20/19.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.969 s, urr 167.515 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.085 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 2.648 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.151 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.796 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.797 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.794 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 21.2 s / 7.3 s; tuned 24-strategy portfolio, 24 cores: 14.1 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   12 (   6 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, collinear, not_collinear, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O F P E D; LINE A B; CIRCLE O A B C; CIRCLE P A B F; LINE C A;
%            LINE F B; ON_CIRCLE E P A; ON_LINE E A C; ON_CIRCLE D O B; ON_LINE D B F
%          : JGEX goal: SHOW: PARALLEL C D E F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-24 ground cut (Vampire with only the axioms of its proof): all 18 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 18 -> 12.
fof(c_6_gdd_full_01_20_19,conjecture,
    ! [O,A,B,C,P,F,E,D] :
      ( ( circumcenter(O,A,B,C)
        & circumcenter(P,A,B,F)
        & congruent(P,E,P,A)
        & collinear(C,E,A)
        & congruent(O,D,O,B)
        & collinear(F,D,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,F)
        & not_equal(E,A)
        & not_equal(D,B)
        & not_equal(C,D)
        & not_equal(F,E) )
     => ( parallel(C,D,E,F) ) ) ).
