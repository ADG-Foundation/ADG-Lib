%------------------------------------------------------------------------------
% File     : examples_complete2_unsolved_ex-gao_ex160_103.gex (original name: examples/complete2/unsolved/ex-gao_ex160_103.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao_ex160_103 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$, $A$, $C$ are collinear; $G$, $A$, $D$ are collinear; $F$, $B$, $C$ are
%            collinear; $X$, $B$, $E$ are collinear; $X$, $B$, $G$ are collinear;
%            $\angle[BC,BX] = \angle[BX,BY]$; $AD \perp BC$; $BC \perp EF$; $A$ is the foot of the
%            perpendicular from $C$ to $BY$. Non-degeneracy: $A$, $B$, $E$ are not collinear, $A \neq C$,
%            $A \neq D$, \ldots (11 in all). Then $FG = EF$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/unsolved/ex-gao_ex160_103.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 37.903 s, urr 45.305 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 9.153 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 25.841 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 15.586 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 11.199 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 11.559 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 12.124 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.5 s / 2.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 133.6 s; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    9
%            Number of premises      :   20 (   9 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, fullAngle = ..., perpendicular, foot, not_collinear,
%                                      not_equal, congruent
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: c b y = triangle c b y; a = foot a c b y; x = angle_bisector x c b y; d = foot
%            d a b c; e = on_line e b x, on_line e c a; f = foot f e b c; g = on_line g b x, on_line g a d ?
%            cong f g f e
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the ADGlib restricted to the 90
%            most used axioms: 121 -> 34; proved again with the full ADGlib (29.093 s). Cutting premises makes
%            the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 34 -> 31.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 31 -> 30.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 30 -> 29.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 21 -> 20.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 29 -> 21.
fof(examples_complete2_unsolved_ex_gao_ex160_103_gex,conjecture,
    ! [E,A,C,G,D,B,F,X,Y] :
      ( ( collinear(E,A,C)
        & collinear(G,A,D)
        & collinear(F,B,C)
        & collinear(X,B,E)
        & collinear(X,B,G)
        & fullAngle(B,C,B,X) = fullAngle(B,X,B,Y)
        & perpendicular(A,D,B,C)
        & perpendicular(B,C,E,F)
        & foot(A,C,B,Y)
        & not_collinear(A,B,E)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,G)
        & not_equal(B,X)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(B,F)
        & not_equal(B,Y)
        & not_equal(E,F) )
     => ( congruent(F,G,E,F) ) ) ).
