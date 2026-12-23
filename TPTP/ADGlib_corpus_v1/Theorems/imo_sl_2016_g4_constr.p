%------------------------------------------------------------------------------
% File     : imo_sl_2016_g4_constr (original name: imo_sl_2016_g4_constr, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2016, G4 (constr)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $BDE$; $D$, $A$, $C$ are collinear; $F$, $A$, $C$ are
%            collinear; $I$, $A$, $E$ are collinear; $I$, $B$, $D$ are collinear; $AC = AB$; $AI = AJ$;
%            $CI = CJ$; $EF = CE$; $\angle[AB,AI] = \angle[AI,AC]$; $\angle[AB,BI] = \angle[BI,BC]$;
%            $\angle[AC,CI] = \angle[CI,BC]$; $AC \perp DE$; $AC \perp IJ$. Non-degeneracy: $A$, $B$, $C$ are
%            not collinear, $A$, $D$, $I$ are not collinear, $B$, $D$, $E$ are not collinear, \ldots (38 in
%            all). Order and orientation: $BCJ$ and $DJF$ have the same orientation; \ldots (5 in all). Then
%            $BO = JO$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2016_g4_constr
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 1.5 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.4 s / 2.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 134.5 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   57 (  14 main;   38 non-degeneracy;    5 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, fullAngle = ..., perpendicular,
%                                      sameOrientation, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid statement: a b c = iso_triangle a b c; i = incenter i a b c; d = intersection_ll d b i a
%            c; e = intersection_lt e a i d a c; j = reflect j i a c; o = circle o b d e; f = on_line f a c,
%            on_circle f e c ? cong o j o b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_shortlist to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 140 -> 57.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2016_g4_constr,conjecture,
    ! [O,B,D,E,A,C,F,I,J] :
      ( ( circumcenter(O,B,D,E)
        & collinear(D,A,C)
        & collinear(F,A,C)
        & collinear(I,A,E)
        & collinear(I,B,D)
        & congruent(A,C,A,B)
        & congruent(A,I,A,J)
        & congruent(C,I,C,J)
        & congruent(E,F,C,E)
        & fullAngle(A,B,A,I) = fullAngle(A,I,A,C)
        & fullAngle(A,B,B,I) = fullAngle(B,I,B,C)
        & fullAngle(A,C,C,I) = fullAngle(C,I,B,C)
        & perpendicular(A,C,D,E)
        & perpendicular(A,C,I,J)
        & sameOrientation(B,C,J,D,J,F)
        & sameOrientation(C,D,I,C,J,D)
        & sameOrientation(A,B,I,A,I,C)
        & sameOrientation(B,D,F,D,J,F)
        & sameOrientation(B,E,I,C,I,E)
        & not_collinear(A,B,C)
        & not_collinear(A,D,I)
        & not_collinear(B,D,E)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,C,E)
        & not_collinear(A,D,J)
        & not_collinear(A,E,F)
        & not_collinear(B,C,D)
        & not_collinear(B,C,I)
        & not_collinear(C,D,I)
        & not_collinear(C,E,F)
        & not_collinear(D,E,J)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(B,D)
        & not_equal(C,E)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,F)
        & not_equal(A,I)
        & not_equal(A,J)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,I)
        & not_equal(B,J)
        & not_equal(C,D)
        & not_equal(C,F)
        & not_equal(C,I)
        & not_equal(C,J)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,I)
        & not_equal(D,J)
        & not_equal(E,F)
        & not_equal(E,I)
        & not_equal(I,J) )
     => ( congruent(B,O,J,O) ) ) ).
