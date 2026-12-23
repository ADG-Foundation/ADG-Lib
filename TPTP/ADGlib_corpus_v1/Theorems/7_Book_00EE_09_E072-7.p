%------------------------------------------------------------------------------
% File     : 7_Book_00EE_09_E072-7 (original name: 7_Book/00EE/09/E072-7.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/09/E072-7
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[BC,BD] = \angle[BD,BA]$; $\angle[CA,CD] = \angle[CD,CB]$; $D$, $E$, $A$ are
%            collinear; $F$ is the foot of the perpendicular from $D$ to $BC$. Non-degeneracy: $A$, $B$, $C$
%            are not collinear, $A \neq D$, $B \neq C$, \ldots (9 in all). Then
%            $\angle[DB,DE] = \angle[DF,DC]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/09/E072-7.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 8.378 s, urr 2.374 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.937 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.26 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.166 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.895 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.801 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.902 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            22.8 s / 22.7 s; 24 / 48 cores: 7.3 s / 1.1 s; tuned 24-strategy portfolio, 24 cores: 0.5 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   13 (   4 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., collinear, foot, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; TRIANGLE A B C; ANGLE_BISECTOR D C B A;
%            ANGLE_BISECTOR D A C B; LINE A D; ON_LINE E A D; ON_LINE E B C; FOOT F D B C; FOOT G D A B;
%            FOOT H D A C
%          : JGEX goal: SHOW: EQANGLE B D E F D C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 69 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 all 15 premises are used by Vampire's proof with the full ADGlib.
%          : Rerun: 2026-11-17 all 15 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 15 -> 13.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 13 -> 12.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 12 -> 11.
fof(c_7_book_00ee_09_e072_7,conjecture,
    ! [B,C,D,A,E,F] :
      ( ( fullAngle(B,C,B,D) = fullAngle(B,D,B,A)
        & fullAngle(C,A,C,D) = fullAngle(C,D,C,B)
        & collinear(D,E,A)
        & foot(F,D,B,C)
        & not_collinear(A,B,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(B,A)
        & not_equal(C,A) )
     => ( fullAngle(D,B,D,E) = fullAngle(D,F,D,C) ) ) ).
