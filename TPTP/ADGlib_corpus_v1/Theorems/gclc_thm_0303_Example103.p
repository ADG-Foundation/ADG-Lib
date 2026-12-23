%------------------------------------------------------------------------------
% File     : gclc_thm_0303_Example103 (original name: thm_0303_Example103.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 103 from [Cho88] (part 1 of 2)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_area_method.ax, ADGlib_constants.ax).
% English  : Assume that $CD \parallel AB$; $H$, $A$, $D$ are collinear; $EH \parallel AB$; $E$, $B$, $C$ are
%            collinear; $G$, $C$, $A$ are collinear; $GH \parallel AB$; $F$, $B$, $D$ are collinear;
%            $FH \parallel AB$. Non-degeneracy: $A$, $H$, $G$ are not collinear, $D$, $H$, $F$ are not
%            collinear, $C$, $E$, $G$ are not collinear, \ldots (14 in all). Then
%            $\mathit{signedRatio(H,G,F,E)} = 1$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0303_Example103.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 148.346 s, urr memory limit (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.110 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 6.717 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.772 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4 with 7 constant facts moved to unused, 1000 s, 48-core server: 3.355 s (premise-cut version, final round of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.964 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.183 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.8 s / 3.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 194.0 s; tuned 24-strategy portfolio, 24 cores: 12.3 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   22 (   8 main;   14 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, collinear, not_collinear, not_equal, signedRatio = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 20; point B 90 20; point D 45 90; line a A B; parallel cd D a;
%            online C cd; online H A D; parallel h H a; line b B C; intersec E h b; line d B D; line c C A;
%            intersec G c h; intersec F d h
%          : Translated automatically.
%          : Part: 1 of 2: the goal of thm_0303_Example103 split into single atoms
%          : Goal: 2026-11-14 GCLC's goal with signed ratios (signedRatio, negate) or harmonic, faithful and
%            a single atom.
%          : 2026-11-23 proved in parts (the steps of a hand-reconstructed area-method proof) and as a whole with
%            only the needed axioms (see _needed_axioms); not proved with ADGlib + ADGlib_area_method (casc, 600
%            s); moved from Unknown/gclc; premises cut via the step proofs: 84 -> 30.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 91.622 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 20 axioms used) 30 -> 30.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 30 -> 28.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 28 -> 25.
%          : Premises: 2026-12-04 (final round) premises not used by the portfolio proof of the cut version removed: 25 -> 22.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
fof(gclc_thm_0303_example103,conjecture,
    ! [C,D,A,B,H,E,G,F] :
      ( ( parallel(C,D,A,B)
           & collinear(H,A,D)
           & parallel(E,H,A,B)
           & collinear(E,B,C)
           & collinear(G,C,A)
           & parallel(G,H,A,B)
           & collinear(F,B,D)
           & parallel(F,H,A,B)
           & not_collinear(A,H,G)
           & not_collinear(D,H,F)
           & not_collinear(C,E,G)
           & not_equal(A,D)
           & not_equal(B,C)
           & not_equal(C,A)
           & not_equal(B,D)
           & not_equal(A,B)
           & not_equal(D,C)
           & not_equal(H,E)
           & not_equal(H,G)
           & not_equal(H,F)
           & not_equal(E,G)
           & not_equal(E,F) )
     => ( signedRatio(H,G,F,E) = one ) ) ).
