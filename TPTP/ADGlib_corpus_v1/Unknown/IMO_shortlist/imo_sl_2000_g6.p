%------------------------------------------------------------------------------
% File     : imo_sl_2000_g6 (original name: imo_sl_2000_g6, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2000, G6
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $X$, $C$, $H$ are collinear; $AY = BY$; $\angle[AB,BY] = \angle[BH,BC]$;
%            $\angle[AD,AX] = \angle[BX,BC]$; $\angle[AD,DX] = \angle[CX,BC]$; $BH \perp CX$. Non-degeneracy:
%            $B$, $C$, $H$ are not collinear, $B$, $C$, $X$ are not collinear, $A$, $B$, $C$ are not
%            collinear, \ldots (55 in all). Then $CY = DY$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2000_g6
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   61 (   6 main;   55 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., perpendicular, not_collinear,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: x b c d = quadrangle x b c d; a = on_aline a d x x c b, eqangle3 a d x b x c;
%            h = foot h b x c; y = on_aline y b a c b h, on_bline y a b ? cong y c y d
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2000_g6,conjecture,
    ! [X,C,H,A,Y,B,D] :
      ( ( collinear(X,C,H)
        & congruent(A,Y,B,Y)
        & fullAngle(A,B,B,Y) = fullAngle(B,H,B,C)
        & fullAngle(A,D,A,X) = fullAngle(B,X,B,C)
        & fullAngle(A,D,D,X) = fullAngle(C,X,B,C)
        & perpendicular(B,H,C,X)
        & not_collinear(B,C,H)
        & not_collinear(B,C,X)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,H)
        & not_collinear(A,B,X)
        & not_collinear(A,B,Y)
        & not_collinear(A,C,D)
        & not_collinear(A,C,H)
        & not_collinear(A,C,X)
        & not_collinear(A,C,Y)
        & not_collinear(A,D,H)
        & not_collinear(A,D,X)
        & not_collinear(A,D,Y)
        & not_collinear(A,H,X)
        & not_collinear(A,H,Y)
        & not_collinear(A,X,Y)
        & not_collinear(B,C,D)
        & not_collinear(B,C,Y)
        & not_collinear(B,D,H)
        & not_collinear(B,D,X)
        & not_collinear(B,D,Y)
        & not_collinear(B,H,X)
        & not_collinear(B,H,Y)
        & not_collinear(B,X,Y)
        & not_collinear(C,D,H)
        & not_collinear(C,D,X)
        & not_collinear(C,D,Y)
        & not_collinear(C,H,Y)
        & not_collinear(C,X,Y)
        & not_collinear(D,H,X)
        & not_collinear(D,H,Y)
        & not_collinear(D,X,Y)
        & not_collinear(H,X,Y)
        & not_equal(C,H)
        & (not_equal(A,B))
        & (not_equal(B,X))
        & (not_equal(C,X))
        & (not_equal(D,X))
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,H)
        & not_equal(A,X)
        & not_equal(A,Y)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,H)
        & not_equal(B,Y)
        & not_equal(C,D)
        & not_equal(C,Y)
        & not_equal(D,H)
        & not_equal(D,Y)
        & not_equal(H,X)
        & not_equal(H,Y)
        & not_equal(X,Y) )
     => ( congruent(C,Y,D,Y) ) ) ).
