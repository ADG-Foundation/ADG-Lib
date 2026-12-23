%------------------------------------------------------------------------------
% File     : Other_unsolved_E073-17 (original name: Other/unsolved/E073-17.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/unsolved/E073-17
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $PA \perp AO$; $C$, $P$, $B$ are collinear;
%            $PD = PA$; $D$, $E$, $B$ are collinear; $OE = OB$; $D$, $F$, $C$ are collinear; $OF = OC$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $C$, $P$ are not collinear, $E \neq B$,
%            \ldots (8 in all). Order and orientation: $BDP$ and $CDP$ have the same orientation. Then
%            $EF \parallel PD$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/unsolved/E073-17.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 21.455 s, urr 46.915 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 13.771 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 17.499 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 49.019 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 85.175 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 71.246 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 64.141 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.3 s / 2.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 6.3 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   17 (   8 main;    8 non-degeneracy;    1 order/orientation)
%            Predicates used         : circumcenter, perpendicular, collinear, congruent, sameOrientation,
%                                      not_collinear, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O P D E F; CIRCUMCENTER O A B C; LC_TANGENT P A O; ON_LINE P B C;
%            EQDISTANCE P D P A; INTERSECTION_LC E B D O B; INTERSECTION_LC F C D O C
%          : JGEX goal: SHOW: PARALLEL E F P D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 98 -> 33; proved
%            again with the full ADGlib (34.384 s). Cutting premises makes the conjecture stronger.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 33 -> 31.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 31 -> 30.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 30 -> 29.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 17 -> 16.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 29 -> 17.
fof(other_unsolved_e073_17,conjecture,
    ! [O,A,B,C,P,D,E,F] :
      ( ( circumcenter(O,A,B,C)
        & perpendicular(P,A,A,O)
        & collinear(C,P,B)
        & congruent(P,D,P,A)
        & collinear(D,E,B)
        & congruent(O,E,O,B)
        & collinear(D,F,C)
        & congruent(O,F,O,C)
        & sameOrientation(B,D,P,C,D,P)
        & not_collinear(A,B,C)
        & not_collinear(A,C,P)
        & not_equal(E,B)
        & not_equal(F,C)
        & not_equal(A,O)
        & not_equal(A,P)
        & not_equal(E,F)
        & not_equal(P,D) )
     => ( parallel(E,F,P,D) ) ) ).
