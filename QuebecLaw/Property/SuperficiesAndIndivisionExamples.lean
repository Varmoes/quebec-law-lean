import QuebecLaw.Property.SuperficiesAndIndivision

namespace QuebecLaw.Property

example : article1011SuperficiesRecognized .plantations true = true := rfl
example : article1011SuperficiesRecognized .construction false = false := rfl
example : article1012IndivisionSourceRecognized .judgment = true := rfl
example : article1013PostponementEndDate true 500 400 = some 400 := rfl
example : article1013PostponementEndDate true 350 400 = some 350 := rfl
example : article1013PostponementEndDate false 350 400 = none := rfl
example : article1013AgreementRenewable true = true := rfl
example : Article1014IndivisionPublicationFacts.requirementsMet
    ⟨true, true, true, false, true⟩ = false := rfl
example : article1015EqualSharePresumed 3 false = some ⟨1, 3⟩ := rfl
example : article1015EqualSharePresumed 3 true = none := rfl
example : article1015ShareActionAllowed .seizureByCoOwnersCreditor = true := rfl
example : article1016CoOwnerUsePermitted true false = false := rfl
example : article1016ExclusiveUseAndEnjoymentIndemnityDue true = true := rfl
example : article1017AccessionShare 100 3 5 = some ⟨300, 5⟩ := rfl
example : article1017ExistingPortionRightExtends true (some .exclusiveEnjoyment) =
    some .exclusiveEnjoyment := rfl
example : article1018FruitsAndRevenuesAccrueToIndivision true true = true := rfl
example : article1018FruitsAndRevenuesAccrueToIndivision true false = false := rfl
example : article1019CommonChargesShare 100 1 4 = some ⟨100, 4⟩ := rfl
example : article1020ReimbursementOrIndemnity (.necessaryForPreservation 50) false = some 50 := rfl
example : article1020ReimbursementOrIndemnity (.otherAuthorized 90) false = none := rfl
example : article1020ReimbursementOrIndemnity (.otherAuthorized 90) true = some 90 := rfl
example : article1020CoOwnerLiableForDiminution true = true := rfl
example : article1021EarlierPartitionInopposableToCreditor true true false false = true := rfl
example : article1021EarlierPartitionInopposableToCreditor true true false true = false := rfl
example : article1022PreemptiveRightsBarWithdrawal true true false = false := rfl
example : article1022PreemptiveRightsBarWithdrawal true false false = true := rfl
example : article1022WithdrawalPermitted true true true false 60 = true := rfl
example : article1022WithdrawalPermitted true true true false 61 = false := rfl
example : article1022WithdrawalPermitted true false true false 1 = false := rfl
example : article1023CoOwnerSubrogated true true (some .intendToTakeShareInPayment) 60 = true := rfl
example : article1023CoOwnerSubrogated true true none 1 = false := rfl
example : article1023WithdrawalInopposableToCreditorOrSuccessors false = true := rfl
example : article1024MultipleExercisersShare 120 2 3 4 = some ⟨360, 4⟩ := rfl
example : article1024MultipleExercisersShare 120 1 3 4 = none := rfl
example : article1025JointAdministrationApplies true = true := rfl
example : article1026DecisionApproved .administration 2 3 7 10 = true := rfl
example : article1026DecisionApproved .administration 2 3 5 10 = false := rfl
example : article1026DecisionApproved .administration 1 3 9 10 = false := rfl
example : article1026DecisionApproved .changeDestination 2 3 7 10 = false := rfl
example : article1026DecisionApproved .changeDestination 3 3 10 10 = true := rfl
example : article1027CoOwnersMayAppointManager .anotherPerson = true := rfl
example : article1027CourtMayAppointManagerAndSetTerms true false true = true := rfl
example : article1027CourtMayAppointManagerAndSetTerms false true true = false := rfl

end QuebecLaw.Property
