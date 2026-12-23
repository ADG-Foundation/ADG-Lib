%------------------------------------------------------------------------------
% File     : gclc_thm_0286_Example86 (original name: thm_0286_Example86.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 86 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $A_1$, $B$ are collinear; $FB = FC$; $\angle[CB,CA] = \angle[CA,CF]$; $A$,
%            $A_1$, $B$ are collinear; $M$, $B$, $C$ are collinear; $MB = MC$; $D$, $B$, $C$ are collinear;
%            $DA \perp BC$. Non-degeneracy: $C$, $B$, $F$ are not collinear, $B$, $F$, $M$ are not collinear,
%            $A_1 \neq B$, \ldots (9 in all). Order and orientation: $CBA$ and $CAF$ have the same
%            orientation. Then $\frac{AB}{DM} = \frac{2}{1}$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0286_Example86.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 595.19 s (27 premises, 2026-11-25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 92.784 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 101.245 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 30.156 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 15.938 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 28.488 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 16.434 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 69.5 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   18 (   8 main;    9 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., sameOrientation, perpendicular,
%                                      not_collinear, not_equal, ratio = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point C 20 20; point B 90 20; line bc B C; med m B C; point A_1 80 60;
%            line ab A_1 B; intersec F ab m; bis ca B C F; intersec A ca ab; intersec M bc m; foot D A bc
%          : Translated automatically.
%          : Added: 2026-11-14 newly translated: extended (foot on / line perpendicular to a bisector, an
%            unused point coinciding with another one dropped, and the goal forms: cot = 0, products of signed
%            ratios, a constant times products of segments (squared distances), tangent addition as full
%            angles).
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 57 -> 27. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 2699.39 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 21 axioms used) 27 -> 22.
%          : 2026-11-25 the 5 premises removed by the ground cut restored (not_collinear(B,F,M), not_equal(C,D),
%            not_equal(A_1,F), not_equal(A_1,A), not_equal(A,D)): 27 premises, as in the version proved as a whole
%            on 2026-11-23; the cut version (22) was proved only with its own axioms.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 27 -> 23.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 16.
fof(gclc_thm_0286_example86,conjecture,
    ! [F,A_1,B,C,A,M,D] :
      ( ( collinear(F,A_1,B)
        & congruent(F,B,F,C)
        & fullAngle(C,B,C,A) = fullAngle(C,A,C,F)
        & sameOrientation(C,B,A,C,A,F)
        & collinear(A,A_1,B)
        & collinear(M,B,C)
        & congruent(M,B,M,C)
        & collinear(D,B,C)
        & perpendicular(D,A,B,C)
        & not_collinear(C,B,F)
        & not_collinear(B,F,M)
        & not_equal(A_1,B)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(A,D)
        & not_equal(M,D)
        & not_equal(C,A)
        & not_equal(C,F) )
     => ( ratio(length(A,B),length(D,M)) = r_2_1 ) ) ).
