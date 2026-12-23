%------------------------------------------------------------------------------
% File     : imo_sl_2003_g5 (original name: imo_sl_2003_g5, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2003, G5
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABI$; $D$, $A$, $B$ are collinear; $E$, $A$, $B$ are
%            collinear; $F$, $A$, $C$ are collinear; $G$, $B$, $C$ are collinear; $X$, $D$, $F$ are collinear;
%            $X$, $E$, $G$ are collinear; $AC = BC$; $OP = IO$; $\angle[AB,AI] = \angle[AI,AC]$;
%            $\angle[AB,BI] = \angle[BI,BC]$; $\angle[AC,CI] = \angle[CI,BC]$; $AB \parallel GP$;
%            $AC \parallel DP$; $EP \parallel BC$; $FP \parallel AB$. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $I$ are not collinear, $A$, $B$, $P$ are not collinear, \ldots (51 in all).
%            Order and orientation: $ADF$ and $EGP$ have the same orientation; \ldots (4 in all). Then $X$,
%            $A$, $B$, $C$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2003_g5
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo; Larus 82d3d2c9 + ADGlib renames, all axioms), 200 s, 48-core server: 5.6 s;
%            the proofs are checked by Rocq 9.3 (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 4.3 s / 4.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   11
%            Number of premises      :   71 (  16 main;   51 non-degeneracy;    4 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, fullAngle = ..., parallel,
%                                      sameOrientation, not_collinear, not_equal, concyclic
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid dataset imo_sl.txt: Collection of 172 problems from old IMO exams or IMO shortlists
%            gathered by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of
%            problems for the new system. The ones that could not be solved by DDAR alone were filtered and
%            added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: c a b = iso_triangle c a b; i = incenter i c a b; o = circle o a i b; p =
%            on_circle p o i; d = on_pline d p c a, on_line d a b; e = on_pline e p c b, on_line e a b; f =
%            on_pline f p a b, on_line f c a; g = on_pline g p a b, on_line g c b; x = intersection_ll x d f e
%            g ? cyclic x a b c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by Larus/geo (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 246 -> 71.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2003_g5,conjecture,
    ! [O,A,B,I,D,E,F,C,G,X,P] :
      ( ( circumcenter(O,A,B,I)
        & collinear(D,A,B)
        & collinear(E,A,B)
        & collinear(F,A,C)
        & collinear(G,B,C)
        & collinear(X,D,F)
        & collinear(X,E,G)
        & congruent(A,C,B,C)
        & congruent(O,P,I,O)
        & fullAngle(A,B,A,I) = fullAngle(A,I,A,C)
        & fullAngle(A,B,B,I) = fullAngle(B,I,B,C)
        & fullAngle(A,C,C,I) = fullAngle(C,I,B,C)
        & parallel(A,B,G,P)
        & parallel(A,C,D,P)
        & parallel(E,P,B,C)
        & parallel(F,P,A,B)
        & sameOrientation(A,D,F,E,G,P)
        & sameOrientation(A,C,I,B,I,C)
        & sameOrientation(B,E,G,E,P,G)
        & sameOrientation(C,G,X,E,X,P)
        & not_collinear(A,B,C)
        & not_collinear(A,B,I)
        & not_collinear(A,B,P)
        & not_collinear(A,D,F)
        & not_collinear(A,E,F)
        & not_collinear(A,E,X)
        & not_collinear(A,F,X)
        & not_collinear(B,C,X)
        & not_collinear(B,D,P)
        & not_collinear(B,E,G)
        & not_collinear(B,G,P)
        & not_collinear(D,E,X)
        & not_collinear(F,P,X)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(D,F)
        & not_equal(E,G)
        & not_equal(I,O)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,I)
        & not_equal(A,O)
        & not_equal(A,P)
        & not_equal(A,X)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,G)
        & not_equal(B,I)
        & not_equal(B,O)
        & not_equal(B,P)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(C,I)
        & not_equal(C,X)
        & not_equal(D,E)
        & not_equal(D,G)
        & not_equal(D,P)
        & not_equal(D,X)
        & not_equal(E,F)
        & not_equal(E,P)
        & not_equal(E,X)
        & not_equal(F,G)
        & not_equal(F,P)
        & not_equal(F,X)
        & not_equal(G,P)
        & not_equal(G,X)
        & not_equal(I,P)
        & not_equal(O,P)
        & not_equal(P,X) )
     => ( (concyclic(X,A,B,C)) ) ) ).
