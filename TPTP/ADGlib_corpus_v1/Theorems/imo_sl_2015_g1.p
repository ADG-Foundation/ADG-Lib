%------------------------------------------------------------------------------
% File     : imo_sl_2015_g1 (original name: imo_sl_2015_g1, larger_imo_eval.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2015, G1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $CGI$; $J$, $A$, $C$ are collinear; $X$, $A$, $C$ are
%            collinear; $X$, $G$, $H$ are collinear; $X$, $H$, $I$ are collinear; $CO = JO$; $HX = IX$;
%            $BG \parallel AH$; $GH \parallel AB$; $AB \perp CH$; $AC \perp BH$. Non-degeneracy: $C$, $G$, $I$
%            are not collinear, $C$, $G$, $X$ are not collinear, $C$, $I$, $J$ are not collinear, \ldots (13
%            in all). Then $AH = IJ$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/larger_imo_eval.txt, entry imo_sl_2015_g1
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 128.316 s (2026-12-05, after the second removal of unused non-degeneracy premises).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 102.515 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.6 s / 1.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    9
%            Number of premises      :   24 (  11 main;   13 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, parallel, perpendicular, not_collinear,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset larger_imo_eval.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; h = orthocenter h a b c; g = parallelogram g h a b; x
%            = intersection_ll x a c g h; i = mirror i h x; o = circle o g c i; j = intersection_lc j a o c ?
%            cong i j a h
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 133 -> 47.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%          : Premises: 2026-12-05 cut further: 4 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 47 -> 43.
%          : Premises: 2026-12-05 cut further: 1 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 43 -> 42.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 42 -> 24.
fof(imo_sl_2015_g1,conjecture,
    ! [O,C,G,I,J,A,X,H,B] :
      ( ( circumcenter(O,C,G,I)
        & collinear(J,A,C)
        & collinear(X,A,C)
        & collinear(X,G,H)
        & collinear(X,H,I)
        & congruent(C,O,J,O)
        & congruent(H,X,I,X)
        & parallel(B,G,A,H)
        & parallel(G,H,A,B)
        & perpendicular(A,B,C,H)
        & perpendicular(A,C,B,H)
        & not_collinear(C,G,I)
        & not_collinear(C,G,X)
        & not_collinear(C,I,J)
        & not_equal(A,C)
        & not_equal(G,H)
        & not_equal(H,X)
        & not_equal(A,B)
        & not_equal(A,H)
        & not_equal(B,C)
        & not_equal(B,G)
        & not_equal(B,H)
        & not_equal(C,H)
        & not_equal(J,X) )
     => ( congruent(A,H,I,J) ) ) ).
