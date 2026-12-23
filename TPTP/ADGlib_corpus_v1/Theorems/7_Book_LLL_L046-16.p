%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L046-16 (original name: 7_Book/LLL/L046-16.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L046-16
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $B$, $C$, $A$ are collinear; $DC = AC$; $DA = AC$; $\angle[BE,BA] = \angle[CD,CA]$;
%            $\angle[CE,CA] = \angle[AD,AB]$; $D$, $F$, $C$ are collinear; $E$, $F$, $A$ are collinear; $D$,
%            $G$, $B$ are collinear; $E$, $G$, $C$ are collinear. Non-degeneracy: $C \neq E$, $B \neq E$,
%            $B \neq A$, \ldots (6 in all). Order and orientation: $ABE$ and $ACF$ have the same orientation;
%            \ldots (2 in all). Then $CF = CG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L046-16.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 31.076 s, urr 8.201 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 14.173 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 14.364 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 16.072 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.275 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.325 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.268 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 31.1 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   17 (   9 main;    6 non-degeneracy;    2 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., sameOrientation, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; ON_LINE C A B; EQDISTANCE D C A C; EQDISTANCE D A A C;
%            ON_ALINE E B A D C A; ON_ALINE E C A D A B; ON_LINE F C D; ON_LINE F A E; ON_LINE G B D;
%            ON_LINE G C E
%          : JGEX goal: SHOW: EQDISTANCE C F C G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 29 premises used.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 13 -> 12.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 29 -> 13.
fof(c_7_book_lll_l046_16,conjecture,
    ! [B,C,A,D,E,F,G] :
      ( ( collinear(B,C,A)
        & congruent(D,C,A,C)
        & congruent(D,A,A,C)
        & fullAngle(B,E,B,A) = fullAngle(C,D,C,A)
        & fullAngle(C,E,C,A) = fullAngle(A,D,A,B)
        & collinear(D,F,C)
        & collinear(E,F,A)
        & collinear(D,G,B)
        & collinear(E,G,C)
        & sameOrientation(A,B,E,A,C,F)
        & sameOrientation(A,B,D,B,G,C)
        & not_equal(C,E)
        & not_equal(B,E)
        & not_equal(B,A)
        & not_equal(C,D)
        & not_equal(C,A)
        & not_equal(A,D) )
     => ( congruent(C,F,C,G) ) ) ).
