%------------------------------------------------------------------------------
% File     : 7_Book_00EE_11_E077-40 (original name: 7_Book/00EE/11/E077-40.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/11/E077-40
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DB \perp BA$; $AC = AB$; $DC \perp CA$; $C$, $E$, $B$ are collinear; $EF \perp AE$;
%            $D$, $F$, $B$ are collinear; $F$, $G$, $E$ are collinear; $D$, $G$, $C$ are collinear.
%            Non-degeneracy: $A$, $C$, $G$ are not collinear, $E \neq B$, $F \neq B$, \ldots (14 in all). Then
%            $\angle[AF,FG] = \angle[FG,GA]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/11/E077-40.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 84.065 s, urr 698.092 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 7.952 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 7.944 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 7.209 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.528 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.520 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.476 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 31.7 s / 35.1 s; tuned 24-strategy portfolio, 24 cores: 8.7 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   22 (   8 main;   14 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, not_collinear, not_equal, fullAngle =
%                                      ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; CIRCLE A B; LC_TANGENT D B A; ON_CIRCLE C A B;
%            LC_TANGENT D C A; ON_LINE E B C; ON_TLINE E F A E; ON_LINE F B D; ON_LINE G E F; ON_LINE G C D
%          : JGEX goal: SHOW: EQANGLE A F F G F G G A
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-24 ground cut (Vampire with only the axioms of its proof): all 24 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 20.
fof(c_7_book_00ee_11_e077_40,conjecture,
    ! [D,B,A,C,E,F,G] :
      ( ( perpendicular(D,B,B,A)
        & congruent(A,C,A,B)
        & perpendicular(D,C,C,A)
        & collinear(C,E,B)
        & perpendicular(E,F,A,E)
        & collinear(D,F,B)
        & collinear(F,G,E)
        & collinear(D,G,C)
        & not_collinear(A,C,G)
        & not_equal(E,B)
        & not_equal(F,B)
        & not_equal(G,E)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(E,F)
        & not_equal(F,G)
        & not_equal(A,F)
        & not_equal(G,A) )
     => ( fullAngle(A,F,F,G) = fullAngle(F,G,G,A) ) ) ).
