%------------------------------------------------------------------------------
% File     : imo_2014_p4_adapted.p (original name: 2014_p4, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2014, Problem 4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $P$, $A$, $M$ are collinear; $Q$, $A$, $N$ are
%            collinear; $P$, $B$, $C$ are collinear; $Q$, $B$, $C$ are collinear; $X$, $B$, $M$ are collinear;
%            $X$, $C$, $N$ are collinear; $AP = MP$; $AQ = NQ$; $\angle[AB,AP] = \angle[AC,BC]$;
%            $\angle[AB,BC] = \angle[AC,AQ]$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A \neq X$,
%            $B \neq X$, \ldots (9 in all). Order and orientation: $BMP$ and $CQN$ have the same orientation.
%            Then $OX = AO$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2014_p4
%
% Status   : Unknown
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.2 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 56.5 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   21 (  11 main;    9 non-degeneracy;    1 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, fullAngle = ...,
%                                      sameOrientation, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo.txt: Collection of IMO problems gathered for the different benchmarks,
%            notably containing the original imo_ag_30 benchmark from AlphaGeometry. For the problems in the
%            imo_ag_30 with aux constructions. They were either taken from the original paper (including
%            2019_2 suggested by humans), from Newclid's paper (2008_p1b, which contains 2008_p1a,
%            reformulated and suggested by humans), and different points for 2020_p1 suggested by Harmonic's
%            LLM (for a different formulation of the problem: imo_sl_2020_g2) as we could not reproduce the
%            proof in AG's paper.
%          : Newclid dataset imo.txt: Collection of 172 problems from old IMO exams or IMO shortlists gathered
%            by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of problems
%            for the new system. The ones that could not be solved by DDAR alone were filtered and added to
%            the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; p = on_line p b c, on_aline p a b b c a; q = on_line q
%            b c, on_aline q a c c b a; m = mirror m a p; n = mirror n a q; x = on_line x b m, on_line x c n;
%            o = circle o a b c ? cong o x o a
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_2014_p4_faithful.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 131 -> 16.
fof(c_imo_2014_p4_adapted,conjecture,
    ! [O,A,B,C,P,M,Q,N,X] :
      ( ( circumcenter(O,A,B,C)
        & collinear(P,A,M)
        & collinear(Q,A,N)
        & collinear(P,B,C)
        & collinear(Q,B,C)
        & collinear(X,B,M)
        & collinear(X,C,N)
        & congruent(A,P,M,P)
        & congruent(A,Q,N,Q)
        & fullAngle(A,B,A,P) = fullAngle(A,C,B,C)
        & fullAngle(A,B,B,C) = fullAngle(A,C,A,Q)
        & sameOrientation(B,M,P,C,Q,N)
        & not_collinear(A,B,C)
        & not_equal(A,X)
        & not_equal(B,X)
        & not_equal(C,X)
        & not_equal(A,B)
        & not_equal(A,P)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(A,Q) )
     => ( congruent(O,X,A,O) ) ) ).
