%------------------------------------------------------------------------------
% File     : gclc_thm_0010_Ceva (original name: thm_0010_Ceva.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Ceva's theorem
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_area_method.ax, ADGlib_constants.ax).
% English  : Assume that $D$, $B$, $C$ are collinear; $D$, $P$, $A$ are collinear; $E$, $A$, $C$ are
%            collinear; $E$, $P$, $B$ are collinear; $F$, $A$, $B$ are collinear; $F$, $P$, $C$ are collinear.
%            Non-degeneracy: $A$, $B$, $P$ are not collinear, $A$, $C$, $P$ are not collinear, $B$, $C$, $P$
%            are not collinear, \ldots (9 in all). Then
%            $\mathit{times(times(signedRatio(A,F,F,B),signedRatio(B,D,D,C)),signedRatio(C,E,E,A))} = 1$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0010_Ceva.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 176.766 s, urr memory limit (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 timeout (1000 s).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.5 s / 1.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 16.3 s / 10.4 s; tuned 24-strategy portfolio, 24 cores: 2.8 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   15 (   6 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, not_collinear, not_equal, times = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 60 10; point B 30 90; point C 80 90; point P 55 75; line bc B C;
%            line pa P A; line ac A C; line pb P B; line ab A B; line pc P C; intersec D bc pa;
%            intersec E ac pb; intersec F ab pc
%          : Translated automatically.
%          : Goal: 2026-11-14 GCLC's goal with signed ratios (signedRatio, negate) or harmonic, faithful and
%            a single atom.
%          : 2026-11-23 proved in parts (the steps of a hand-reconstructed area-method proof) and as a whole with
%            only the needed axioms (see _needed_axioms); not proved with ADGlib + ADGlib_area_method (casc, 600
%            s); moved from Unknown/gclc; premises cut via the step proofs: 56 -> 18.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 289.744 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 18 axioms used) 18 -> 18.
%          : Moved: 2026-12-02 from Theorems to Unknown/vampire_proved_in_parts: proved by casc with the old
%            library, but not with the point-only library (efdbac3, casc, 1000 s); with the point-only library
%            proved from the lemmas of its old proof (15 lemmas used, 10.6 s on a laptop), not as a whole
%            within 1000 s; a search problem, no missing knowledge.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 18 -> 15.
fof(gclc_thm_0010_ceva,conjecture,
    ! [D,B,C,P,A,E,F] :
      ( ( collinear(D,B,C)
        & collinear(D,P,A)
        & collinear(E,A,C)
        & collinear(E,P,B)
        & collinear(F,A,B)
        & collinear(F,P,C)
        & not_collinear(A,B,P)
        & not_collinear(A,C,P)
        & not_collinear(B,C,P)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(B,D)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(C,E) )
     => ( times(times(signedRatio(A,F,F,B),signedRatio(B,D,D,C)),signedRatio(C,E,E,A)) = one ) ) ).
