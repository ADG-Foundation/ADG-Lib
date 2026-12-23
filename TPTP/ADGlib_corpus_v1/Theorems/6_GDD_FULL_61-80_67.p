%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_61-80_67 (original name: 6_GDD_FULL/61-80/67.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/61-80/67
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $BIC \perp BI$; $CIB \perp CI$; $I$, $IC$, $C$ are collinear; $I$, $IB$, $B$ are
%            collinear; $A$ is the midpoint of $IBIC$; $O$ is the circumcenter of $BIC$. Non-degeneracy: $B$,
%            $C$, $I$ are not collinear, $B$, $C$, $IB$ are not collinear, $IC \neq C$, \ldots (9 in all).
%            Then $AB \perp BO$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/61-80/67.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 35.718 s, urr 18.851 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.544 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 4.583 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 9.463 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.279 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.727 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.901 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.5 s / 1.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 11.6 s / 7.9 s; tuned 24-strategy portfolio, 24 cores: 3.7 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   15 (   6 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, collinear, midpoint, circumcenter, not_collinear,
%                                      not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT M B C I Ic Ib A O; TRIANGLE M B C; INCENTER I M B C; LINE B I;
%            LINE I C; ON_TLINE B Ic B I; ON_TLINE C Ib C I; ON_LINE Ic C I; ON_LINE Ib B I; MIDPOINT A Ib Ic;
%            LINE Ic Ib; CIRCUMCENTER O B I C; LINE O B; LINE B A
%          : JGEX goal: SHOW: PERPENDICULAR A B B O
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 89 -> 20. Cutting premises makes the conjecture stronger.
%          : 2026-11-18: premises cut from 20 to 18, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 18 -> 17.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 17 -> 13.
fof(c_6_gdd_full_61_80_67_needed_axioms,conjecture,
    ! [B,I,C,IC,IB,A,O] :
      ( ( perpendicular(B,IC,B,I)
        & perpendicular(C,IB,C,I)
        & collinear(I,IC,C)
        & collinear(I,IB,B)
        & midpoint(A,IB,IC)
        & circumcenter(O,B,I,C)
        & not_collinear(B,C,I)
        & not_collinear(B,C,IB)
        & not_equal(IC,C)
        & not_equal(B,I)
        & not_equal(B,IC)
        & not_equal(B,A)
        & not_equal(C,I)
        & not_equal(C,IB)
        & not_equal(B,O) )
     => ( perpendicular(A,B,B,O) ) ) ).
