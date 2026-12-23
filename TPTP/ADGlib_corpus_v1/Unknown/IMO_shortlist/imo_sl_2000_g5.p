%------------------------------------------------------------------------------
% File     : imo_sl_2000_g5 (original name: imo_sl_2000_g5, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2000, G5
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $D$, $A$, $A1$ are collinear; $E$, $A$, $C$ are
%            collinear; $E$, $B$, $B1$ are collinear; $D$, $B$, $C$ are collinear; $M$ is the midpoint of
%            $AD$; $N$ is the midpoint of $BE$; $AB1 \perp AO$; $A1B \perp BO$; $A1C \perp CO$;
%            $B1C \perp CO$. Non-degeneracy: $A$, $A1$, $B$, $C$ are not all collinear, $A$, $B$, $B1$, $C$
%            are not all collinear, $AC \nparallel BB1$, \ldots (158 in all). Then
%            $\angle[AB,AN] = \angle[BM,AB]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2000_g5
%
% Status   : Unknown
% Syntax   : Number of points        :   10
%            Number of premises      :  169 (  11 main;  158 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, midpoint, not_collinear4, not_parallel,
%                                      perpendicular, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; b1 = on_tline b1 a o a, on_tline
%            b1 c o c; e = intersection_ll e b b1 a c; n = midpoint n b e; a1 = on_tline a1 b o b, on_tline a1
%            c o c; d = intersection_ll d a a1 b c; m = midpoint m a d ? eqangle a b b m n a a b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2000_g5,conjecture,
    ! [O,A,B,C,D,A1,E,B1,M,N] :
      ( ( (circumcenter(O,A,B,C))
        & collinear(D,A,A1)
        & collinear(E,A,C)
        & collinear(E,B,B1)
        & collinear(D,B,C)
        & midpoint(M,A,D)
        & midpoint(N,B,E)
        & not_collinear4(A,A1,B,C)
        & not_collinear4(A,B,B1,C)
        & not_parallel(A,C,B,B1)
        & not_parallel(B,C,A,A1)
        & perpendicular(A,B1,A,O)
        & perpendicular(A1,B,B,O)
        & perpendicular(A1,C,C,O)
        & perpendicular(B1,C,C,O)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,M)
        & not_collinear(A,B,N)
        & not_collinear(A,B,O)
        & not_collinear(A,B,A1)
        & not_collinear(A,B,B1)
        & not_collinear(A,C,D)
        & not_collinear(A,C,M)
        & not_collinear(A,C,N)
        & not_collinear(A,C,O)
        & not_collinear(A,C,A1)
        & not_collinear(A,C,B1)
        & not_collinear(A,D,E)
        & not_collinear(A,D,N)
        & not_collinear(A,D,O)
        & not_collinear(A,D,B1)
        & not_collinear(A,E,M)
        & not_collinear(A,E,N)
        & not_collinear(A,E,O)
        & not_collinear(A,E,A1)
        & not_collinear(A,E,B1)
        & not_collinear(A,M,N)
        & not_collinear(A,M,O)
        & not_collinear(A,M,B1)
        & not_collinear(A,N,O)
        & not_collinear(A,N,A1)
        & not_collinear(A,N,B1)
        & not_collinear(A,O,A1)
        & not_collinear(A,O,B1)
        & not_collinear(A,A1,B1)
        & not_collinear(B,C,E)
        & not_collinear(B,C,M)
        & not_collinear(B,C,N)
        & not_collinear(B,C,O)
        & not_collinear(B,C,A1)
        & not_collinear(B,C,B1)
        & not_collinear(B,D,E)
        & not_collinear(B,D,M)
        & not_collinear(B,D,N)
        & not_collinear(B,D,O)
        & not_collinear(B,D,A1)
        & not_collinear(B,D,B1)
        & not_collinear(B,E,M)
        & not_collinear(B,E,O)
        & not_collinear(B,E,A1)
        & not_collinear(B,M,N)
        & not_collinear(B,M,O)
        & not_collinear(B,M,A1)
        & not_collinear(B,M,B1)
        & not_collinear(B,N,O)
        & not_collinear(B,N,A1)
        & not_collinear(B,O,A1)
        & not_collinear(B,O,B1)
        & not_collinear(B,A1,B1)
        & not_collinear(C,D,E)
        & not_collinear(C,D,M)
        & not_collinear(C,D,N)
        & not_collinear(C,D,O)
        & not_collinear(C,D,A1)
        & not_collinear(C,D,B1)
        & not_collinear(C,E,M)
        & not_collinear(C,E,N)
        & not_collinear(C,E,O)
        & not_collinear(C,E,A1)
        & not_collinear(C,E,B1)
        & not_collinear(C,M,N)
        & not_collinear(C,M,O)
        & not_collinear(C,M,A1)
        & not_collinear(C,M,B1)
        & not_collinear(C,N,O)
        & not_collinear(C,N,A1)
        & not_collinear(C,N,B1)
        & not_collinear(C,O,A1)
        & not_collinear(C,O,B1)
        & not_collinear(D,E,M)
        & not_collinear(D,E,N)
        & not_collinear(D,E,O)
        & not_collinear(D,E,A1)
        & not_collinear(D,E,B1)
        & not_collinear(D,M,N)
        & not_collinear(D,M,O)
        & not_collinear(D,M,B1)
        & not_collinear(D,N,O)
        & not_collinear(D,N,A1)
        & not_collinear(D,N,B1)
        & not_collinear(D,O,A1)
        & not_collinear(D,O,B1)
        & not_collinear(D,A1,B1)
        & not_collinear(E,M,N)
        & not_collinear(E,M,O)
        & not_collinear(E,M,A1)
        & not_collinear(E,M,B1)
        & not_collinear(E,N,O)
        & not_collinear(E,N,A1)
        & not_collinear(E,O,A1)
        & not_collinear(E,O,B1)
        & not_collinear(E,A1,B1)
        & not_collinear(M,N,O)
        & not_collinear(M,N,A1)
        & not_collinear(M,N,B1)
        & not_collinear(M,O,A1)
        & not_collinear(M,O,B1)
        & not_collinear(M,A1,B1)
        & not_collinear(N,O,A1)
        & not_collinear(N,O,B1)
        & not_collinear(N,A1,B1)
        & not_collinear(O,A1,B1)
        & not_equal(A,A1)
        & not_equal(A,C)
        & not_equal(B,B1)
        & not_equal(B,C)
        & (not_equal(A,D))
        & (not_equal(A,O))
        & (not_equal(B,E))
        & (not_equal(B,O))
        & (not_equal(C,O))
        & not_equal(A,B)
        & not_equal(A,E)
        & not_equal(A,M)
        & not_equal(A,N)
        & not_equal(A,B1)
        & not_equal(B,D)
        & not_equal(B,M)
        & not_equal(B,N)
        & not_equal(B,A1)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,M)
        & not_equal(C,N)
        & not_equal(C,A1)
        & not_equal(C,B1)
        & not_equal(D,E)
        & not_equal(D,M)
        & not_equal(D,N)
        & not_equal(D,O)
        & not_equal(D,A1)
        & not_equal(D,B1)
        & not_equal(E,M)
        & not_equal(E,N)
        & not_equal(E,O)
        & not_equal(E,A1)
        & not_equal(E,B1)
        & not_equal(M,N)
        & not_equal(M,O)
        & not_equal(M,A1)
        & not_equal(M,B1)
        & not_equal(N,O)
        & not_equal(N,A1)
        & not_equal(N,B1)
        & not_equal(O,A1)
        & not_equal(O,B1)
        & not_equal(A1,B1) )
     => ( fullAngle(A,B,A,N) = fullAngle(B,M,A,B) ) ) ).
