%------------------------------------------------------------------------------
% File     : GM_thm_goldstein_2 (original name: thm_goldstein_2.p) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Goldstein, theorem 2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_GM.ax).
% English  : Assume that $MP = QN$; $\angle[PK,PQ] = \angle[QP,QK]$. Non-degeneracy: $K$, $P$, $Q$ are not
%            collinear, $P \neq K$, $P \neq Q$, \ldots (4 in all). Order and orientation: $M$, $P$, $Q$, $N$
%            lie on a line in this order. Then $KM = KN$.
%
% Refs     : [JN26] Janicic, Narboux, Geometry Machine Revisited, Annals of Mathematics and Artificial
%            Intelligence, 2026.
% Source   : [JN26] theorem thm_goldstein_2
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 367.639 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 74.902 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 50.442 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 50.073 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 21.878 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 15.981 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 17.325 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 5.8 s.
% Syntax   : Number of points        :    5
%            Number of premises      :    7 (   2 main;    4 non-degeneracy;    1 order/orientation)
%            Predicates used         : between_4, congruent, fullAngle = ..., not_collinear, not_equal
%
% Comments : Source: GM.
%          : Geometry Machine conjecture in the ADGlib signature.
%          : Proved: 2026-11-16 in parts (not as a whole, nor with top-N axioms): every step of the original
%            GM file is proved; GM_thm_goldstein_2_needed_axioms.p is the whole problem with only the needed
%            axioms.
%          : Premises: 2026-11-16 all 4 premises are used by Vampire's proof with the needed axioms.
%          : Moved from Unknown/vampire_proved_in_parts on 2026-11-21 (proved as a whole with its own axioms); premises 4 -> 4.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gm_thm_goldstein_2,conjecture,
    ! [M,N,P,Q,K] :
      ( ( between_4(M,P,Q,N)
        & congruent(M,P,Q,N)
        & ( fullAngle(P,K,P,Q) = fullAngle(Q,P,Q,K) )
        & not_collinear(K,P,Q)
        & not_equal(P,K)
        & not_equal(P,Q)
        & not_equal(Q,K) )
     => ( congruent(K,M,K,N) ) ) ).
