%------------------------------------------------------------------------------
% File     : gclc_thm_0822_GeoThms22 (original name: thm_0822_GeoThms22.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 22 from [geothms]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_area_method.ax).
% English  : Assume that $DA \parallel BC$; $DC \parallel AB$; $NC \parallel BD$; $NA \perp BD$;
%            $PC \parallel AB$; $PA \perp BD$; $Q$, $B$, $N$ are collinear; $QC \parallel AB$. Non-degeneracy:
%            $A$, $B$, $D$ are not collinear, $A$, $B$, $N$ are not collinear, $B$, $D$, $Q$ are not
%            collinear, \ldots (19 in all). Then $Q$ is the midpoint of $PC$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0822_GeoThms22.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 277.287 s (2026-11-25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 timeout (1000 s).
%          : Vampire 5.0.0, portfolio 24g (24 strategies in parallel, one core and -m 3800 each), library 295996b without
%            r1_1_times_r1_1, 400 s, 48-core server: 101.707 s (winner n088; 2026-12-07); n088 alone (-m 3800), library 295996b,
%            400 s: 87.848 s (n088 = dis+10_1_sfv=off:sil=4000:plsq=on:fde=none:plsqc=1:avsql=on:plsqr=10,1:sos=all:lma=off:
%            abs=on:acc=on:avsqc=3:avsq=on:aac=none; 2026-12-07).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 30.7 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   27 (   8 main;   19 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, perpendicular, collinear, not_collinear, not_equal, midpoint
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 20; point B 70 20; point C 85 60; line ab A B; line bc B C;
%            parallel ad A bc; parallel cd C ab; intersec D ad cd; line bd B D; parallel cn C bd;
%            perp an A bd; intersec N cn an; line bn B N; intersec P cd an; intersec Q bn cd
%          : Translated automatically.
%          : 2026-11-24 proved as a whole (Vampire casc, 48 cores, full library, 102.695 s on a 48-core server);
%            premises: ground cut (points as constants, each premise a hypothesis) 58 -> 25. Cutting premises
%            makes the conjecture stronger.
%          : 2026-11-25 the ground-cut conjecture (25 premises) proved as a whole on the same server in 277.287 s;
%            moved from Unknown/gclc.
%          : Moved: 2026-12-02 from Theorems to Unknown/vampire_proved_in_parts: proved by casc with the old
%            library, but not with the point-only library (efdbac3, casc, 1000 s); with the point-only library
%            all 8 steps of its old proof proved separately (at most 55 s each on a laptop), not as a whole
%            within 1000 s; a search problem, no missing knowledge.
%          : Moved: 2026-12-07 from Unknown/vampire_proved_in_parts to Theorems: proved as a whole by n088
%            (screening of 116 strategies on the in-parts conjectures, 161.6 s), now in portfolio 24g (24f with f04 -> n088);
%            the proof uses only ADGlib.ax, ADGlib_definitions.ax and ADGlib_area_method.ax (41 lemmas).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0822_geothms22,conjecture,
    ! [D,A,B,C,N,P,Q] :
      ( ( parallel(D,A,B,C)
        & parallel(D,C,A,B)
        & parallel(N,C,B,D)
        & perpendicular(N,A,B,D)
        & parallel(P,C,A,B)
        & perpendicular(P,A,B,D)
        & collinear(Q,B,N)
        & parallel(Q,C,A,B)
        & not_collinear(A,B,D)
        & not_collinear(A,B,N)
        & not_collinear(B,D,Q)
        & not_collinear(C,N,Q)
        & not_equal(B,N)
        & not_equal(A,B)
        & not_equal(A,N)
        & not_equal(A,P)
        & not_equal(B,D)
        & not_equal(B,Q)
        & not_equal(C,D)
        & not_equal(C,N)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(D,Q)
        & not_equal(N,Q)
        & not_equal(P,Q)
        & not_equal(D,A)
        & not_equal(B,C) )
     => ( midpoint(Q,P,C) ) ) ).
