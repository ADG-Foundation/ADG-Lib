%------------------------------------------------------------------------------
% File     : gclc_thm_0317_Example117 (original name: thm_0317_Example117.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 117 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $OB \perp AB$; $\angle[AB,AO] = \angle[AO,AX]$; $OP = OB$; $C$ is the foot of the
%            perpendicular from $O$ to $AX$; $D$ is the foot of the perpendicular from $P$ to $BC$; $E$ is the
%            foot of the perpendicular from $P$ to $AX$; $F$ is the foot of the perpendicular from $P$ to
%            $AB$. Non-degeneracy: $B$, $O$, $C$ are not collinear, $B$, $P$, $D$ are not collinear,
%            $A \neq X$, \ldots (13 in all). Then $\frac{PD}{PE} = \frac{PF}{PD}$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0317_Example117.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 630.878 s (33 premises, 2026-11-25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 132.838 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 139.099 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 78.96 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 19.654 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 46.094 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 46.640 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.7 s / 8.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 198.2 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   20 (   7 main;   13 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, fullAngle = ..., congruent, foot, not_collinear, not_equal,
%                                      ratio = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 20; point B 70 20; line ab A B; point X 60 70; line ac A X;
%            bis s B A X; perp b B ab; intersec O b s; foot C O ac; circle k O B; oncircle P O B; line bc B C;
%            foot F P ab; foot E P ac; foot D P bc
%          : Translated automatically.
%          : Added: 2026-11-14 GCLC's bis is the internal angle bisector; the full-angle equation alone also
%            fits the external one. sameOrientation(B,A,X,B,X,C) selects the internal bisector of angle ABC
%            for a point X on it, and points on one bisector are collinear (, 2026-11-14).
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 122 -> 33. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 266.895 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 39 axioms used) 33 -> 31.
%          : 2026-11-25 the 2 premises removed by the ground cut restored (not_equal(X,C), not_equal(C,D)): 33
%            premises, as in the version proved as a whole on 2026-11-23; the cut version (31) was proved only
%            with its own axioms.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 33 -> 31.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 31 -> 30.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 30 -> 19.
fof(gclc_thm_0317_example117,conjecture,
    ! [O,B,A,X,P,C,D,E,F] :
      ( ( perpendicular(O,B,A,B)
        & fullAngle(A,B,A,O) = fullAngle(A,O,A,X)
        & congruent(O,P,O,B)
        & foot(C,O,A,X)
        & foot(D,P,B,C)
        & foot(E,P,A,X)
        & foot(F,P,A,B)
        & not_collinear(B,O,C)
        & not_collinear(B,P,D)
        & not_equal(A,X)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(A,C)
        & not_equal(B,O)
        & not_equal(B,F)
        & not_equal(C,E)
        & not_equal(C,D)
        & not_equal(P,F)
        & not_equal(P,E)
        & not_equal(A,O) )
     => ( ratio(length(P,D),length(P,E)) = ratio(length(P,F),length(P,D)) ) ) ).
