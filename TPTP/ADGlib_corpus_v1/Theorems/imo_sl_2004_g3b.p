%------------------------------------------------------------------------------
% File     : imo_sl_2004_g3b (original name: imo_sl_2004_g3b, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2004, G3b
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$ is the circumcenter of $ABD$; $F$ is the circumcenter of $ACD$; $O$ is the
%            circumcenter of $ABC$; $G$, $A$, $B$ are collinear; $X$, $A$, $B$ are collinear; $H$, $A$, $C$
%            are collinear; $Y$, $A$, $C$ are collinear; $O$, $A$, $D$ are collinear; $D$, $B$, $C$ are
%            collinear; $AB = AH$; $AC = AG$; $BX = CX$; $XY = CX$; $XY = CY$. Non-degeneracy: $A$, $B$, $C$
%            are not collinear, $A$, $B$, $D$ are not collinear, $A$, $C$, $D$ are not collinear, \ldots (39
%            in all). Then $EF \perp FG$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2004_g3b
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, SInE -e2), 40 s, one core: 3.1 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 20.9 s / 21.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   11
%            Number of premises      :   53 (  14 main;   39 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, not_collinear, not_equal,
%                                      perpendicular
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid dataset imo_sl.txt: Collection of 172 problems from old IMO exams or IMO shortlists
%            gathered by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of
%            problems for the new system. The ones that could not be solved by DDAR alone were filtered and
%            added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: c x y = ieq_triangle c x y; b = on_circle b x c; a = on_line a x b, on_line a
%            y c; o = circle o a b c; d = intersection_ll d a o b c; e = circle e a b d; f = circle f a c d; g
%            = on_line g a b, on_circle g a c; h = on_line h a c, on_circle h a b ? perp e f f g
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 231 -> 53.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2004_g3b,conjecture,
    ! [E,A,B,D,F,C,O,G,X,H,Y] :
      ( ( circumcenter(E,A,B,D)
        & circumcenter(F,A,C,D)
        & circumcenter(O,A,B,C)
        & collinear(G,A,B)
        & collinear(X,A,B)
        & collinear(H,A,C)
        & collinear(Y,A,C)
        & collinear(O,A,D)
        & collinear(D,B,C)
        & congruent(A,B,A,H)
        & congruent(A,C,A,G)
        & congruent(B,X,C,X)
        & congruent(X,Y,C,X)
        & congruent(X,Y,C,Y)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,C,D)
        & not_collinear(A,C,F)
        & not_collinear(A,O,X)
        & not_collinear(C,O,X)
        & not_collinear(D,E,O)
        & not_collinear(D,F,O)
        & not_collinear(E,F,G)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,X)
        & not_equal(C,X)
        & not_equal(C,Y)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(A,O)
        & not_equal(A,X)
        & not_equal(A,Y)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,G)
        & not_equal(B,O)
        & not_equal(C,D)
        & not_equal(C,F)
        & not_equal(C,H)
        & not_equal(C,O)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,O)
        & not_equal(E,F)
        & not_equal(E,O)
        & not_equal(F,G)
        & not_equal(F,O)
        & not_equal(O,X)
        & not_equal(X,Y) )
     => ( perpendicular(E,F,F,G) ) ) ).
