%------------------------------------------------------------------------------
% File     : 1988_p4 (original name: 1988_p4, usamo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : USAMO 1988, Problem 4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $A1$ is the circumcenter of $BCI$; $B1$ is the circumcenter of $ACI$; $C1$ is the
%            circumcenter of $ABI$; $O$ is the circumcenter of $ABC$; $\angle[AB,BI] = \angle[BI,BC]$;
%            $\angle[AC,CI] = \angle[CI,BC]$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $I$
%            are not collinear, $B$, $C$, $I$ are not collinear, \ldots (11 in all). Then $O$ is the
%            circumcenter of $A1B1C1$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/usamo.txt, entry 1988_p4
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 41.473 s, urr 382.345 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 34.631 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 57.783 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 30.554 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 14.317 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 12.948 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 12.996 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.1 s / 3.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    8
%            Number of premises      :   17 (   6 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, fullAngle = ..., not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset usamo.txt: Collection of problems from the USAMO that were used to build
%            different benchmarks for Newclid.
%          : Newclid statement: a b c = triangle a b c; i = incenter i a b c; a1 = circle a1 i b c; b1 =
%            circle b1 i c a; c1 = circle c1 i a b; o = circle o a b c ? circle o a1 b1 c1
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the ADGlib restricted to the 120
%            most used axioms: 96 -> 35; proved again with the 120 most used ADGlib axioms (12.284 s). Cutting
%            premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 35 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 35 -> 12.
fof(c_1988_p4,conjecture,
    ! [A1,B,C,I,B1,A,C1,O] :
      ( ( circumcenter(A1,B,C,I)
        & circumcenter(B1,A,C,I)
        & circumcenter(C1,A,B,I)
        & circumcenter(O,A,B,C)
        & fullAngle(A,B,B,I) = fullAngle(B,I,B,C)
        & fullAngle(A,C,C,I) = fullAngle(C,I,B,C)
        & not_collinear(A,B,C)
        & not_collinear(A,B,I)
        & not_collinear(B,C,I)
        & not_collinear(O,A1,B1)
        & not_collinear(O,A1,C1)
        & not_collinear(A1,B1,C1)
        & not_equal(A,B)
        & not_equal(B,I)
        & not_equal(B,C)
        & not_equal(A,C)
        & not_equal(C,I) )
     => ( circumcenter(O,A1,B1,C1) ) ) ).
