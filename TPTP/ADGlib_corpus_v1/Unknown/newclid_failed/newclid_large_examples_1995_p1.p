%------------------------------------------------------------------------------
% File     : newclid_large_examples_1995_p1.p (original name: 1995_p1, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Newclid large_examples.txt, entry 1995_p1 (not IMO 1995 Problem 1): AT = 2BC when the angle A is 30 degrees
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AC] = 30^\circ$; $T$, $H$, $M$ are collinear; $MT = HM$; $M$ is the
%            midpoint of $BC$; $AB \perp CH$; $AC \perp BH$; $AH \perp BC$. Non-degeneracy: $A$, $B$, $C$ are
%            not collinear, $A$, $B$, $H$ are not collinear, $A$, $B$, $M$ are not collinear, \ldots (33 in
%            all). Then $\frac{AT}{BC} = \frac{2}{1}$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry 1995_p1
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   40 (   7 main;   33 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., collinear, congruent, midpoint, perpendicular,
%                                      not_collinear, not_equal, ratio = ...
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: a b = segment a b; c = s_angle b a c 30o; h = orthocenter h a b c; m =
%            midpoint m b c; t = eqdistance t m m h, on_line t h m ? rconst a t b c 2/1; perp h a b c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-19 from Unknown/IMO_newclid to Unknown/newclid_failed, renamed from
%            imo_1995_p1_adapted__v2.p: despite its name, the entry is not IMO 1995 Problem 1 (T is the
%            reflection of the orthocentre H in the midpoint M of BC, i.e. the antipode of A, so AT = 2R = 2BC);
%            Newclid (commit ac65507, 5 s) does not prove it (it stops with an error).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_newclid_large_examples_1995_p1,conjecture,
    ! [A,B,C,T,H,M] :
      ( ( fullAngle(A,B,A,C) = deg_30
        & collinear(T,H,M)
        & congruent(M,T,H,M)
        & midpoint(M,B,C)
        & perpendicular(A,B,C,H)
        & perpendicular(A,C,B,H)
        & perpendicular(A,H,B,C)
        & not_collinear(A,B,C)
        & not_collinear(A,B,H)
        & not_collinear(A,B,M)
        & not_collinear(A,B,T)
        & not_collinear(A,C,H)
        & not_collinear(A,C,M)
        & not_collinear(A,C,T)
        & not_collinear(A,H,M)
        & not_collinear(A,H,T)
        & not_collinear(A,M,T)
        & not_collinear(B,C,H)
        & not_collinear(B,C,T)
        & not_collinear(B,H,M)
        & not_collinear(B,H,T)
        & not_collinear(B,M,T)
        & not_collinear(C,H,M)
        & not_collinear(C,H,T)
        & not_collinear(C,M,T)
        & not_equal(H,M)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(A,C)
        & not_equal(A,H)
        & not_equal(A,M)
        & not_equal(A,T)
        & not_equal(B,H)
        & not_equal(B,M)
        & not_equal(B,T)
        & not_equal(C,H)
        & not_equal(C,M)
        & not_equal(C,T)
        & not_equal(H,T)
        & not_equal(M,T) )
     => ( ratio(length(A,T),length(B,C)) = r_2_1 ) ) ).
