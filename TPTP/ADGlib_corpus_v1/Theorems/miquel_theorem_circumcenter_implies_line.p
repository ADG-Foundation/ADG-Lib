%------------------------------------------------------------------------------
% File     : miquel_theorem_circumcenter_implies_line (original name: miquel_theorem_circumcenter_implies_line, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Miquel theorem circumcenter implies line
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $PC$, $A$, $B$ are collinear; $PA$, $B$, $C$ are collinear; $F$, $A$, $B$, $C$ are
%            concyclic; $PC$, $A$, $F$, $PB$ are concyclic; $PB$, $C$, $F$, $PA$ are concyclic.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $F$, $PB$ are not collinear, $C$, $F$, $PA$
%            are not collinear, \ldots (9 in all). Then $PC$, $PA$, $PB$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry
%            miquel_theorem_circumcenter_implies_line
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.341 s, urr 2.207 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.797 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.956 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.871 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.433 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.496 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.544 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            56.2 s / 56.0 s; 24 / 48 cores: 4.7 s / 1.9 s; tuned 24-strategy portfolio, 24 cores: 0.9 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   5 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, concyclic, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: a b c = triangle a b c; f = on_circum f a b c; pa = on_line pa b c; pb =
%            on_circum pb pa f c, on_line pb c a; pc = on_circum pc pb a f, on_line pc a b ? coll pa pb pc
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 all 22 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 22 -> 14.
fof(miquel_theorem_circumcenter_implies_line,conjecture,
    ! [PC,A,B,PA,C,F,PB] :
      ( ( collinear(PC,A,B)
        & collinear(PA,B,C)
        & concyclic(F,A,B,C)
        & concyclic(PC,A,F,PB)
        & concyclic(PB,C,F,PA)
        & not_collinear(A,B,C)
        & not_collinear(A,F,PB)
        & not_collinear(C,F,PA)
        & not_equal(A,PC)
        & not_equal(B,F)
        & not_equal(C,PB)
        & not_equal(F,PC)
        & not_equal(PA,PB)
        & not_equal(PB,PC) )
     => ( collinear(PC,PA,PB) ) ) ).
