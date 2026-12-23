%------------------------------------------------------------------------------
% File     : 7_Book_00EE_09_E067-6 (original name: 7_Book/00EE/09/E067-6.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/09/E067-6
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DB \perp BA$; $AC = AB$; $DC \perp CA$; $E$ is the midpoint of $BC$; $AF = AB$; $E$,
%            $G$, $F$ are collinear; $AG = AF$. Non-degeneracy: $B$, $C$, $D$ are not collinear, $D$, $F$, $G$
%            are not collinear, $A \neq B$, \ldots (9 in all). Order and orientation: $ABE$ and $AEC$ have the
%            same orientation; \ldots (2 in all). Then $\angle[FD,DE] = \angle[ED,DG]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/09/E067-6.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, 48-strategy portfolio (the 48 most frequent casc winners of 2026-12-03/04, in parallel, one core each), library c39e1b4, 600 s, 48-core server: 211.176 s (winner lrs+1011_1_sil=32000:sp=occurrence:sos=all:st=2.3:sd=14:ss=axioms:sgt=16).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4 with 7 constant facts moved to unused, 1000 s, 48-core server: 195.566 s (premise-cut version, final round of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 215.313 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 236.673 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.2 s / 1.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 23.8 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   18 (   7 main;    9 non-degeneracy;    2 order/orientation)
%            Predicates used         : perpendicular, congruent, midpoint, collinear, sameOrientation,
%                                      not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; CIRCLE A B; LC_TANGENT D B A; ON_CIRCLE C A B;
%            LC_TANGENT D C A; MIDPOINT E B C; ON_CIRCLE F A B; INTERSECTION_LC G F E A F
%          : JGEX goal: SHOW: EQANGLE F D D E E D D G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-25 proved in parts: all 55 steps of Newclid's proof proved by Vampire (2026-11-14 on a
%            laptop; failed ones again on 2026-11-24 on a 48-core server, 300 s; the last one, step 38, on
%            2026-11-25 on the same server, 1000 s: urr 118.8 s); as a whole not proved earlier on a laptop, not
%            yet tried on the 48-core server; moved from Unknown/newclid_proved_vampire_failed.
%          : 2026-12-04 moved from Unknown/vampire_proved_in_parts to Theorems: proved as a whole by the 48-strategy portfolio (Theorems policy since 2026-12-04: all conjectures proved by one approach, currently the portfolio).
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 71 -> 38.
%          : Premises: 2026-12-04 (final round) premises not used by the portfolio proof of the cut version removed: 38 -> 32.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 32 -> 16.
fof(c_7_book_00ee_09_e067_6,conjecture,
    ! [D,B,A,C,E,F,G] :
      ( ( perpendicular(D,B,B,A)
        & congruent(A,C,A,B)
        & perpendicular(D,C,C,A)
        & midpoint(E,B,C)
        & congruent(A,F,A,B)
        & collinear(E,G,F)
        & congruent(A,G,A,F)
        & sameOrientation(A,B,E,A,E,C)
        & sameOrientation(A,D,G,A,E,G)
        & not_collinear(B,C,D)
        & not_collinear(D,F,G)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(D,E)
        & not_equal(F,D)
        & not_equal(D,G) )
     => ( fullAngle(F,D,D,E) = fullAngle(E,D,D,G) ) ) ).
