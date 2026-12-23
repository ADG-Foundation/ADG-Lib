%------------------------------------------------------------------------------
% File     : imo_sl_2020_g6c (original name: imo_sl_2020_g6c, larger_imo_eval.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2020, G6c
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ADI$; $W$ is the circumcenter of $EFIA$; $E$, $A$, $D$
%            are collinear; $F$, $A$, $D$ are collinear; $D$, $B$, $C$ are collinear; $IA$, $B$, $E$ are
%            collinear; $IA$, $C$, $F$ are collinear; $IAW = TW$; $T$, $B$, $C$, $I$ are concyclic;
%            $\angle[AB,AI] = \angle[AI,AC]$; $\angle[AB,AIA] = \angle[AIA,AC]$;
%            $\angle[AB,BI] = \angle[BI,BC]$; $\angle[AB,BIA] = \angle[BIA,BC]$;
%            $\angle[AC,CI] = \angle[CI,BC]$; $\angle[AC,CIA] = \angle[CIA,BC]$; $BC \perp DI$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $D$, $I$ are not collinear, $B$, $C$, $I$
%            are not collinear, \ldots (53 in all). Then $W$, $O$, $T$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/larger_imo_eval.txt, entry imo_sl_2020_g6c
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, SInE -e2), 40 s, one core: 5.8 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 33.0 s / 37.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   11
%            Number of premises      :   69 (  16 main;   53 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, concyclic, fullAngle = ...,
%                                      perpendicular, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset larger_imo_eval.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; i = incenter i a b c; ia = excenter ia a b c; d = foot
%            d i b c; e = intersection_ll e a d b ia; f = intersection_ll f a d c ia; o = circle o a i d; w =
%            circle w ia e f; t = on_circle t w ia, on_circum t b c i ? coll t o w
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 234 -> 69.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2020_g6c,conjecture,
    ! [O,A,D,I,W,E,F,IA,B,C,T] :
      ( ( circumcenter(O,A,D,I)
        & circumcenter(W,E,F,IA)
        & collinear(E,A,D)
        & collinear(F,A,D)
        & collinear(D,B,C)
        & collinear(IA,B,E)
        & collinear(IA,C,F)
        & congruent(IA,W,T,W)
        & concyclic(T,B,C,I)
        & fullAngle(A,B,A,I) = fullAngle(A,I,A,C)
        & fullAngle(A,B,A,IA) = fullAngle(A,IA,A,C)
        & fullAngle(A,B,B,I) = fullAngle(B,I,B,C)
        & fullAngle(A,B,B,IA) = fullAngle(B,IA,B,C)
        & fullAngle(A,C,C,I) = fullAngle(C,I,B,C)
        & fullAngle(A,C,C,IA) = fullAngle(C,IA,B,C)
        & perpendicular(B,C,D,I)
        & not_collinear(A,B,C)
        & not_collinear(A,D,I)
        & not_collinear(B,C,I)
        & not_collinear(E,F,IA)
        & not_collinear(A,I,T)
        & not_collinear(B,C,IA)
        & not_collinear(B,D,T)
        & not_collinear(B,I,T)
        & not_collinear(B,I,IA)
        & not_collinear(B,T,IA)
        & not_collinear(C,I,T)
        & not_collinear(C,I,IA)
        & not_collinear(D,E,T)
        & not_collinear(E,F,T)
        & not_collinear(E,T,IA)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(C,F)
        & not_equal(IA,W)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,I)
        & not_equal(A,O)
        & not_equal(A,T)
        & not_equal(A,IA)
        & not_equal(B,D)
        & not_equal(B,I)
        & not_equal(B,T)
        & not_equal(B,IA)
        & not_equal(C,D)
        & not_equal(C,I)
        & not_equal(C,T)
        & not_equal(C,IA)
        & not_equal(D,E)
        & not_equal(D,I)
        & not_equal(D,O)
        & not_equal(D,T)
        & not_equal(E,F)
        & not_equal(E,T)
        & not_equal(E,W)
        & not_equal(E,IA)
        & not_equal(F,T)
        & not_equal(F,W)
        & not_equal(F,IA)
        & not_equal(I,O)
        & not_equal(I,T)
        & not_equal(I,IA)
        & not_equal(O,T)
        & not_equal(T,W)
        & not_equal(T,IA) )
     => ( collinear(W,O,T) ) ) ).
