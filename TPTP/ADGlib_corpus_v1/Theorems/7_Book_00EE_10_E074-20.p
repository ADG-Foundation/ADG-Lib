%------------------------------------------------------------------------------
% File     : 7_Book_00EE_10_E074-20 (original name: 7_Book/00EE/10/E074-20.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/10/E074-20
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $B$, $D$, $A$ are collinear; $C$, $G$, $B$ are collinear; $E$ is the foot of the
%            perpendicular from $D$ to $BC$; $F$ is the foot of the perpendicular from $E$ to $AB$; $H$ is the
%            foot of the perpendicular from $G$ to $AB$; $I$ is the foot of the perpendicular from $H$ to
%            $BC$. Non-degeneracy: $D$, $G$, $H$ are not collinear, $E$, $H$, $I$ are not collinear,
%            $A \neq B$, \ldots (11 in all). Then $\angle[DG,DH] = \angle[FI,FD]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/10/E074-20.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 15.609 s, urr 133.46 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 9.953 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 5.139 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 5.262 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.727 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.604 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.564 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.1 s / 4.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 23.7 s; tuned 24-strategy portfolio, 24 cores: 10.2 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   17 (   6 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, foot, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; LINE A B; LINE B C; ON_LINE D A B; FOOT E D B C;
%            FOOT F E A B; ON_LINE G B C; FOOT H G A B; FOOT I H B C
%          : JGEX goal: SHOW: EQANGLE G D H I F D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 106 -> 29.
%            Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 29 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 29 -> 24.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 15.
fof(c_7_book_00ee_10_e074_20_needed_axioms,conjecture,
    ! [B,D,A,C,G,E,F,H,I] :
      ( ( collinear(B,D,A)
        & collinear(C,G,B)
        & foot(E,D,B,C)
        & foot(F,E,A,B)
        & foot(H,G,A,B)
        & foot(I,H,B,C)
        & not_collinear(D,G,H)
        & not_collinear(E,H,I)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(D,F)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(F,H)
        & not_equal(F,I)
        & not_equal(D,G)
        & not_equal(D,H) )
     => ( fullAngle(D,G,D,H) = fullAngle(F,I,F,D) ) ) ).
