%------------------------------------------------------------------------------
% File     : Other_Auxiliary_aux2_pnn (original name: Other/Auxiliary/aux2/pnn.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/Auxiliary/aux2/pnn
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the midpoint of $AB$; $E$ is the midpoint of $CA$; $D$, $F$, $C$ are
%            collinear; $E$, $F$, $B$ are collinear; $F$, $G$, $A$ are collinear; $C$, $G$, $B$ are collinear;
%            $F$, $H$, $A$ are collinear; $E$, $H$, $D$ are collinear. Non-degeneracy: $A \neq F$. Order and
%            orientation: $ABC$ and $ADE$ have the same orientation; \ldots (4 in all). Then $G$ is the
%            midpoint of $BC$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/Auxiliary/aux2/pnn.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 580.63 s (2026-11-25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 32.037 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 32.66 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 18.646 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 7.564 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.761 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.653 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.1 s / 2.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 36.8 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   13 (   8 main;    1 non-degeneracy;    4 order/orientation)
%            Predicates used         : midpoint, collinear, sameOrientation, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; TRIANGLE A B C; MIDPOINT D A B; MIDPOINT E C A;
%            LINE C D; LINE B E; ON_LINE F C D; ON_LINE F B E; LINE A F; ON_LINE G A F; ON_LINE G B C;
%            LINE E D; ON_LINE H A F; ON_LINE H D E
%          : JGEX goal: SHOW: MIDPOINT G B C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-25 proved in parts: all 41 steps of Newclid's proof proved by Vampire (2026-11-14 on a
%            laptop, the failed ones again on 2026-11-24 on a 48-core server, 300 s); not yet tried as a whole;
%            moved from Unknown/newclid_proved_vampire_failed.
%          : 2026-11-25 proved as a whole (Vampire casc, 48 cores, full library, 580.63 s on a 48-core server);
%            ground premise cut: all 36 premises used; moved from Unknown/vampire_proved_in_parts.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 36 -> 35.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 35 -> 13.
fof(other_auxiliary_aux2_pnn,conjecture,
    ! [D,A,B,E,C,F,G,H] :
      ( ( midpoint(D,A,B)
        & midpoint(E,C,A)
        & collinear(D,F,C)
        & collinear(E,F,B)
        & collinear(F,G,A)
        & collinear(C,G,B)
        & collinear(F,H,A)
        & collinear(E,H,D)
        & sameOrientation(A,B,C,A,D,E)
        & sameOrientation(A,C,G,A,E,H)
        & sameOrientation(B,C,F,D,F,E)
        & sameOrientation(B,F,G,E,F,H)
        & not_equal(A,F) )
     => ( midpoint(G,B,C) ) ) ).
