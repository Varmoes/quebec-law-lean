import QuebecLaw.Property.UsufructAdministrationAndExtinction

namespace QuebecLaw.Property

example : article1147MayApplyToRetainMovables true false = false := rfl
example : article1148MustInsureAndPayPremiums true true = false := rfl
example : article1149IndemnityUse true = .enjoymentAllowedOnTotalLoss := rfl
example : article1150OwnAccountIndemnityRecipient .bareOwner = .bareOwner := rfl
example : article1151UsufructuaryResponsibleForRepairs false true = true := rfl
example : article1152IsMajorRepair false true = false := rfl
example : article1153MajorRepairEffect false = .usufructuaryMayRepairAndRecoverCostAtEnd := rfl
example : article1154UsufructuaryBearsProportionateCharge (.extraordinary false) = false := rfl
example : article1155ReimbursementRoutes true = [.fromDebtorImmediately, .fromBareOwnerAtEnd] :=
  rfl
example : article1156SuccessionDebtComponentBearer .capital = .bareOwner := rfl
example : article1157PaymentConsequence (.bareOwnerPaysAfterUsufructuaryDeclines 25) =
    .usufructuaryOwesInterestDuringUsufruct 25 := rfl
example : article1158CostAllocation true true = .divideEqually := rfl
example : article1159LiableAsIfCommittedWaste true false true = true := rfl
example : article1160UsufructuaryNotBoundToReplaceOrPayValue true false = false := rfl
example : article1161MustAccountForSkinsOrValue true true = true := rfl
example : article1161PartialLossReplacementCount 20 5 = 5 := rfl
example : article1162Extinguished (.qualitiesUnited true) = false := rfl
example : article1163LossTreatment true true = .totalLossInsuranceException := rfl
example : article1164ExpropriationIndemnityAccountRequired true = true := rfl
example : article1165AgeBasedTermEnds false = false := rfl
example : article1166SuccessiveUsufructExtinguished false = false := rfl
example : article1167UsufructuaryLiableForLoss false true = true := rfl
example : UsufructAbuseJudicialOption.conditionsForContinuance ∈ article1168JudicialOptions true :=
  by decide
example : article1168CreditorsMayInterveneToPreserveRights true false = false := rfl

end QuebecLaw.Property
