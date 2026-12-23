%------------------------------------------------------------------------------
% File     : 7_Book_00EE_08_E061-65 (original name: 7_Book/00EE/08/E061-65.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/08/E061-65
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[DC,DE] = 15^\circ$; $\angle[CD,CE] = 165^\circ$. Non-degeneracy: $D \neq C$,
%            $D \neq E$, $C \neq E$. Then $\angle[ED,DC] = \angle[DC,CE]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/08/E061-65.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.269 s, urr 0.249 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.183 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.127 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.242 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.242 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.243 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.242 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.3 s / 0.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            0.2 s / 0.2 s; 24 / 48 cores: 0.1 s / 0.1 s; tuned 24-strategy portfolio, 24 cores: 0.1 s.
% Syntax   : Number of points        :    3
%            Number of premises      :    5 (   2 main;    3 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; SQUARE A B C D; S_ANGLE C D E 15; S_ANGLE D C E 15;
%            SYM F E A C
%          : JGEX goal: SHOW: EQANGLE E D D C D C C E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 2 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

fof(c_7_book_00ee_08_e061_65,conjecture,
    ! [D,C,E] :
      ( ( fullAngle(D,C,D,E) = deg_15
        & fullAngle(C,D,C,E) = deg_165
        & not_equal(D,C)
        & not_equal(D,E)
        & not_equal(C,E) )
     => ( fullAngle(E,D,D,C) = fullAngle(D,C,C,E) ) ) ).
