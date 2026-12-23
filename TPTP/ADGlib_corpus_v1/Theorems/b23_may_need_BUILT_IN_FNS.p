%------------------------------------------------------------------------------
% File     : b23_may_need_BUILT_IN_FNS (original name: b23_may_need_BUILT_IN_FNS, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : B23 may need BUILT IN FNS
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $M$ is the midpoint of $AX$; $N$ is the midpoint of $AM$; $U$ is the midpoint of
%            $PQ$; $\frac{PQ}{PR} = \frac{1}{2}$. Non-degeneracy: $A \neq M$, $A \neq X$, $P \neq Q$. Then
%            $\frac{AN}{AX} = \frac{PU}{PR}$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry b23_may_need_BUILT_IN_FNS
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.49 s, urr 3.032 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.172 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.547 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.185 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.547 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.393 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.513 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            0.1 s / 9.2 s; 24 / 48 cores: 0.2 s / 0.1 s; tuned 24-strategy portfolio, 24 cores: 0.3 s.
% Syntax   : Number of points        :    8
%            Number of premises      :    7 (   4 main;    3 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, ratio = ..., not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: a x = segment a x; m = midpoint m a x; p q r = triangle12 p q r; n = midpoint
%            n m a; u = midpoint u p q ? eqratio a x a n p r p u
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 all 7 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

fof(b23_may_need_built_in_fns,conjecture,
    ! [M,A,X,N,U,P,Q,R] :
      ( ( midpoint(M,A,X)
        & midpoint(N,A,M)
        & midpoint(U,P,Q)
        & ratio(length(P,Q),length(P,R)) = r_1_2
        & not_equal(A,M)
        & not_equal(A,X)
        & not_equal(P,Q) )
     => ( ratio(length(A,N),length(A,X)) = ratio(length(P,U),length(P,R)) ) ) ).
