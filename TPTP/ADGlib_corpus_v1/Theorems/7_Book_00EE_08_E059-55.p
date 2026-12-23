%------------------------------------------------------------------------------
% File     : 7_Book_00EE_08_E059-55 (original name: 7_Book/00EE/08/E059-55.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/08/E059-55
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DB \perp BA$; $AE = AB$; $E$, $F$, $D$ are collinear; $AF = AB$;
%            $\angle[BF,BG] = \angle[BG,BE]$; $E$, $G$, $D$ are collinear. Non-degeneracy: $B$, $D$, $G$ are
%            not collinear, $B$, $E$, $F$ are not collinear, $A \neq B$, \ldots (8 in all). Then $DB = DG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/08/E059-55.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 20.144 s, urr 88.231 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 5.556 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 2.284 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 7.763 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.767 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.105 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.154 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 55.7 s / 33.9 s; tuned 24-strategy portfolio, 24 cores: 4.2 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   14 (   6 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, fullAngle = ..., not_collinear,
%                                      not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; CIRCLE A B; LC_TANGENT D B A; ON_CIRCLE C A B;
%            LC_TANGENT D C A; ON_CIRCLE E A B; LINE D E; ON_LINE F D E; ON_CIRCLE F A B; LINE B F; LINE B E;
%            ANGLE_BISECTOR G F B E; ON_LINE G D E
%          : JGEX goal: SHOW: EQDISTANCE D B D G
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

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 16 -> 10.
fof(c_7_book_00ee_08_e059_55,conjecture,
    ! [D,B,A,E,F,G] :
      ( ( perpendicular(D,B,B,A)
        & congruent(A,E,A,B)
        & collinear(E,F,D)
        & congruent(A,F,A,B)
        & fullAngle(B,F,B,G) = fullAngle(B,G,B,E)
        & collinear(E,G,D)
        & not_collinear(B,D,G)
        & not_collinear(B,E,F)
        & not_equal(A,B)
        & not_equal(D,E)
        & not_equal(D,B)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(B,E) )
     => ( congruent(D,B,D,G) ) ) ).
