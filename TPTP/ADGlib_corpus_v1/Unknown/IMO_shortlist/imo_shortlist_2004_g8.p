%------------------------------------------------------------------------------
% File     : imo_shortlist_2004_g8 (original name: imo_shortlist_2004_g8, new_problems.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2004, G8
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $A$, $C$ are collinear; $E$, $A$, $D$ are collinear; $E$, $B$, $C$ are
%            collinear; $F$, $B$, $D$ are collinear; $D$, $A$, $B$, $C$ are concyclic; $N$, $A$, $B$, $M$ are
%            concyclic; $\frac{AM}{AN} = \frac{BM}{BN}$; $M$ is the midpoint of $CD$. Non-degeneracy: $A$,
%            $B$, $D$ are not collinear, $A$, $B$, $M$ are not collinear, $A$, $B$, $C$ are not collinear,
%            \ldots (78 in all). Then $N$, $E$, $F$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/new_problems.txt, entry imo_shortlist_2004_g8
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   86 (   8 main;   78 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, concyclic, ratio = ..., midpoint, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset new_problems.txt: Collection of problems that could not be tested on the original
%            AG1, but that could be addressed by the original development of Newclid.
%          : Newclid statement: a b d = triangle a b d; c = on_circum c a b d; e = on_line e a d, on_line e b
%            c; f = on_line f a c, on_line f b d; m = midpoint m c d; n = on_circum n a b m, eqratio6 n a b a
%            m b m ? coll e f n
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_shortlist_2004_g8,conjecture,
    ! [F,A,C,E,D,B,N,M] :
      ( ( collinear(F,A,C)
        & collinear(E,A,D)
        & collinear(E,B,C)
        & collinear(F,B,D)
        & (concyclic(D,A,B,C))
        & (concyclic(N,A,B,M))
        & ratio(length(A,M),length(A,N)) = ratio(length(B,M),length(B,N))
        & midpoint(M,C,D)
        & not_collinear(A,B,D)
        & not_collinear(A,B,M)
        & not_collinear(A,B,C)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,B,N)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,M)
        & not_collinear(A,C,N)
        & not_collinear(A,D,F)
        & not_collinear(A,D,M)
        & not_collinear(A,D,N)
        & not_collinear(A,E,F)
        & not_collinear(A,E,M)
        & not_collinear(A,E,N)
        & not_collinear(A,F,M)
        & not_collinear(A,F,N)
        & not_collinear(A,M,N)
        & not_collinear(B,C,D)
        & not_collinear(B,C,F)
        & not_collinear(B,C,M)
        & not_collinear(B,C,N)
        & not_collinear(B,D,E)
        & not_collinear(B,D,M)
        & not_collinear(B,D,N)
        & not_collinear(B,E,F)
        & not_collinear(B,E,M)
        & not_collinear(B,E,N)
        & not_collinear(B,F,M)
        & not_collinear(B,F,N)
        & not_collinear(B,M,N)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,N)
        & not_collinear(C,E,F)
        & not_collinear(C,E,M)
        & not_collinear(C,E,N)
        & not_collinear(C,F,M)
        & not_collinear(C,F,N)
        & not_collinear(C,M,N)
        & not_collinear(D,E,F)
        & not_collinear(D,E,M)
        & not_collinear(D,E,N)
        & not_collinear(D,F,M)
        & not_collinear(D,F,N)
        & not_collinear(D,M,N)
        & not_collinear(E,F,M)
        & not_collinear(E,M,N)
        & not_collinear(F,M,N)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,D)
        & (not_equal(A,M))
        & (not_equal(B,M))
        & (not_equal(C,D))
        & not_equal(A,B)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,N)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,N)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,M)
        & not_equal(C,N)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,M)
        & not_equal(D,N)
        & not_equal(E,F)
        & not_equal(E,M)
        & not_equal(E,N)
        & not_equal(F,M)
        & not_equal(F,N)
        & not_equal(M,N) )
     => ( collinear(N,E,F) ) ) ).
