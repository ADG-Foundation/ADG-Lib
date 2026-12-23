%------------------------------------------------------------------------------
% File     : gclc_thm_0336_Example136 (original name: thm_0336_Example136.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 136 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_area_method.ax).
% English  : Assume that $\angle[CA,CK] = \angle[CK,CB]$; $BK \perp KC$; $C$, $K$, $J$ are collinear;
%            $AJ \perp JC$; $F$, $A$, $B$ are collinear; $C$, $K$, $F$ are collinear; $C$, $J$, $F$ are
%            collinear. Non-degeneracy: $A$, $C$, $J$ are not collinear, $A$, $J$, $F$ are not collinear,
%            $A \neq B$, \ldots (15 in all). Order and orientation: $K$ lies strictly between $C$ and $F$.
%            Then \texttt{harmonic(C,F,J,K)}.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0336_Example136.gcl
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 0.2 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 1.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 11.8 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   23 (   7 main;   15 non-degeneracy;    1 order/orientation)
%            Predicates used         : fullAngle = ..., perpendicular, collinear, not_collinear,
%                                      not_equal, harmonic, between
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 30; point B 90 30; point C 70 80; line c A B; bis s A C B;
%            foot K B s; foot J A s; intersec F c s
%          : Translated automatically.
%          : Added: 2026-11-14 newly translated: extended (foot on / line perpendicular to a bisector, an
%            unused point coinciding with another one dropped, and the goal forms: cot = 0, products of signed
%            ratios, a constant times products of segments (squared distances), tangent addition as full
%            angles).
%          : 2026-11-23 proved in parts (the steps of a hand-reconstructed area-method proof) and as a whole with
%            only the needed axioms (see _needed_axioms); not proved with ADGlib + ADGlib_area_method (casc, 600
%            s); moved from Unknown/gclc; premises cut via the step proofs: 42 -> 25. Added premise
%            between(C,K,F), read off the GCLC drawing (GCLC constructions give no order).
%          : 2026-11-25 premises: ground cut with the needed axioms (points as constants, each premise a
%            hypothesis) 25 -> 23.
%          : Moved: 2026-12-16 from Unknown/vampire_proved_in_parts to Theorems: proved by ADGlibProver (see the Proved line).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
fof(gclc_thm_0336_example136,conjecture,
    ! [C,A,K,B,J,F] :
      ( ( between(C,K,F)
        & fullAngle(C,A,C,K) = fullAngle(C,K,C,B)
        & perpendicular(B,K,K,C)
        & collinear(C,K,J)
        & perpendicular(A,J,J,C)
        & collinear(F,A,B)
        & collinear(C,K,F)
        & collinear(C,J,F)
        & not_collinear(A,C,J)
        & not_collinear(A,J,F)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,J)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(B,K)
        & not_equal(B,F)
        & not_equal(C,K)
        & not_equal(C,J)
        & not_equal(C,F)
        & not_equal(K,J)
        & not_equal(K,F)
        & not_equal(J,F) )
     => ( harmonic(C,F,J,K) ) ) ).
