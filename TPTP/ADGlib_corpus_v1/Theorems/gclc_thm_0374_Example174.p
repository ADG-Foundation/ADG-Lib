%------------------------------------------------------------------------------
% File     : gclc_thm_0374_Example174 (original name: thm_0374_Example174.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 174 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_area_method.ax).
% English  : Assume that $D$, $A$, $K$ are collinear; $OA = OK$; $CD \perp AK$; $OC = OA$; $BD \perp AK$;
%            $OB = OA$; $H$, $C$, $E$ are collinear; $H$, $A$, $K$ are collinear; $E$ is the foot of the
%            perpendicular from $C$ to $AB$. Non-degeneracy: $K$, $D$, $C$ are not collinear, $A \neq K$,
%            $A \neq B$, \ldots (10 in all). Then $D$ is the midpoint of $HK$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0374_Example174.gcl
%
% Status   : Theorem
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 1.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 180.5 s; tuned 24-strategy portfolio, 24 cores: 11.7 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   19 (   9 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, perpendicular, foot, not_collinear, not_equal,
%                                      midpoint
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 30; point K 90 30; online D A K; line a A K; perp c D a;
%            med o A K; point X 24 33; line x A X; intersec O o x; circle k O A; intersec2 C B c k;
%            line b A B; foot E C b; line hc C E; intersec H hc a
%          : Translated automatically.
%          : 2026-11-25 proved in parts: all 26 steps of Newclid's proof proved by Vampire (2026-11-13 on a
%            laptop; the 4 failed ones again on 2026-11-24 on a 48-core server, 300 s); as a whole not proved on
%            that server (casc 1000 s, 2026-11-24; urr: memory limit, 2026-11-25); moved from Unknown/gclc.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 122 -> 19.
fof(gclc_thm_0374_example174,conjecture,
    ! [D,A,K,O,C,B,H,E] :
      ( ( collinear(D,A,K)
        & congruent(O,A,O,K)
        & perpendicular(C,D,A,K)
        & congruent(O,C,O,A)
        & perpendicular(B,D,A,K)
        & congruent(O,B,O,A)
        & collinear(H,C,E)
        & collinear(H,A,K)
        & foot(E,C,A,B)
        & not_collinear(K,D,C)
        & not_equal(A,K)
        & not_equal(A,B)
        & not_equal(C,E)
        & not_equal(A,O)
        & not_equal(K,H)
        & not_equal(D,C)
        & not_equal(D,B)
        & not_equal(D,H)
        & not_equal(C,B) )
     => ( midpoint(D,H,K) ) ) ).
