(* ================================================================== *)
(* Capital.v — Capital adjustment results + policy toy                *)
(* ================================================================== *)

From Coq Require Import Reals Lra.
From Rebound Require Import Core.
Local Open Scope R_scope.

Module CapitalAdjustment.
  Import EnergyEconomics TheoreticalFrameworks.

  Definition CapitalLiquidity := R.
  Definition LiquidCapital (theta_c : CapitalLiquidity) : Prop := theta_c > 0.
  Definition ConstrainedCapital (theta_c : CapitalLiquidity) : Prop := theta_c <= 0.

  Definition WeiThetaCapital (sigma eta theta_c : R) : R :=
    sigma + eta + theta_c - 1.

  Theorem capital_amplifies_rebound :
    forall sigma eta theta_c,
      LiquidCapital theta_c ->
      WeiThetaCapital sigma eta theta_c > WeiTheta sigma eta.
  Proof.
    intros s e tc Hpos.
    unfold WeiThetaCapital, WeiTheta, LiquidCapital in *; lra.
  Qed.

  Theorem capital_dampens_rebound :
    forall sigma eta theta_c,
      ConstrainedCapital theta_c ->
      WeiThetaCapital sigma eta theta_c <= WeiTheta sigma eta.
  Proof.
    intros s e tc Hle.
    unfold WeiThetaCapital, WeiTheta, ConstrainedCapital in *; lra.
  Qed.

  Inductive PolicyRecommendation :=
  | EfficiencyOnly
  | EfficiencyPlusCarbon
  | ComprehensivePackage.

  Record CapitalContext := {
    market_is_liquid     : bool;
    investment_rate      : R;
    capacity_utilization : R
  }.

  Definition risk_with_capital (sigma eta : R) (ctx : CapitalContext) : R :=
    if ctx.(market_is_liquid)
    then WeiTheta sigma eta + ctx.(investment_rate) * (/2)
    else WeiTheta sigma eta * (1 - ctx.(capacity_utilization) * (/5)).

  Definition policy_select (sigma eta : R) (ctx : CapitalContext) : PolicyRecommendation :=
    let r := risk_with_capital sigma eta ctx in
    if Rlt_dec r 0.8 then EfficiencyOnly
    else if Rlt_dec r 1.2 then EfficiencyPlusCarbon
    else ComprehensivePackage.

  Theorem liquid_capital_raises_risk :
    forall sigma eta ctx,
      ctx.(market_is_liquid) = true ->
      ctx.(investment_rate) > 0 ->
      risk_with_capital sigma eta ctx > WeiTheta sigma eta.
  Proof.
    intros s e ctx Hliq Hrate.
    unfold risk_with_capital; rewrite Hliq.
    unfold WeiTheta.
    assert (ctx.(investment_rate) * (/2) > 0)
      by (apply Rmult_lt_0_compat; [assumption | lra]).
    lra.
  Qed.

End CapitalAdjustment.
