%------------------------------------------------------------------------------
% File     : 7_Book_00EE_10_E074-23 (original name: 7_Book/00EE/10/E074-23.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/10/E074-23
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DA \perp BC$; $E$ is the circumcenter of $BAC$; $\angle[AB,AF] = \angle[AF,AC]$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $D \neq A$, $B \neq C$, \ldots (7 in all). Then
%            $\angle[EA,AF] = \angle[FA,AD]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/10/E074-23.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.163 s, urr 0.689 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.535 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.309 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.235 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.341 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.342 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.395 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            5.2 s / 5.2 s; 24 / 48 cores: 0.2 s / 0.1 s; tuned 24-strategy portfolio, 24 cores: 0.2 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   10 (   3 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, circumcenter, fullAngle = ..., not_collinear,
%                                      not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; TRIANGLE A B C; FOOT D A B C; CIRCUMCENTER E B A C;
%            ANGLE_BISECTOR F B A C; ON_CIRCLE F E A
%          : JGEX goal: SHOW: EQANGLE E A A F F A A D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 2 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 all 5 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 5 -> 4.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

fof(c_7_book_00ee_10_e074_23,conjecture,
    ! [D,A,B,C,E,F] :
      ( ( perpendicular(D,A,B,C)
         & circumcenter(E,B,A,C)
         & fullAngle(A,B,A,F) = fullAngle(A,F,A,C)
         & not_collinear(A,B,C)

          & not_equal(D,A)
          & not_equal(B,C)
          & not_equal(A,B)
          & not_equal(A,F)
          & not_equal(A,C)
          & not_equal(E,A)        )
     => ( fullAngle(E,A,A,F) = fullAngle(F,A,A,D) ) ) ).
