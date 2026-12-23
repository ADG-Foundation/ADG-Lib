%------------------------------------------------------------------------------
% File     : 7_Book_00EE_11_E077-38 (original name: 7_Book/00EE/11/E077-38.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/11/E077-38
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the circumcenter of $ABC$; $EB \perp BD$; $\angle[BE,BF] = \angle[BF,BC]$;
%            $DF = DA$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A \neq F$, $B \neq D$, \ldots (8 in
%            all). Then $\angle[BA,AF] = \angle[FA,AC]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/11/E077-38.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.979 s, urr 81.901 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.673 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.811 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.756 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.382 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.392 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.496 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            109.8 s / 5.3 s; 24 / 48 cores: 7.5 s / 3.4 s; tuned 24-strategy portfolio, 24 cores: 1.4 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   12 (   4 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, perpendicular, fullAngle = ..., congruent, not_collinear,
%                                      not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; CIRCUMCENTER D A B C; LC_TANGENT E B D;
%            ANGLE_BISECTOR F E B C; ON_CIRCLE F D A; FOOT G F B C; FOOT H F B E
%          : JGEX goal: SHOW: EQANGLE B A A F F A A C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 premises cut 12 -> 11.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 11 -> 9.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 9 -> 8.
fof(c_7_book_00ee_11_e077_38,conjecture,
    ! [D,A,B,C,E,F] :
      ( ( circumcenter(D,A,B,C)
        & perpendicular(E,B,B,D)
        & fullAngle(B,E,B,F) = fullAngle(B,F,B,C)
        & congruent(D,F,D,A)
        & not_collinear(A,B,C)
        & not_equal(A,F)
        & not_equal(B,D)
        & not_equal(B,F)
        & not_equal(E,B)
        & not_equal(B,C)
        & not_equal(B,A)
        & not_equal(A,C) )
     => ( fullAngle(B,A,A,F) = fullAngle(F,A,A,C) ) ) ).
