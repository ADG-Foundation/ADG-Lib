%------------------------------------------------------------------------------
% File     : 7_Book_00EE_04_E051-8 (original name: 7_Book/00EE/04/E051-8.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/04/E051-8
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[CA,CD] = \angle[CD,CB]$; $B$, $D$, $A$ are collinear; $DE \parallel BC$; $C$,
%            $E$, $A$ are collinear; $EF \parallel AB$; $C$, $F$, $B$ are collinear. Non-degeneracy: $C$, $D$,
%            $E$ are not collinear, $A \neq B$, $A \neq C$, \ldots (7 in all). Order and orientation: $BDE$
%            and $BEF$ have the same orientation. Then $CE = FB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/04/E051-8.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 23.222 s, urr 4.153 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 10.933 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 4.476 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 2.981 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.503 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.329 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.279 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 5.8 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   14 (   6 main;    7 non-degeneracy;    1 order/orientation)
%            Predicates used         : fullAngle = ..., collinear, parallel, sameOrientation, not_collinear,
%                                      not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; TRIANGLE A B C; ANGLE_BISECTOR D A C B; ON_LINE D A B;
%            ON_PLINE D E B C; ON_LINE E A C; ON_PLINE E F A B; ON_LINE F B C
%          : JGEX goal: SHOW: EQDISTANCE C E F B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 19 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 all 20 premises are used by Vampire's proof with the full ADGlib.
%          : Rerun: 2026-11-17 all 20 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 13.
fof(c_7_book_00ee_04_e051_8,conjecture,
    ! [C,A,D,B,E,F] :
      ( ( fullAngle(C,A,C,D) = fullAngle(C,D,C,B)
        & collinear(B,D,A)
        & parallel(D,E,B,C)
        & collinear(C,E,A)
        & parallel(E,F,A,B)
        & collinear(C,F,B)
        & sameOrientation(B,D,E,B,E,F)
        & not_collinear(C,D,E)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(D,E)
        & not_equal(E,F)
        & not_equal(C,D) )
     => ( congruent(C,E,F,B) ) ) ).
