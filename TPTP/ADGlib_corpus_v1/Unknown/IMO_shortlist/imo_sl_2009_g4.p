%------------------------------------------------------------------------------
% File     : imo_sl_2009_g4 (original name: imo_sl_2009_g4, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2009, G4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $W$ is the circumcenter of $EGH$; $E$, $A$, $C$ are collinear; $F$, $A$, $D$ are
%            collinear; $F$, $B$, $C$ are collinear; $E$, $B$, $D$ are collinear; $D$, $A$, $B$, $C$ are
%            concyclic; $G$ is the midpoint of $AB$; $H$ is the midpoint of $CD$. Non-degeneracy: $A$, $B$,
%            $C$, $D$ are not all collinear, $AC \nparallel BD$, $AD \nparallel BC$, \ldots (117 in all). Then
%            $EF \perp EW$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2009_g4
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  125 (   8 main;  117 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, concyclic, midpoint, not_collinear4,
%                                      not_parallel, not_collinear, not_equal, perpendicular
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; d = on_circum d a b c; e = intersection_ll e a c b d;
%            f = intersection_ll f a d b c; g = midpoint g a b; h = midpoint h c d; w = circle w e g h ? perp
%            w e e f
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2009_g4,conjecture,
    ! [W,E,G,H,A,C,F,D,B] :
      ( ( (circumcenter(W,E,G,H))
        & collinear(E,A,C)
        & collinear(F,A,D)
        & collinear(F,B,C)
        & collinear(E,B,D)
        & (concyclic(D,A,B,C))
        & midpoint(G,A,B)
        & midpoint(H,C,D)
        & not_collinear4(A,B,C,D)
        & not_parallel(A,C,B,D)
        & not_parallel(A,D,B,C)
        & not_collinear(A,B,C)
        & not_collinear(E,G,H)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,B,H)
        & not_collinear(A,B,W)
        & not_collinear(A,C,D)
        & not_collinear(A,C,F)
        & not_collinear(A,C,G)
        & not_collinear(A,C,H)
        & not_collinear(A,C,W)
        & not_collinear(A,D,E)
        & not_collinear(A,D,G)
        & not_collinear(A,D,H)
        & not_collinear(A,D,W)
        & not_collinear(A,E,F)
        & not_collinear(A,E,G)
        & not_collinear(A,E,H)
        & not_collinear(A,E,W)
        & not_collinear(A,F,G)
        & not_collinear(A,F,H)
        & not_collinear(A,F,W)
        & not_collinear(A,G,H)
        & not_collinear(A,G,W)
        & not_collinear(A,H,W)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,G)
        & not_collinear(B,C,H)
        & not_collinear(B,C,W)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,D,H)
        & not_collinear(B,D,W)
        & not_collinear(B,E,F)
        & not_collinear(B,E,G)
        & not_collinear(B,E,H)
        & not_collinear(B,E,W)
        & not_collinear(B,F,G)
        & not_collinear(B,F,H)
        & not_collinear(B,F,W)
        & not_collinear(B,G,H)
        & not_collinear(B,G,W)
        & not_collinear(B,H,W)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,D,W)
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_collinear(C,E,H)
        & not_collinear(C,E,W)
        & not_collinear(C,F,G)
        & not_collinear(C,F,H)
        & not_collinear(C,F,W)
        & not_collinear(C,G,H)
        & not_collinear(C,G,W)
        & not_collinear(C,H,W)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_collinear(D,E,H)
        & not_collinear(D,E,W)
        & not_collinear(D,F,G)
        & not_collinear(D,F,H)
        & not_collinear(D,F,W)
        & not_collinear(D,G,H)
        & not_collinear(D,G,W)
        & not_collinear(D,H,W)
        & not_collinear(E,F,G)
        & not_collinear(E,F,H)
        & not_collinear(E,F,W)
        & not_collinear(E,G,W)
        & not_collinear(E,H,W)
        & not_collinear(F,G,H)
        & not_collinear(F,G,W)
        & not_collinear(F,H,W)
        & not_collinear(G,H,W)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,D)
        & (not_equal(A,B))
        & (not_equal(C,D))
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(A,H)
        & not_equal(A,W)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(B,H)
        & not_equal(B,W)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(C,H)
        & not_equal(C,W)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(D,H)
        & not_equal(D,W)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(E,H)
        & not_equal(E,W)
        & not_equal(F,G)
        & not_equal(F,H)
        & not_equal(F,W)
        & not_equal(G,H)
        & not_equal(G,W)
        & not_equal(H,W) )
     => ( perpendicular(E,F,E,W) ) ) ).
