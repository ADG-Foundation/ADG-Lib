%------------------------------------------------------------------------------
% File     : 7_Book_00EE_05_E051-19 (original name: 7_Book/00EE/05/E051-19.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/05/E051-19
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the circumcenter of $ACB$; $C$, $E$, $B$ are collinear; $DF = DA$;
%            $\angle[CA,CF] = \angle[CF,CE]$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $F$
%            are not collinear, $A$, $C$, $F$ are not collinear, \ldots (15 in all). Then $AF = FB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/05/E051-19.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 0.2 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            118.1 s / 124.8 s; 24 / 48 cores: 17.6 s / 5.9 s; tuned 24-strategy portfolio, 24 cores: 3.5 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   19 (   4 main;   15 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, fullAngle = ..., not_collinear,
%                                      not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; TRIANGLE A B C; CIRCUMCENTER D A C B; ON_LINE E B C;
%            ON_CIRCLE F D A; EQANGLE A C F F C E
%          : JGEX goal: SHOW: EQDISTANCE A F F B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 38 -> 19.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_05_e051_19,conjecture,
    ! [D,A,C,B,E,F] :
      ( ( circumcenter(D,A,C,B)
        & collinear(C,E,B)
        & congruent(D,F,D,A)
        & fullAngle(C,A,C,F) = fullAngle(C,F,C,E)
        & not_collinear(A,B,C)
        & not_collinear(A,B,F)
        & not_collinear(A,C,F)
        & not_equal(E,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,F) )
     => ( congruent(A,F,F,B) ) ) ).
