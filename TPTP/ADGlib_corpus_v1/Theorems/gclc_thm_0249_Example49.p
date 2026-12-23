%------------------------------------------------------------------------------
% File     : gclc_thm_0249_Example49 (original name: thm_0249_Example49.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 49 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_area_method.ax).
% English  : Assume that $DC \parallel AB$; $F$, $A$, $D$ are collinear; $F$, $B$, $C$ are collinear; $E$,
%            $A$, $C$ are collinear; $E$, $B$, $D$ are collinear; $G$, $A$, $B$ are collinear; $G$, $E$, $F$
%            are collinear. Non-degeneracy: $A$, $B$, $F$ are not collinear, $A$, $B$, $E$ are not collinear,
%            $B$, $C$, $G$ are not collinear, \ldots (19 in all). Then $G$ is the midpoint of $AB$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0249_Example49.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 134.071 s (2026-11-25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 timeout (1000 s).
%          : Vampire 5.0.0, 48-strategy portfolio (the 48 most frequent casc winners of 2026-12-03/04, in parallel, one core each), library c39e1b4, 600 s, 48-core server: 106.589 s (winner lrs+1011_1_si=on:sp=occurrence:st=6:sd=4:rtra=on:ss=included).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: timeout.
%          : Vampire 5.0.0, portfolio 24e (24 strategies in parallel, one core and -m 3800 each), library a2814fc with the
%            2026-12-06 changes, 400 s, 48-core server: 13.108 s (winner n023; 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.3 s / 1.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 34.2 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   26 (   7 main;   19 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, collinear, not_collinear, not_equal, midpoint
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 20; point B 110 20; point C 90 50; line ab A B; parallel cd C ab;
%            online D cd; line bc B C; line ad A D; line ac A C; line bd B D; intersec F ad bc;
%            intersec E ac bd; line ef E F; intersec G ab ef
%          : Translated automatically.
%          : 2026-11-24 proved as a whole (Vampire casc, 48 cores, full library, 56.545 s on a 48-core server);
%            premises: ground cut (points as constants, each premise a hypothesis) 57 -> 29. Cutting premises
%            makes the conjecture stronger.
%          : 2026-11-25 the ground-cut conjecture (29 premises) proved as a whole on the same server in 134.071 s;
%            moved from Unknown/gclc.
%          : Moved: 2026-12-02 from Theorems to Unknown/vampire_proved_in_parts: proved by casc with the old
%            library, but not with the point-only library (efdbac3, casc, 1000 s); not analysed further yet.
%          : 2026-12-04 moved from Unknown/vampire_proved_in_parts to Theorems: proved as a whole by the 48-strategy portfolio (Theorems policy since 2026-12-04: all conjectures proved by one approach, currently the portfolio).
%          : Moved: 2026-12-05 from Theorems to Unknown/vampire_proved_in_parts: not proved as a whole by the
%            24-strategy portfolio (1000 s and 400 s), nor by two other 48-strategy sets or other seeds; proved
%            in parts with the current library: the 60 facts of an earlier Vampire proof, each proved by the
%            portfolio from the premises and the earlier facts (86.1 s in all; one step 65.8 s); the 48 lemmas used by these
%            steps prove the conjecture as a whole in 53.4 s.
%          : Moved: 2026-12-06 from Unknown/vampire_proved_in_parts to Theorems: proved as a whole by
%            portfolio 24e (24d without s16, s19, s23, plus n023, n027, n067) in 13.1 s.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 29 -> 26.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0249_example49,conjecture,
    ! [D,C,A,B,F,E,G] :
      ( ( parallel(D,C,A,B)
        & collinear(F,A,D)
        & collinear(F,B,C)
        & collinear(E,A,C)
        & collinear(E,B,D)
        & collinear(G,A,B)
        & collinear(G,E,F)
        & not_collinear(A,B,F)
        & not_collinear(A,B,E)
        & not_collinear(B,C,G)
        & not_collinear(C,F,E)
        & not_collinear(D,F,E)
        & not_equal(A,D)
        & not_equal(A,B)
        & not_equal(E,F)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(B,F)
        & not_equal(B,E)
        & not_equal(B,G)
        & not_equal(C,D)
        & not_equal(C,F)
        & not_equal(C,E)
        & not_equal(D,F)
        & not_equal(D,E)
        & not_equal(E,G) )
     => ( midpoint(G,A,B) ) ) ).
