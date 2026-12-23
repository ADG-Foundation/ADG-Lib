%------------------------------------------------------------------------------
% File     : thales_reverse (original name: thales_reverse, new_problems.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Thales reverse
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $K$, $A$, $B$ are collinear; $O$, $A$, $D$ are collinear; $L$, $C$, $D$ are
%            collinear; $O$, $K$, $L$ are collinear; $\frac{AK}{BK} = \frac{DL}{CL}$; $AB \parallel CD$.
%            Non-degeneracy: $A \neq B$, $C \neq D$, $B \neq K$, \ldots (4 in all). Order and orientation:
%            $ABO$ and $COD$ have the same orientation; \ldots (3 in all). Then $O$, $B$, $C$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/new_problems.txt, entry thales_reverse
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 11.937 s, urr 4.797 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 15.067 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 22.446 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 13.502 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.736 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.887 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.894 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.4 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 32.9 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   13 (   6 main;    4 non-degeneracy;    3 order/orientation)
%            Predicates used         : collinear, ratio = ..., parallel, sameOrientation, sameBetweenness,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset new_problems.txt: Collection of problems that could not be tested on the original
%            AG1, but that could be addressed by the original development of Newclid.
%          : Newclid statement: a b c d = trapezoid a b c d; k = on_line k a b; l = eqratio6 l d c a k b k,
%            on_line l c d; o = on_line o k l, on_line o a d ? coll o b c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 all 24 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 13.
fof(thales_reverse,conjecture,
    ! [K,A,B,O,D,L,C] :
      ( ( collinear(K,A,B)
        & collinear(O,A,D)
        & collinear(L,C,D)
        & collinear(O,K,L)
        & ratio(length(A,K),length(B,K)) = ratio(length(D,L),length(C,L))
        & parallel(A,B,C,D)
        & sameOrientation(A,B,O,C,O,D)
        & sameBetweenness(A,K,B,C,L,D)
        & sameOrientation(A,K,O,D,L,O)
        & not_equal(A,B)
        & not_equal(C,D)
        & not_equal(B,K)
        & not_equal(C,L) )
     => ( collinear(O,B,C) ) ) ).
