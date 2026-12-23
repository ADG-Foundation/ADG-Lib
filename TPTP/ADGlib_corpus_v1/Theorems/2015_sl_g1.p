%------------------------------------------------------------------------------
% File     : 2015_sl_g1 (original name: 2015_sl_g1, larger_imo_eval.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2015, G1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $CGI$; $I1$, $A$, $C$ are collinear; $J$, $A$, $C$ are
%            collinear; $I1$, $G$, $H$ are collinear; $I1$, $H$, $I$ are collinear; $GO = JO$; $HI1 = II1$;
%            $BG \parallel AH$; $GH \parallel AB$; $AB \perp CH$; $AC \perp BH$. Non-degeneracy: $C$, $G$, $I$
%            are not collinear, $C$, $G$, $I1$ are not collinear, $A \neq C$, \ldots (14 in all). Then
%            $AH = IJ$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/larger_imo_eval.txt, entry 2015_sl_g1
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 221.854 s (2026-12-05, after removing unused non-degeneracy/orientation premises).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 202.814 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.6 s / 1.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    9
%            Number of premises      :   25 (  11 main;   14 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, parallel, perpendicular, not_collinear,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset larger_imo_eval.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid dataset larger_imo_eval.txt: Collection of IMO shortlist problems that were part of the
%            new_benchmark_50 from the original Newclid codebase, but with the JGEX formulations made by the
%            Newclid team.
%          : Newclid statement: a b c = triangle a b c; h = orthocenter h a b c; g = parallelogram g h a b; i1
%            = on_line i1 a c, on_line i1 h g; i = mirror i h i1; o = circle o g c i; j = on_circle j o g,
%            on_line j a c ? cong i j a h
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 129 -> 47.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%          : Premises: 2026-12-05 cut further: 5 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 47 -> 42.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 42 -> 25.
fof(c_2015_sl_g1,conjecture,
    ! [O,C,G,I,I1,A,J,H,B] :
      ( ( circumcenter(O,C,G,I)
        & collinear(I1,A,C)
        & collinear(J,A,C)
        & collinear(I1,G,H)
        & collinear(I1,H,I)
        & congruent(G,O,J,O)
        & congruent(H,I1,I,I1)
        & parallel(B,G,A,H)
        & parallel(G,H,A,B)
        & perpendicular(A,B,C,H)
        & perpendicular(A,C,B,H)
        & not_collinear(C,G,I)
        & not_collinear(C,G,I1)
        & not_equal(A,C)
        & not_equal(G,H)
        & not_equal(H,I1)
        & not_equal(A,B)
        & not_equal(A,H)
        & not_equal(B,C)
        & not_equal(B,G)
        & not_equal(B,H)
        & not_equal(C,H)
        & not_equal(C,J)
        & not_equal(I,J)
        & not_equal(J,I1) )
     => ( congruent(A,H,I,J) ) ) ).
