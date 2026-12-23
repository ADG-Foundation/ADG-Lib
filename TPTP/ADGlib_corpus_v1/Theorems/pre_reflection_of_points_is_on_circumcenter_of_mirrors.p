%------------------------------------------------------------------------------
% File     : pre_reflection_of_points_is_on_circumcenter_of_mirrors (original name: pre_reflection_of_points_is_on_circumcenter_of_mirrors, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Pre reflection of points is on circumcenter of mirrors
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C2$, $A$, $A1$ are collinear; $B2$, $A$, $A2$ are collinear; $C2$, $A1$, $C$ are
%            collinear; $B2$, $A2$, $B$ are collinear; $C1$, $B$, $B1$ are collinear; $C1$, $B1$, $C$ are
%            collinear; $PC$, $PA$, $PB$ are collinear; $A1PB = A1P$; $A2P = A2PC$; $B1P = B1PA$;
%            $B2P = B2PC$; $C1P = C1PA$; $C2PB = C2P$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $B$,
%            $C$, $P$ are not collinear, $P$, $PA$, $PC$ are not collinear, \ldots (9 in all). Order and
%            orientation: $AC2P$ and $APBC2$ have the same orientation; \ldots (4 in all). Then $P$, $A$, $B$,
%            $C$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry
%            pre_reflection_of_points_is_on_circumcenter_of_mirrors
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 241.964 s (2026-11-25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 timeout (1000 s).
%          : Vampire 5.0.0, portfolio 24e (24 strategies in parallel, one core and -m 3800 each), library a2814fc with the
%            2026-12-06 changes, 400 s, 48-core server: 48.950 s (winner n032; 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 12.5 s / 13.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 33.3 s.
% Syntax   : Number of points        :   13
%            Number of premises      :   26 (  13 main;    9 non-degeneracy;    4 order/orientation)
%            Predicates used         : collinear, congruent, sameOrientation, not_collinear, not_equal, concyclic
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: pa pb = segment pa pb; pc = on_line pc pa pb; p = free p; a1 = on_bline a1 p
%            pb; a2 = on_bline a2 p pc; b1 = on_bline b1 p pa; b2 = on_bline b2 p pc; c1 = on_bline c1 p pa;
%            c2 = on_bline c2 p pb; a = on_line a a1 c2, on_line a a2 b2; b = on_line b b1 c1, on_line b b2
%            a2; c = on_line c c1 b1, on_line c c2 a1 ? cyclic a b c p
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : 2026-11-25 proved in parts: all 56 steps of Newclid's proof proved by Vampire (2026-11-14 on a
%            laptop, the failed ones again on 2026-11-24 on a 48-core server, 300 s); as a whole not proved (casc,
%            48 cores, 1000 s, full library, on a 48-core server); moved from
%            Unknown/newclid_proved_vampire_failed.
%          : 2026-11-25 premises: ground cut with the needed axioms (points as constants, each premise a
%            hypothesis) 371 -> 61; the cut conjecture proved as a whole with the full library (casc, 48-core
%            server, 241.964 s); moved from Unknown/vampire_proved_in_parts.
%          : Moved: 2026-12-02 from Theorems to Unknown/vampire_proved_in_parts: proved by casc with the old
%            library, but not with the point-only library (efdbac3, casc, 1000 s); not analysed further yet.
%          : Moved: 2026-12-06 from Unknown/vampire_proved_in_parts to Theorems: proved as a whole by
%            portfolio 24e (24d without s16, s19, s23, plus n023, n027, n067) in 49.0 s.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 61 -> 26.
fof(pre_reflection_of_points_is_on_circumcenter_of_mirrors,conjecture,
    ! [C2,A,A1,B2,A2,C,B,C1,B1,PC,PA,PB,P] :
      ( ( collinear(C2,A,A1)
        & collinear(B2,A,A2)
        & collinear(C2,A1,C)
        & collinear(B2,A2,B)
        & collinear(C1,B,B1)
        & collinear(C1,B1,C)
        & collinear(PC,PA,PB)
        & congruent(A1,PB,A1,P)
        & congruent(A2,P,A2,PC)
        & congruent(B1,P,B1,PA)
        & congruent(B2,P,B2,PC)
        & congruent(C1,P,C1,PA)
        & congruent(C2,PB,C2,P)
        & sameOrientation(A,C2,P,A,PB,C2)
        & sameOrientation(A,A2,P,A,PC,A2)
        & sameOrientation(B,B2,P,B,PC,B2)
        & sameOrientation(B,C1,P,B,PA,C1)
        & not_collinear(A,B,C)
        & not_collinear(B,C,P)
        & not_collinear(P,PA,PC)
        & not_collinear(P,PB,PC)
        & not_equal(A1,C2)
        & not_equal(A2,B2)
        & not_equal(B1,C1)
        & not_equal(P,A1)
        & not_equal(P,B1) )
     => ( (concyclic(P,A,B,C)) ) ) ).
