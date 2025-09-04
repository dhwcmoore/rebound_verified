(* ================================================================== *)
(* Core.v — Market structure, energy econ core, Wei & Saunders types  *)
(* ================================================================== *)

From Coq Require Import Reals Lra.  (* R, ln, inequalities, lra *)
Local Open Scope R_scope.

Module MarketStructure.

  Inductive CompetitionLevel : Type :=
    | Perfect
    | Imperfect
    | Regulated.

  Inductive PriceFormation : Type :=
    | MarginalCost
    | AverageCost
    | Administrative.

  Definition LowTransactionCosts (t : R) : Prop := t < 0.1.
  Definition HighTransactionCosts (t : R) : Prop := t >= 0.1.

  Record Market : Type := mkMarket {
    competition  : CompetitionLevel;
    pricing      : PriceFormation;
    tcost        : R;
    tcost_nonneg : tcost >= 0
  }.

  Definition SaundersMarket (m : Market) : Prop :=
    competition m = Perfect
    /\ pricing m = MarginalCost
    /\ LowTransactionCosts (tcost m).

  Definition KoomeyMarket (m : Market) : Prop :=
    competition m = Regulated
    /\ (pricing m = AverageCost \/ pricing m = Administrative).

End MarketStructure.

Module EnergyEconomics.
  Import MarketStructure.

  Definition substitution_elasticity := R.
  Definition income_elasticity       := R.
  Definition efficiency_gain         := R.

  Definition ValidSubstitutionElasticity (sigma : substitution_elasticity) : Prop := sigma >= 0.
  Definition ValidIncomeElasticity       (eta   : income_elasticity)       : Prop := eta   >= 0.

  Definition ValidEfficiencyGain (g : efficiency_gain) : Prop := g > 0.
  Definition SmallEfficiencyGain (g : efficiency_gain) : Prop := 1 < g <= 1.1.

  Definition ReboundEffect := R.

  Definition NoRebound          (r : ReboundEffect) : Prop := r = 0.
  Definition PartialRebound     (r : ReboundEffect) : Prop := 0 < r < 1.
  Definition CompleteRebound    (r : ReboundEffect) : Prop := r = 1.
  Definition Backfire           (r : ReboundEffect) : Prop := r > 1.
  Definition SuperConservation  (r : ReboundEffect) : Prop := r < 0.

End EnergyEconomics.

Module TheoreticalFrameworks.
  Import EnergyEconomics.

  Definition SaundersExpr (sigma eta g : R) : R :=
    (sigma - 1) * ln g + eta * (1 - 1 / g).

  Definition SaundersBackfire (sigma eta g : R) : Prop :=
    g > 0 /\ SaundersExpr sigma eta g > 0.

  Definition WeiTheta (sigma eta : R) : R := sigma + eta - 1.
  Definition WeiBackfire (sigma eta : R) : Prop := WeiTheta sigma eta > 0.

  Theorem wei_backfire_iff :
    forall sigma eta, WeiBackfire sigma eta <-> sigma + eta > 1.
  Proof.
    intros s e; unfold WeiBackfire, WeiTheta; lra.
  Qed.

  (**
    OPTIONAL, for later strengthening (COMMENT ONLY):

    A stronger theorem often desired in the paper is:
      If g > 1 and SaundersExpr(sigma,eta,g) > 0 then sigma + eta - 1 > 0.

    Sketch (analysis): let f(t) = (sigma-1) ln t + eta (1 - 1/t).
      f(1) = 0 and f'(t) = (sigma-1)/t + eta/t^2.
      If sigma + eta - 1 <= 0 then for all t >= 1, f'(t) <= 0 because 1/t <= 1 and 1/t^2 <= 1.
      So f is non-increasing on [1,g]; hence f(g) <= f(1) = 0, contradicting f(g) > 0.
      Therefore sigma + eta - 1 > 0.

    You can formalise this with the Mean Value Theorem from Ranalysis/MVT
    if you choose to extend the code later.
  *)

End TheoreticalFrameworks.
