%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_81-109_89 (original name: 6_GDD_FULL/81-109/89.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/81-109/89
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[BA,BI] = \angle[BI,BC]$; $\angle[CA,CI] = \angle[CI,CB]$; $C1$ is the
%            midpoint of $BA$; $A1$ is the midpoint of $CB$; $B1$ is the midpoint of $AC$; $P$ is the midpoint
%            of $IB$; $Q$ is the midpoint of $CI$; $N$ is the circumcenter of $PA1Q$. Non-degeneracy: $A1$,
%            $P$, $Q$ are not collinear, $A \neq B$, $A \neq C$, \ldots (9 in all). Then
%            $\angle[A1B1,A1N] = \angle[A1N,A1C1]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/81-109/89.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.463 s, urr 2.264 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.999 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.124 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.225 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.495 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.646 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.697 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.6 s / 1.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            56.0 s / 56.6 s; 24 / 48 cores: 6.3 s / 3.5 s; tuned 24-strategy portfolio, 24 cores: 1.4 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   17 (   8 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., midpoint, circumcenter, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C I C1 A1 B1 P Q N; TRIANGLE A B C; INCENTER I A B C; LINE B I;
%            LINE I A; LINE I C; MIDPOINT C1 B A; MIDPOINT A1 C B; MIDPOINT B1 A C; TRIANGLE C1 A1 B1;
%            MIDPOINT P I B; MIDPOINT Q C I; CIRCLE N P A1 Q; LINE N A1; LINE N Q
%          : JGEX goal: SHOW: EQANGLE B1 A1 N N A1 C1
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 15 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 15 -> 14.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

fof(c_6_gdd_full_81_109_89,conjecture,
    ! [B,A,I,C,C1,A1,B1,P,Q,N] :
      ( ( fullAngle(B,A,B,I) = fullAngle(B,I,B,C)
         & fullAngle(C,A,C,I) = fullAngle(C,I,C,B)
         & midpoint(C1,B,A)
         & midpoint(A1,C,B)
         & midpoint(B1,A,C)
         & midpoint(P,I,B)
         & midpoint(Q,C,I)
         & circumcenter(N,P,A1,Q)
         & not_collinear(A1,P,Q)
         & not_equal(A,B)
         & not_equal(A,C)
         & not_equal(B,C)
         & not_equal(B,I)
         & not_equal(C,I)

          & not_equal(A1,B1)
          & not_equal(A1,N)
          & not_equal(A1,C1)        )
     => ( fullAngle(A1,B1,A1,N) = fullAngle(A1,N,A1,C1) ) ) ).
