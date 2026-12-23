%------------------------------------------------------------------------------
% File     : 7_Book_00EE_01_E022-9 (original name: 7_Book/00EE/01/E022-9.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/01/E022-9
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the circumcenter of $BAC$; $C$, $E$, $A$ are collinear;
%            $\angle[BC,BE] = \angle[BE,BA]$; $E$, $F$, $B$ are collinear; $DF = DB$; $FG \perp DF$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $F$ are not collinear, $A$, $C$, $F$
%            are not collinear, \ldots (18 in all). Then $FG \parallel AC$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/01/E022-9.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 0.4 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 10.7 s / 5.7 s; tuned 24-strategy portfolio, 24 cores: 4.0 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   24 (   6 main;   18 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, fullAngle = ..., congruent, perpendicular,
%                                      not_collinear, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRIANGLE A B C; TRIANGLE B C A; CIRCUMCENTER D B A C;
%            ON_LINE E A C; EQANGLE C B E E B A; INTERSECTION_LC F B E D B; ON_TLINE F G D F
%          : JGEX goal: SHOW: PARALLEL F G A C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 60 -> 24.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_01_e022_9,conjecture,
    ! [D,B,A,C,E,F,G] :
      ( ( circumcenter(D,B,A,C)
        & collinear(C,E,A)
        & fullAngle(B,C,B,E) = fullAngle(B,E,B,A)
        & collinear(E,F,B)
        & congruent(D,F,D,B)
        & perpendicular(F,G,D,F)
        & not_collinear(A,B,C)
        & not_collinear(A,B,F)
        & not_collinear(A,C,F)
        & not_collinear(B,C,F)
        & not_equal(E,A)
        & not_equal(F,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,F)
        & not_equal(F,G) )
     => ( parallel(F,G,A,C) ) ) ).
