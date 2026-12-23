%------------------------------------------------------------------------------
% File     : not_always_good (original name: not_always_good, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Not always good
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $BO = MO$; $NO = BO$; $\angle[MO,OR] = \angle[OR,NO]$. Non-degeneracy: $M \neq N$,
%            $M \neq O$, $O \neq R$, \ldots (5 in all). Then $MN \perp OR$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry not_always_good
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.554 s, urr 27.983 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.895 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.771 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.811 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.547 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.598 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.486 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            92.8 s / 97.0 s; 24 / 48 cores: 4.2 s / 1.8 s; tuned 24-strategy portfolio, 24 cores: 0.3 s.
% Syntax   : Number of points        :    5
%            Number of premises      :    8 (   3 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, fullAngle = ..., not_equal, not_parallel, perpendicular
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: a b c = triangle a b c; o = free o; m = on_circle m o b, on_line m a b; n =
%            on_circle n o b, on_line n a c; r = angle_bisector r b a c, angle_bisector r m o n ? perp n m o r
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Diagram: 2026-11-16 added as a premise: not_parallel(M,N,O,R). WITHOUT IT THE CONJECTURE IS NOT
%            VALID: the full-angle premise fixes OR (bisector at O) only up to 90 degrees (internal or
%            external bisector); with the external bisector OR is parallel to MN. It holds in Newclid's
%            diagram (its AR halving step concludes the goal's perpendicular/parallel); not derived by Vampire
%            from the premises (urr, casc, sine 30 s).
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 62 -> 8. Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 8 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 8 -> 7.
fof(not_always_good,conjecture,
    ! [M,B,N,O,R] :
      ( ( congruent(B,O,M,O)
        & congruent(N,O,B,O)
        & fullAngle(M,O,O,R) = fullAngle(O,R,N,O)
        & not_equal(M,N)
        & not_equal(M,O)
        & not_equal(O,R)
        & not_parallel(M,N,O,R)
        & not_equal(N,O) )
     => ( perpendicular(M,N,O,R) ) ) ).
