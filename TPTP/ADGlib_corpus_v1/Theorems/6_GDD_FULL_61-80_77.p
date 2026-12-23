%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_61-80_77 (original name: 6_GDD_FULL/61-80/77.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/61-80/77
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[BA,BD] = \angle[BD,BC]$; $\angle[CA,CD] = \angle[CD,CB]$; $EB = ED$;
%            $BE \perp AB$; $C$, $F$, $A$ are collinear; $EF = EB$; $EG = EF$; $A$, $G$, $F$ are collinear.
%            Non-degeneracy: $B$, $D$, $F$ are not collinear, $F \neq A$, $G \neq F$, \ldots (11 in all). Then
%            $\angle[DF,DC] = \angle[DC,DG]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/61-80/77.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 23.671 s, urr 17.363 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 29.355 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 22.85 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 23.12 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.359 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.361 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.407 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 31.6 s / 16.8 s; tuned 24-strategy portfolio, 24 cores: 3.3 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   19 (   8 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., congruent, perpendicular, collinear, not_collinear,
%                                      not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRIANGLE A B C; INCENTER D A B C; LINE D B; LINE D C;
%            LINE D A; ON_BLINE E B D; ON_TLINE B E A B; CIRCLE E B; ON_LINE F A C; ON_CIRCLE F E B;
%            ON_CIRCLE G E F; ON_LINE G F A; LINE G D
%          : JGEX goal: SHOW: EQANGLE F D C C D G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 premises cut 21 -> 20.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 20 -> 18.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 18 -> 14.
fof(c_6_gdd_full_61_80_77,conjecture,
    ! [B,A,D,C,E,F,G] :
      ( ( fullAngle(B,A,B,D) = fullAngle(B,D,B,C)
        & fullAngle(C,A,C,D) = fullAngle(C,D,C,B)
        & congruent(E,B,E,D)
        & perpendicular(B,E,A,B)
        & collinear(C,F,A)
        & congruent(E,F,E,B)
        & congruent(E,G,E,F)
        & collinear(A,G,F)
        & not_collinear(B,D,F)
        & not_equal(F,A)
        & not_equal(G,F)
        & not_equal(A,C)
        & not_equal(B,E)
        & not_equal(D,G)
        & not_equal(B,A)
        & not_equal(B,D)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(D,F) )
     => ( fullAngle(D,F,D,C) = fullAngle(D,C,D,G) ) ) ).
