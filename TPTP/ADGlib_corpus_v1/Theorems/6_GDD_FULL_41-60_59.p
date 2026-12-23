%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_41-60_59 (original name: 6_GDD_FULL/41-60/59.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/41-60/59
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $M$ is the midpoint of $BA$; $M$, $N$, $O$ are
%            collinear; $ON = OA$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A \neq M$, $C \neq N$,
%            \ldots (6 in all). Then $\angle[CA,CN] = \angle[CN,CB]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/41-60/59.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 24.003 s, urr 99.198 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.525 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.487 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 24.211 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.073 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.968 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.025 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.4 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 12.9 s / 6.0 s; tuned 24-strategy portfolio, 24 cores: 4.0 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   10 (   4 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, midpoint, collinear, congruent, not_collinear, not_equal,
%                                      fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O M N; CIRCLE O A B C; TRIANGLE A B C; MIDPOINT M B A; LINE O M;
%            ON_LINE N O M; ON_CIRCLE N O A; LINE N C
%          : JGEX goal: SHOW: EQANGLE A C N N C B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameOrientation(A,C,O,A,C,O),
%            not_collinear(A,B,O), sameOrientation(B,C,O,B,C,O), sameOrientation(C,N,O,C,N,O)
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 19 -> 14. Cutting
%            premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 14 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 14 -> 8.
fof(c_6_gdd_full_41_60_59_needed_axioms,conjecture,
    ! [O,A,B,C,M,N] :
      ( ( circumcenter(O,A,B,C)
        & midpoint(M,B,A)
        & collinear(M,N,O)
        & congruent(O,N,O,A)
        & not_collinear(A,B,C)
        & not_equal(A,M)
        & not_equal(C,N)
        & not_equal(O,M)
        & not_equal(C,A)
        & not_equal(C,B) )
     => ( fullAngle(C,A,C,N) = fullAngle(C,N,C,B) ) ) ).
