%------------------------------------------------------------------------------
% File     : imo_sl_2007_g1 (original name: imo_sl_2007_g1, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2007, G1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $R$, $C$, $P$ are collinear; $R$, $C$, $Q$ are
%            collinear; $X$, $C$, $R$ are collinear; $Y$, $C$, $R$ are collinear; $AQ = CQ$; $CP = BP$;
%            $OR = AO$; $\angle[AC,CR] = \angle[CR,BC]$; $S$ is the midpoint of $BC$; $T$ is the midpoint of
%            $AC$; $CR \perp SY$; $CR \perp TX$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$,
%            $R$ are not collinear, $A$, $C$, $R$ are not collinear, \ldots (36 in all). Then
%            $\frac{PR}{QR} = \frac{TX}{SY}$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2007_g1
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 3.8 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.4 s / 3.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 124.9 s.
% Syntax   : Number of points        :   11
%            Number of premises      :   49 (  13 main;   36 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, fullAngle = ..., midpoint,
%                                      perpendicular, not_collinear, not_equal, ratio = ...
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid dataset imo_sl.txt: Collection of 172 problems from old IMO exams or IMO shortlists
%            gathered by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of
%            problems for the new system. The ones that could not be solved by DDAR alone were filtered and
%            added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; r = angle_bisector r a c b,
%            on_circle r o a; t = midpoint t a c; s = midpoint s b c; p = on_line p c r, on_bline p b c; q =
%            on_line q c r, on_bline q a c; x = foot x t c r; y = foot y s c r ? eqratio x t y s p r q r
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 218 -> 49.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2007_g1,conjecture,
    ! [O,A,B,C,R,P,Q,X,Y,S,T] :
      ( ( circumcenter(O,A,B,C)
        & collinear(R,C,P)
        & collinear(R,C,Q)
        & collinear(X,C,R)
        & collinear(Y,C,R)
        & congruent(A,Q,C,Q)
        & congruent(C,P,B,P)
        & congruent(O,R,A,O)
        & fullAngle(A,C,C,R) = fullAngle(C,R,B,C)
        & midpoint(S,B,C)
        & midpoint(T,A,C)
        & perpendicular(C,R,S,Y)
        & perpendicular(C,R,T,X)
        & not_collinear(A,B,C)
        & not_collinear(A,B,R)
        & not_collinear(A,C,R)
        & not_collinear(A,Q,R)
        & not_collinear(B,C,P)
        & not_collinear(B,C,R)
        & not_collinear(C,S,Y)
        & not_collinear(C,T,X)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(C,R)
        & not_equal(A,C)
        & not_equal(A,O)
        & not_equal(B,C)
        & not_equal(A,B)
        & not_equal(A,Q)
        & not_equal(A,R)
        & not_equal(A,T)
        & not_equal(B,O)
        & not_equal(B,P)
        & not_equal(B,R)
        & not_equal(B,S)
        & not_equal(C,O)
        & not_equal(C,S)
        & not_equal(C,T)
        & not_equal(C,X)
        & not_equal(C,Y)
        & not_equal(O,R)
        & not_equal(O,S)
        & not_equal(O,T)
        & not_equal(P,R)
        & not_equal(P,S)
        & not_equal(Q,R)
        & not_equal(S,T)
        & not_equal(S,Y)
        & not_equal(T,X) )
     => ( ratio(length(P,R),length(Q,R)) = ratio(length(T,X),length(S,Y)) ) ) ).
