%------------------------------------------------------------------------------
% File     : 7_Book_00EE_11_E078-41 (original name: 7_Book/00EE/11/E078-41.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/11/E078-41
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC \perp AB$; $BD \perp AB$; $C$, $E$, $B$ are collinear; $D$, $E$, $A$ are
%            collinear; $F$ is the foot of the perpendicular from $E$ to $AB$. Non-degeneracy: $A$, $C$, $E$
%            are not collinear, $A \neq B$, $A \neq C$, \ldots (8 in all). Order and orientation: $ACF$ and
%            $BFD$ have the same orientation. Then $\angle[FC,FE] = \angle[FE,FD]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/11/E078-41.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 368.821 s (2026-11-26).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 158.398 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 193.247 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 333.152 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 115.435 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 133.430 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 103.734 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 43.2 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   14 (   5 main;    8 non-degeneracy;    1 order/orientation)
%            Predicates used         : perpendicular, collinear, sameOrientation, foot, not_collinear,
%                                      not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; LINE A B; ON_TLINE A C A B; ON_TLINE B D A B; LINE C B;
%            LINE A D; ON_LINE E B C; ON_LINE E A D; FOOT F E A B; LINE C F; LINE F D
%          : JGEX goal: SHOW: EQANGLE C F E E F D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-25 proved in parts: all 18 steps of Newclid's proof proved by Vampire (2026-11-14 on a
%            laptop; failed ones again on 2026-11-24 on a 48-core server, 300 s; the last one, step 13, on
%            2026-11-25 on the same server, 1000 s: casc 135.2 s); as a whole not proved earlier on a laptop, not
%            yet tried on the 48-core server; moved from Unknown/newclid_proved_vampire_failed.
%          : 2026-11-26 premises: ground cut with the needed axioms (points as constants, each premise a
%            hypothesis) 40 -> 23; the cut conjecture proved as a whole with the full library (casc, 48-core
%            server, 368.821 s); moved from Unknown/vampire_proved_in_parts.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 23 -> 22.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 22 -> 12.
fof(c_7_book_00ee_11_e078_41,conjecture,
    ! [A,C,B,D,E,F] :
      ( ( perpendicular(A,C,A,B)
        & perpendicular(B,D,A,B)
        & collinear(C,E,B)
        & collinear(D,E,A)
        & sameOrientation(A,C,F,B,F,D)
        & foot(F,E,A,B)
        & not_collinear(A,C,E)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,D)
        & not_equal(D,E)
        & not_equal(E,F)
        & not_equal(F,C)
        & not_equal(F,D) )
     => ( fullAngle(F,C,F,E) = fullAngle(F,E,F,D) ) ) ).
