%------------------------------------------------------------------------------
% File     : 7_Book_00EE_10_E072-10 (original name: 7_Book/00EE/10/E072-10.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/10/E072-10
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $B$, $C$, $A$ are collinear; $CD = CB$; $ED \perp DC$; $AE = AB$; $AF = AE$; $D$,
%            $F$, $E$ are collinear. Non-degeneracy: $B$, $E$, $F$ are not collinear, $A \neq B$, $B \neq D$,
%            \ldots (7 in all). Then $\angle[BE,BD] = \angle[BD,BF]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/10/E072-10.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 13.152 s, urr 10.582 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 2.234 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 2.278 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 12.743 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.147 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.096 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.159 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 67.5 s; tuned 24-strategy portfolio, 24 cores: 2.8 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   13 (   6 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, perpendicular, not_collinear, not_equal, fullAngle =
%                                      ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; CIRCLE A B; LINE A B; ON_LINE C A B; CIRCLE C B;
%            ON_CIRCLE D C B; LC_TANGENT E D C; ON_CIRCLE E A B; ON_CIRCLE F A E; ON_LINE F E D; LINE E B;
%            LINE F B; LINE D B
%          : JGEX goal: SHOW: EQANGLE E B D D B F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 all 16 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 16 -> 11.
fof(c_7_book_00ee_10_e072_10,conjecture,
    ! [B,C,A,D,E,F] :
      ( ( collinear(B,C,A)
        & congruent(C,D,C,B)
        & perpendicular(E,D,D,C)
        & congruent(A,E,A,B)
        & congruent(A,F,A,E)
        & collinear(D,F,E)
        & not_collinear(B,E,F)
        & not_equal(A,B)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(D,E)
        & not_equal(B,E)
        & not_equal(B,F) )
     => ( fullAngle(B,E,B,D) = fullAngle(B,D,B,F) ) ) ).
