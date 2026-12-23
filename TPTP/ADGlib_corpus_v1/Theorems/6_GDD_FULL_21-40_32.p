%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_21-40_32 (original name: 6_GDD_FULL/21-40/32.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/21-40/32
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $BCR$; $OS = OB$; $R$, $A$, $B$ are collinear; $S$, $A$,
%            $C$ are collinear; $MA \perp RS$; $NA \perp BC$. Non-degeneracy: $B$, $C$, $R$ are not collinear,
%            $A \neq B$, $A \neq C$, \ldots (8 in all). Then $\angle[AB,AM] = \angle[AN,AC]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/21-40/32.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.505 s, urr 31.758 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.270 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.59 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.274 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.496 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.445 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.393 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            115.5 s / 122.9 s; 24 / 48 cores: 15.1 s / 7.3 s; tuned 24-strategy portfolio, 24 cores: 1.6 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   14 (   6 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, collinear, perpendicular, not_collinear, not_equal,
%                                      fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT B C R O S A M N; CIRCLE O B C R; ON_CIRCLE S O B; LINE B R; LINE S C;
%            ON_LINE A B R; ON_LINE A C S; LINE R S; LINE B C; FOOT M A R S; FOOT N A B C
%          : JGEX goal: SHOW: EQANGLE B A M N A C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 3 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 premises cut 15 -> 13.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 13 -> 11.
fof(c_6_gdd_full_21_40_32,conjecture,
    ! [O,B,C,R,S,A,M,N] :
      ( ( circumcenter(O,B,C,R)
        & congruent(O,S,O,B)
        & collinear(R,A,B)
        & collinear(S,A,C)
        & perpendicular(M,A,R,S)
        & perpendicular(N,A,B,C)
        & not_collinear(B,C,R)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(C,S)
        & not_equal(R,S)
        & not_equal(M,A)
        & not_equal(N,A)
        & not_equal(B,C) )
     => ( fullAngle(A,B,A,M) = fullAngle(A,N,A,C) ) ) ).
