%------------------------------------------------------------------------------
% File     : gclc_thm_0085_Incenter (original name: thm_0085_Incenter.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Incenter Exists Theorem
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AS] = \angle[AS,AC]$; $\angle[BC,BS] = \angle[BS,BA]$. Non-degeneracy:
%            $A$, $B$, $C$ are not collinear, $A \neq S$, $B \neq S$, \ldots (7 in all). Then
%            $\angle[CA,CS] = \angle[CS,CB]$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0085_Incenter.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.246 s, urr 0.205 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.127 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.166 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.255 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.293 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.294 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.281 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.3 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            0.6 s / 0.2 s; 24 / 48 cores: 0.1 s / 0.1 s; tuned 24-strategy portfolio, 24 cores: 0.1 s.
% Syntax   : Number of points        :    4
%            Number of premises      :    9 (   2 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., not_collinear, not_equal
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 20; point B 90 20; point C 70 90; bis sa B A C; bis sc A C B;
%            bis sb C B A; intersec S sa sb; line ab A B
%          : Translated automatically.
%          : Rerun: 2026-11-17 all 6 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

fof(gclc_thm_0085_incenter,conjecture,
    ! [A,B,S,C] :
      ( ( fullAngle(A,B,A,S) = fullAngle(A,S,A,C)
        & fullAngle(B,C,B,S) = fullAngle(B,S,B,A)
        & not_collinear(A,B,C)
        & not_equal(A,S)
        & not_equal(B,S)
        & not_equal(C,S)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C) )
     => ( fullAngle(C,A,C,S) = fullAngle(C,S,C,B) ) ) ).
