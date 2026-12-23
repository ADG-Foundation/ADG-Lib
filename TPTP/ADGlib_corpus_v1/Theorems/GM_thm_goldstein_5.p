%------------------------------------------------------------------------------
% File     : GM_thm_goldstein_5 (original name: thm_goldstein_5.p) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Goldstein, theorem 5
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_GM.ax).
% English  : Assume that $AEDC$ is a rectangle; $BA = BC$. Non-degeneracy: $E \neq B$, $E \neq D$, $D \neq B$.
%            Then $\angle[EB,ED] = \angle[DE,DB]$.
%
% Refs     : [JN26] Janicic, Narboux, Geometry Machine Revisited, Annals of Mathematics and Artificial
%            Intelligence, 2026.
% Source   : [JN26] theorem thm_goldstein_5
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, full library, 1000 s, 48-core server: casc timeout, urr timeout (2026-11-24/25).
%            Only its 37 axioms (those of an earlier proof): casc 21.82 s on a 4-core laptop (2026-11-25).
%          : Vampire 5.0.0, 48-strategy portfolio (the 48 most frequent casc winners of 2026-12-03/04, in parallel, one core each), library c39e1b4, 600 s, 48-core server: 36.784 s (winner lrs+10_64_sil=16000:plsq=on:sp=occurrence:sos=on:urr=full:st=3.6:sd=5:nm=4:ss=included).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 37.168 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 27.482 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 27.964 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    5
%            Number of premises      :    5 (   2 main;    3 non-degeneracy;    0 order/orientation)
%            Predicates used         : rectangle, congruent, fullAngle = ..., not_equal
%
% Comments : Source: GM.
%          : Geometry Machine conjecture in the ADGlib signature (pilot version).
%          : Proved: 2026-11-16 in parts (not as a whole, nor with top-N axioms): every step of the original
%            GM file is proved; GM_thm_goldstein_5_needed_axioms.p is the whole problem with only the needed
%            axioms.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the needed axioms: 8 -> 7.
%          : Moved from Unknown/vampire_proved_in_parts on 2026-11-21 (proved as a whole with its own axioms); premises 7 -> 7.
%          : 2026-11-25 moved back from Theorems to Unknown/vampire_proved_in_parts: Theorems holds only what casc
%            proves with the full library on the 48-core server; this one is proved only with its own 37 axioms
%            (21.8 s, casc, laptop); see _needed_axioms.
%          : 2026-12-04 moved from Unknown/vampire_proved_in_parts to Theorems: proved as a whole by the 48-strategy portfolio (Theorems policy since 2026-12-04: all conjectures proved by one approach, currently the portfolio).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 7 -> 2.
fof(gm_thm_goldstein_5,conjecture,
    ! [A,B,C,D,E] :
      ( ( rectangle(A,E,D,C)
        & congruent(B,A,B,C)
        & not_equal(E,B)
        & not_equal(E,D)
        & not_equal(D,B) )
     => ( fullAngle(E,B,E,D) = fullAngle(D,E,D,B) ) ) ).
