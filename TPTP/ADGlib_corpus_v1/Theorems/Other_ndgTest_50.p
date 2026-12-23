%------------------------------------------------------------------------------
% File     : Other_ndgTest_50 (original name: Other/ndgTest/50.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/ndgTest/50
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$, $M$, $A$ are collinear; $BM \perp CA$; $O$ is the circumcenter of $ACB$; $M$,
%            $D$, $B$ are collinear; $OD = OB$; $P$ is the midpoint of $BA$; $R$ is the midpoint of $DC$.
%            Non-degeneracy: $A$, $C$, $B$ are not collinear, $M \neq A$, $D \neq B$, \ldots (10 in all). Then
%            $PO \parallel MR$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/ndgTest/50.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 9.396 s, urr 33.566 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 18.017 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 27.95 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 14.665 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 10.641 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.422 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.513 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 1.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 119.4 s / 112.3 s; tuned 24-strategy portfolio, 24 cores: 14.5 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   17 (   7 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, perpendicular, circumcenter, congruent, midpoint, not_collinear,
%                                      not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A C M B O D P R J; ON_LINE M A C; ON_TLINE B M C A; CIRCLE O A C B;
%            INTERSECTION_LC D B M O B; MIDPOINT P B A; MIDPOINT R D C; INTERSECTION_LL J M O P R
%          : JGEX goal: SHOW: PARALLEL P O M R
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 126 -> 26. Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 26 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 26 -> 25.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 25 -> 16.
fof(other_ndgtest_50,conjecture,
    ! [C,M,A,B,O,D,P,R] :
      ( ( collinear(C,M,A)
        & perpendicular(B,M,C,A)
        & circumcenter(O,A,C,B)
        & collinear(M,D,B)
        & congruent(O,D,O,B)
        & midpoint(P,B,A)
        & midpoint(R,D,C)
        & not_collinear(A,C,B)
        & not_equal(M,A)
        & not_equal(D,B)
        & not_equal(A,C)
        & not_equal(A,P)
        & not_equal(C,M)
        & not_equal(M,B)
        & not_equal(M,D)
        & not_equal(O,P)
        & not_equal(M,R) )
     => ( parallel(P,O,M,R) ) ) ).
