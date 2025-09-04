(* ================================================================== *)
(* Markets.v — Contextual rebound + market-conditional validity       *)
(* ================================================================== *)

From Coq Require Import Reals Lra.
From Rebound Require Import Core.
Local Open Scope R_scope.

Module MarketConditionalValidity.
  Import MarketStructure EnergyEconomics TheoreticalFrameworks.

  Definition CompetitiveRebound (sigma eta : R) : ReboundEffect :=
    if Rlt_dec (sigma + eta) 1
    then 0.5 * (sigma + eta)
    else 1 + 1.2 * (sigma + eta - 1).

  Definition RegulatedRebound (sigma eta : R) : ReboundEffect :=
    0.3 * (sigma + eta).

  Definition ContextualRebound (m : Market) (sigma eta : R) : ReboundEffect :=
    match competition m with
    | Perfect   => CompetitiveRebound sigma eta
    | Imperfect => 0.7 * CompetitiveRebound sigma eta + 0.3 * RegulatedRebound sigma eta
    | Regulated => RegulatedRebound sigma eta
    end.

  Theorem market_conditional_validity :
    forall (m : Market) (sigma eta : R),
      ValidSubstitutionElasticity sigma ->
      ValidIncomeElasticity eta ->
      SaundersMarket m ->
      (Backfire (ContextualRebound m sigma eta) <-> WeiBackfire sigma eta).
  Proof.
    intros m sigma eta Hsig Heta Hm.
    unfold SaundersMarket in Hm.
    destruct Hm as [Hc [Hp Ht]].
    unfold ContextualRebound; rewrite Hc.
    unfold Backfire, CompetitiveRebound, WeiBackfire, TheoreticalFrameworks.WeiTheta.
    destruct (Rlt_dec (sigma + eta) 1) as [Hlt | Hge].
    - split.
      + intro Hb.
        exfalso.
        assert (0.5 * (sigma + eta) < 0.5 * 1) by (apply Rmult_lt_compat_l; lra).
        lra.
      + intro Hwei. exfalso; lra.
    - split.
      + intro Hb. simpl in Hb. lra.
      + intro Hwei. simpl. lra.
  Qed.

End MarketConditionalValidity.
