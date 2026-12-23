%------------------------------------------------------------------------------
% File     : miquels_circles_centers_are_concyclic_1 (original name: miquels_circles_centers_are_concyclic, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Miquels circles centers are concyclic (part 1 of 2)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $OA$ is the circumcenter of $APBPC$; $OB$ is the
%            circumcenter of $BPAPC$; $OC$ is the circumcenter of $CPAPB$; $PC$, $A$, $B$ are collinear; $PB$,
%            $A$, $C$ are collinear; $PA$, $B$, $C$ are collinear; $PC$, $PA$, $PB$ are collinear; $P$, $A$,
%            $B$, $C$ are concyclic; $PB$, $C$, $P$, $PA$ are concyclic. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $PB$, $PC$ are not collinear, $B$, $PA$, $PC$ are not collinear, \ldots (15 in
%            all). Then $OC$, $O$, $OA$, $OB$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry
%            miquels_circles_centers_are_concyclic
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, 48-strategy portfolio (the 48 most frequent casc winners of 2026-12-03/04, in parallel, one core each), library c39e1b4, 600 s, 48-core server: 136.758 s (winner dis+11_4_sil=4000:prc=on:fd=preordered:kws=arity_squared:av=off).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 124.698 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 124.540 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 124.975 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 8.1 s / 15.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   11
%            Number of premises      :   25 (  10 main;   15 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, concyclic, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: a b c = triangle a b c; pa = on_line pa b c; pb = on_line pb a c; pc = on_line
%            pc a b, on_line pc pa pb; p = on_circum p a b c, on_circum p pa pb c; oa = circle oa pb pc a; ob
%            = circle ob pa pc b; oc = circle oc pa pb c; o = circle o a b c ? cyclic o oa ob oc p
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Part: 1 of 2: the goal of miquels_circles_centers_are_concyclic (a conjunction of 2 atoms) split
%            into single atoms
%          : 2026-11-25 proved in parts: all 103 steps of Newclid's proof proved by Vampire (2026-11-14 on a
%            laptop, the failed ones again on 2026-11-24 on a 48-core server, 300 s); as a whole not proved (casc,
%            48 cores, 1000 s, full library, on a 48-core server); moved from
%            Unknown/newclid_proved_vampire_failed.
%          : 2026-11-25 premises: ground cut with the needed axioms (points as constants, each premise a
%            hypothesis) 238 -> 58; the cut _needed_axioms variant proved as a whole in 529.658 s (casc, 48-core
%            server); the cut main file not proved with the full library (casc, 1000 s).
%          : 2026-12-04 moved from Unknown/vampire_proved_in_parts to Theorems: proved as a whole by the 48-strategy portfolio (Theorems policy since 2026-12-04: all conjectures proved by one approach, currently the portfolio).
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 58 -> 57.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 57 -> 25.
fof(miquels_circles_centers_are_concyclic_1,conjecture,
    ! [O,A,B,C,OA,PB,PC,OB,PA,OC,P] :
      ( ( circumcenter(O,A,B,C)
        & circumcenter(OA,A,PB,PC)
        & circumcenter(OB,B,PA,PC)
        & circumcenter(OC,C,PA,PB)
        & collinear(PC,A,B)
        & collinear(PB,A,C)
        & collinear(PA,B,C)
        & collinear(PC,PA,PB)
        & concyclic(P,A,B,C)
        & concyclic(PB,C,P,PA)
        & not_collinear(A,B,C)
        & not_collinear(A,PB,PC)
        & not_collinear(B,PA,PC)
        & not_collinear(C,PA,PB)
        & not_collinear(A,P,PB)
        & not_collinear(B,P,PA)
        & not_collinear(O,OA,OB)
        & not_collinear(OA,OB,OC)
        & not_equal(A,P)
        & not_equal(B,P)
        & not_equal(B,PA)
        & not_equal(C,P)
        & not_equal(C,PA)
        & not_equal(O,OB)
        & not_equal(P,PC) )
     => ( concyclic(OC,O,OA,OB) ) ) ).
