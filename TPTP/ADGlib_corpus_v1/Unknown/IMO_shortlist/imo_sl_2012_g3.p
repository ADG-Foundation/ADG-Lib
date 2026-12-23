%------------------------------------------------------------------------------
% File     : imo_sl_2012_g3 (original name: imo_sl_2012_g3, larger_imo_eval.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2012, G3
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O1$ is the circumcenter of $ACI1$; $O2$ is the circumcenter of $BCI2$; $F$, $A$,
%            $B$ are collinear; $E$, $A$, $C$ are collinear; $D$, $B$, $C$ are collinear;
%            $\angle[AE,AI1] = \angle[AI1,AF]$; $\angle[AE,EI1] = \angle[EI1,EF]$;
%            $\angle[AF,FI1] = \angle[FI1,EF]$; $\angle[BD,BI2] = \angle[BI2,BF]$;
%            $\angle[BD,DI2] = \angle[DI2,DF]$; $\angle[BF,FI2] = \angle[FI2,DF]$; $AB \perp CF$;
%            $AC \perp BE$; $AD \perp BC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $C$, $I1$
%            are not collinear, $A$, $E$, $F$ are not collinear, \ldots (162 in all). Order and orientation:
%            $AEI1$ and $AEF$ have the same orientation; $EFI1$ and $AEF$ have the same orientation; \ldots
%            (6 in all). Then $O1O2 \parallel I1I2$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/larger_imo_eval.txt, entry imo_sl_2012_g3
%
% Status   : Unknown
% Syntax   : Number of points        :   10
%            Number of premises      :  182 (  14 main;  162 non-degeneracy;    6 order/orientation)
%            Predicates used         : circumcenter, collinear, fullAngle = ..., perpendicular, not_collinear,
%                                      not_equal, parallel, sameOrientation
%
% Comments : Source: Newclid.
%          : Newclid dataset larger_imo_eval.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; d = foot d a b c; e = foot e b c a; f = foot f c a b;
%            i1 = incenter i1 a e f; i2 = incenter i2 b d f; o1 = circle o1 a c i1; o2 = circle o2 b c i2 ?
%            para i1 i2 o1 o2
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 added sameOrientation(A,E,I1,A,E,F), sameOrientation(E,F,I1,A,E,F),
%            sameOrientation(F,A,I1,A,E,F), sameOrientation(B,D,I2,B,D,F), sameOrientation(D,F,I2,B,D,F),
%            sameOrientation(F,B,I2,B,D,F): I1 and I2 are incentres, not excentres; without them the
%            conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2012_g3,conjecture,
    ! [O1,A,C,I1,O2,B,I2,F,E,D] :
      ( ( (circumcenter(O1,A,C,I1))
        & (circumcenter(O2,B,C,I2))
        & collinear(F,A,B)
        & collinear(E,A,C)
        & collinear(D,B,C)
        & fullAngle(A,E,A,I1) = fullAngle(A,I1,A,F)
        & fullAngle(A,E,E,I1) = fullAngle(E,I1,E,F)
        & fullAngle(A,F,F,I1) = fullAngle(F,I1,E,F)
        & fullAngle(B,D,B,I2) = fullAngle(B,I2,B,F)
        & fullAngle(B,D,D,I2) = fullAngle(D,I2,D,F)
        & fullAngle(B,F,F,I2) = fullAngle(F,I2,D,F)
        & perpendicular(A,B,C,F)
        & perpendicular(A,C,B,E)
        & perpendicular(A,D,B,C)
        & not_collinear(A,B,C)
        & not_collinear(A,C,I1)
        & not_collinear(A,E,F)
        & not_collinear(B,C,I2)
        & not_collinear(B,D,F)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,I1)
        & not_collinear(A,B,O1)
        & not_collinear(A,B,I2)
        & not_collinear(A,B,O2)
        & not_collinear(A,C,D)
        & not_collinear(A,C,F)
        & not_collinear(A,C,O1)
        & not_collinear(A,C,I2)
        & not_collinear(A,C,O2)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,D,I1)
        & not_collinear(A,D,O1)
        & not_collinear(A,D,I2)
        & not_collinear(A,D,O2)
        & not_collinear(A,E,I1)
        & not_collinear(A,E,O1)
        & not_collinear(A,E,I2)
        & not_collinear(A,E,O2)
        & not_collinear(A,F,I1)
        & not_collinear(A,F,O1)
        & not_collinear(A,F,I2)
        & not_collinear(A,F,O2)
        & not_collinear(A,I1,O1)
        & not_collinear(A,I1,I2)
        & not_collinear(A,I1,O2)
        & not_collinear(A,O1,I2)
        & not_collinear(A,O1,O2)
        & not_collinear(A,I2,O2)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,C,I1)
        & not_collinear(B,C,O1)
        & not_collinear(B,C,O2)
        & not_collinear(B,D,E)
        & not_collinear(B,D,I1)
        & not_collinear(B,D,O1)
        & not_collinear(B,D,I2)
        & not_collinear(B,D,O2)
        & not_collinear(B,E,F)
        & not_collinear(B,E,I1)
        & not_collinear(B,E,O1)
        & not_collinear(B,E,I2)
        & not_collinear(B,E,O2)
        & not_collinear(B,F,I1)
        & not_collinear(B,F,O1)
        & not_collinear(B,F,I2)
        & not_collinear(B,F,O2)
        & not_collinear(B,I1,O1)
        & not_collinear(B,I1,I2)
        & not_collinear(B,I1,O2)
        & not_collinear(B,O1,I2)
        & not_collinear(B,O1,O2)
        & not_collinear(B,I2,O2)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,I1)
        & not_collinear(C,D,O1)
        & not_collinear(C,D,I2)
        & not_collinear(C,D,O2)
        & not_collinear(C,E,F)
        & not_collinear(C,E,I1)
        & not_collinear(C,E,O1)
        & not_collinear(C,E,I2)
        & not_collinear(C,E,O2)
        & not_collinear(C,F,I1)
        & not_collinear(C,F,O1)
        & not_collinear(C,F,I2)
        & not_collinear(C,F,O2)
        & not_collinear(C,I1,O1)
        & not_collinear(C,I1,I2)
        & not_collinear(C,I1,O2)
        & not_collinear(C,O1,I2)
        & not_collinear(C,O1,O2)
        & not_collinear(C,I2,O2)
        & not_collinear(D,E,F)
        & not_collinear(D,E,I1)
        & not_collinear(D,E,O1)
        & not_collinear(D,E,I2)
        & not_collinear(D,E,O2)
        & not_collinear(D,F,I1)
        & not_collinear(D,F,O1)
        & not_collinear(D,F,I2)
        & not_collinear(D,F,O2)
        & not_collinear(D,I1,O1)
        & not_collinear(D,I1,I2)
        & not_collinear(D,I1,O2)
        & not_collinear(D,O1,I2)
        & not_collinear(D,O1,O2)
        & not_collinear(D,I2,O2)
        & not_collinear(E,F,I1)
        & not_collinear(E,F,O1)
        & not_collinear(E,F,I2)
        & not_collinear(E,F,O2)
        & not_collinear(E,I1,O1)
        & not_collinear(E,I1,I2)
        & not_collinear(E,I1,O2)
        & not_collinear(E,O1,I2)
        & not_collinear(E,O1,O2)
        & not_collinear(E,I2,O2)
        & not_collinear(F,I1,O1)
        & not_collinear(F,I1,I2)
        & not_collinear(F,I1,O2)
        & not_collinear(F,O1,I2)
        & not_collinear(F,O1,O2)
        & not_collinear(F,I2,O2)
        & not_collinear(I1,O1,I2)
        & not_collinear(I1,O1,O2)
        & not_collinear(I1,I2,O2)
        & not_collinear(O1,I2,O2)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,I1)
        & not_equal(A,O1)
        & not_equal(A,I2)
        & not_equal(A,O2)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,I1)
        & not_equal(B,O1)
        & not_equal(B,I2)
        & not_equal(B,O2)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,I1)
        & not_equal(C,O1)
        & not_equal(C,I2)
        & not_equal(C,O2)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,I1)
        & not_equal(D,O1)
        & not_equal(D,I2)
        & not_equal(D,O2)
        & not_equal(E,F)
        & not_equal(E,I1)
        & not_equal(E,O1)
        & not_equal(E,I2)
        & not_equal(E,O2)
        & not_equal(F,I1)
        & not_equal(F,O1)
        & not_equal(F,I2)
        & not_equal(F,O2)
        & not_equal(I1,O1)
        & not_equal(I1,I2)
        & not_equal(I1,O2)
        & not_equal(O1,I2)
        & not_equal(O1,O2)
        & not_equal(I2,O2)
        & sameOrientation(A,E,I1,A,E,F)
        & sameOrientation(E,F,I1,A,E,F)
        & sameOrientation(F,A,I1,A,E,F)
        & sameOrientation(B,D,I2,B,D,F)
        & sameOrientation(D,F,I2,B,D,F)
        & sameOrientation(F,B,I2,B,D,F) )
     => ( parallel(O1,O2,I1,I2) ) ) ).
