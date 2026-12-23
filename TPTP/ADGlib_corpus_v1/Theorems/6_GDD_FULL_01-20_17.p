%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_01-20_17 (original name: 6_GDD_FULL/01-20/17.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/01-20/17
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ACK$; $ON = OA$; $K$, $B$, $A$ are collinear; $N$, $B$,
%            $C$ are collinear; $G$ is the circumcenter of $ACB$; $O1$ is the circumcenter of $KNB$;
%            $GM = GA$; $O1M = O1K$. Non-degeneracy: $A$, $C$, $K$ are not collinear, $A$, $C$, $B$ are not
%            collinear, $K$, $O$, $M$ are not collinear, \ldots (7 in all). Then $C$, $M$, $K$, $O$ are
%            concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/01-20/17.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 73.954 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 12.863 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 14.837 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 22.977 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.933 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.776 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.777 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 1.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 31.9 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   15 (   8 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, collinear, not_collinear, not_equal, concyclic
%
% Comments : Moved from Unknown/vampire_proved_in_parts on 2026-11-21 (proved as a whole).
%          : Source: JGEX.
%          : JGEX constructions: POINT A C K O N B G O1 M; CIRCLE O A C K; ON_CIRCLE N O A; LINE K A;
%            LINE A C; LINE C N; LINE N K; ON_LINE B A K; ON_LINE B C N; CIRCLE G A C B; CIRCLE O1 K N B;
%            ON_CIRCLE M G A; ON_CIRCLE M O1 K
%          : JGEX goal: SHOW: CYCLIC M K O C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 138 -> 31. Cutting premises makes the conjecture stronger.
%          : Premises: 2026-11-21 cut to those the Vampire proof of the whole conjecture uses: 31 -> 27.
%          : Axioms used (2026-11-21 proof): ang_central_half, cyc_of_circ, circ_perm_1,
%            circ_perm_2, collinear_on, cyc_perm_1, cyc_perm_2, cong_length, diff_perm,
%            full_angle_lines_rot_rot, ang_swap_means, len_perm, line_on, line_sym,
%            line_unique, ncoll4_of_acd, diff_of_ncoll_3, r03_arc_determines_internal_angles_4,
%            r04_congruent_angles_are_in_a_cyclic, ang_exchange, dir_of_coll3_1,
%            dir_of_coll3_2, rot_rot, ncoll_perm_1, ncoll_perm_2
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 27 -> 24.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 15.
fof(c_6_gdd_full_01_20_17_needed_axioms,conjecture,
    ! [O,A,C,K,N,B,G,O1,M] :
      ( ( circumcenter(O,A,C,K)
        & congruent(O,N,O,A)
        & collinear(K,B,A)
        & collinear(N,B,C)
        & circumcenter(G,A,C,B)
        & circumcenter(O1,K,N,B)
        & congruent(G,M,G,A)
        & congruent(O1,M,O1,K)
        & not_collinear(A,C,K)
        & not_collinear(A,C,B)
        & not_collinear(K,O,M)
        & not_collinear(K,N,B)
        & not_equal(C,N)
        & not_equal(C,M)
        & not_equal(B,M) )
     => ( concyclic(C,M,K,O) ) ) ).
