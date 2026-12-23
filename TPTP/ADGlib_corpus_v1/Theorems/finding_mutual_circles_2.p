%------------------------------------------------------------------------------
% File     : finding_mutual_circles_2 (original name: finding_mutual_circles, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Finding mutual circles (part 2 of 2)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $EO = DO$; $D$, $A$, $B$, $C$ are concyclic; $F$,
%            $C$, $D$, $E$ are concyclic. Non-degeneracy: $A$, $B$, $C$ are not collinear, $C \neq D$,
%            $C \neq E$, \ldots (4 in all). Then $F$, $A$, $B$, $C$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry finding_mutual_circles
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 300 s, 48-core server: 0.903 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.802 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.801 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.3 s / 0.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            199.7 s / 199.0 s; 24 / 48 cores: 4.4 s / 2.8 s; tuned 24-strategy portfolio, 24 cores: 0.5 s.
% Syntax   : Number of points        :    7
%            Number of premises      :    8 (   4 main;    4 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, concyclic, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: a b = segment a b; c = free c; d = on_circum d c a b; o = circle o a b c; e =
%            eqdistance e o d o; f = on_circum f e d c ? cyclic a b c d e f
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Part: 2 of 2: the goal of finding_mutual_circles (a conjunction of 2 atoms) split into single
%            atoms
%          : 2026-12-04 moved from Unknown/newclid_proved_vampire_failed to Theorems: proved by the 24-strategy portfolio (Theorems policy since 2026-12-04).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

fof(finding_mutual_circles_2,conjecture,
    ! [O,A,B,C,E,D,F] :
      ( ( circumcenter(O,A,B,C)
        & congruent(E,O,D,O)
        & concyclic(D,A,B,C)
        & concyclic(F,C,D,E)
        & not_collinear(A,B,C)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(D,E) )
     => ( concyclic(F,A,B,C) ) ) ).
