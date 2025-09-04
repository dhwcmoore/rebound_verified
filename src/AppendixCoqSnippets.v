(* ================================================================== *)
(* AppendixCoqSnippets.v — Snippets mirrored in the paper appendix    *)
(* ================================================================== *)

From Coq Require Import Reals Lra.
From Rebound Require Import Core Markets Capital.
Local Open Scope R_scope.

(* Wei backfire equivalence, exact identifier used in paper appendix *)
Check TheoreticalFrameworks.wei_backfire_iff.

(* Capital amplification *)
Check CapitalAdjustment.capital_amplifies_rebound.

(* Market-conditional validity *)
Check MarketConditionalValidity.market_conditional_validity.

(* Optional examples (sanity checks) *)
Example wei_backfire_true : TheoreticalFrameworks.WeiBackfire 0.7 0.5.
Proof. unfold TheoreticalFrameworks.WeiBackfire, TheoreticalFrameworks.WeiTheta; lra. Qed.

Example no_backfire_when_small : ~ TheoreticalFrameworks.WeiBackfire 0.2 0.3.
Proof. unfold TheoreticalFrameworks.WeiBackfire, TheoreticalFrameworks.WeiTheta; lra. Qed.
