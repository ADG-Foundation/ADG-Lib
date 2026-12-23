%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L017-11 (original name: 7_Book/LLL/L017-11.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L017-11
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA \perp BC$; $D$ is the foot of the perpendicular from $C$ to $AB$. Non-degeneracy:
%            $D \neq A$, $A \neq B$, $C \neq D$, \ldots (5 in all). Then $\angle[AC,AD] = \angle[CB,CD]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L017-11.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.18 s, urr 0.367 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.170 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.173 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.311 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.240 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.293 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.191 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.3 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            0.2 s / 0.2 s; 24 / 48 cores: 0.1 s / 0.2 s; tuned 24-strategy portfolio, 24 cores: 0.1 s.
% Syntax   : Number of points        :    4
%            Number of premises      :    7 (   2 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, foot, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D; ON_TLINE C A B C; FOOT D C A B
%          : JGEX goal: SHOW: EQANGLE C A D B C D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-14 premises not used in Vampire's proof (urr, 0.152 s) dropped: 11 -> 6
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 6 -> 5; proved
%            again with the full ADGlib (0.290 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 5 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_lll_l017_11,conjecture,
    ! [C,A,B,D] :
      ( ( perpendicular(C,A,B,C)
        & foot(D,C,A,B)
        & not_equal(D,A)
        & not_equal(A,B)
        & not_equal(C,D)
        & not_equal(C,A)
        & not_equal(B,C) )
     => ( fullAngle(A,C,A,D) = fullAngle(C,B,C,D) ) ) ).
