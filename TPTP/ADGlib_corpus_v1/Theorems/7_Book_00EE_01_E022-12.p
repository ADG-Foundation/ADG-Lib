%------------------------------------------------------------------------------
% File     : 7_Book_00EE_01_E022-12 (original name: 7_Book/00EE/01/E022-12.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/01/E022-12
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $B$, $D$, $A$ are collinear; $\angle[CA,CD] = \angle[CD,CB]$; $E$ is the circumcenter
%            of $ABC$; $CF \perp CE$; $DF \parallel AC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $C$,
%            $D$, $F$ are not collinear, $D \neq A$, \ldots (13 in all). Then $CF = DB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/01/E022-12.gex
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 0.4 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 58.0 s / 13.6 s; tuned 24-strategy portfolio, 24 cores: 2.4 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   18 (   5 main;   13 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, fullAngle = ..., circumcenter, perpendicular, parallel,
%                                      not_collinear, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; TRIANGLE A B C; ON_LINE D A B; EQANGLE A C D D C B;
%            CIRCUMCENTER E A B C; ON_TLINE C F C E; ON_PLINE D F A C
%          : JGEX goal: SHOW: EQDISTANCE C F D B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Moved: 2026-12-16 from Unknown/newclid_failed to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 39 -> 18.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_01_e022_12,conjecture,
    ! [B,D,A,C,E,F] :
      ( ( collinear(B,D,A)
        & fullAngle(C,A,C,D) = fullAngle(C,D,C,B)
        & circumcenter(E,A,B,C)
        & perpendicular(C,F,C,E)
        & parallel(D,F,A,C)
        & not_collinear(A,B,C)
        & not_collinear(C,D,F)
        & not_equal(D,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,F) )
     => ( congruent(C,F,D,B) ) ) ).
