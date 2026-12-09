import QuebecLaw.Property.UsufructRightsAndSecurity

namespace QuebecLaw.Property

example : article1128DisposalPermitted true false = false := rfl
example : article1128RestitutionAtEnd true true 60 = some 60 := rfl
example : article1129UsufructuaryTakesAttachedFruits true true = false := rfl
example : article1129IndemnityOwed true .bareOwner = some .bareOwner := rfl
example : article1130RevenueBelongsToUsufructuary (.nonDividendRevenue true) = true := rfl
example : article1130RevenueBelongsToUsufructuary (.dividend false) = false := rfl
example : article1131GainReceiptDuty true = some .receiveAndAccountAtEnd := rfl
example : article1132ClaimReceiptDuty true = some .receiveGiveAcquittanceAndAccountAtEnd := rfl
example : article1133MayExerciseCapitalIncreaseRight .usufructuary = false := rfl
example : article1133UsufructExtendsToCapitalIncrease true = true := rfl
example : article1133AlienationProceedsReceiptDuty true = some .receiveAndAccountAtEnd := rfl
example : article1134VoteHolder .ordinary = .usufructuary := rfl
example : article1134VoteHolder .changeDestination = .bareOwner := rfl
example : article1134VotingAllocationInopposableToThirdPerson true = true := rfl
example : article1135ActPermitted .leasePropertyIncludedInUsufruct = true := rfl
example : article1136CreditorMaySeizeAndSell .usufructuary .bareOwner true = false := rfl
example : article1136CreditorMaySeizeAndSell .bareOwner .bareOwner true = true := rfl
example : article1137_necessaryReimbursementOwed True := trivial
example : article1138UsefulDisbursementDisposition true false = some .retentionWithoutIndemnity :=
  rfl
example : article1138UsefulDisbursementDisposition true true = some .optionalRemovalAndRestoration :=
  rfl
example : article1138BareOwnerMayCompelRemovalOfUsefulImprovements = false := rfl
example : article1139FellingPermitted false = false := rfl
example : article1139MayDisposeOfTree true = true := rfl
example : article1139ReplacementRequired (.orchardOrSugarBushTrees true) = false := rfl
example : article1139ReplacementFollowsApplicableUsageOrCustom true false = false := rfl
example : article1140OperationRequirementsMet true true true true (.sylvicultural .none) =
    false := rfl
example : article1140OperationRequirementsMet true true true true
    (.sylvicultural .courtAfterFailureToObtainBareOwnerApproval) = true := rfl
example : article1141MineralExtractionPermitted false true true = true := rfl
example : article1141MineralExtractionPermitted false true false = false := rfl
example : article1142UsufructuaryInventoryRequired false true true = true := rfl
example : article1142UsufructuaryInventoryRequired true false true = false := rfl
example : article1142OwnInventoryDutiesMet true true true false = false := rfl
example : article1143CompelledDeliveryBarApplies false = true := rfl
example : article1144InitialSecurityRequired true false false = false := rfl
example : article1144InitialSecurityTimely (some 60) = true := rfl
example : article1144InitialSecurityTimely (some 61) = false := rfl
example : article1144AdditionalSecurityRequired true false true = false := rfl
example : article1145BareOwnerMaySeekSequestration true = true := rfl
example : article1145SequestratorInvestsAsSimpleAdministrator .sumsIncludedInUsufruct = true := rfl
example : article1146FruitAndRevenueForfeiture true (10 : Nat) (some 30) =
    some ⟨10, some 30⟩ := rfl
example : article1146FruitAndRevenueForfeiture true (10 : Nat) none = some ⟨10, none⟩ := rfl

end QuebecLaw.Property
