import QuebecLaw.Persons.AdultAssistantRole

namespace QuebecLaw.Persons

example : article297_10MayApplyForRecognition true true = true := rfl
example : article297_10MayApplyForRecognition true false = false := rfl
example : article297_10PublicRegisterEntryRequired true = true := rfl

example : Article297_11IntermediaryAct.communicateAdultsOwnDecision.withinRole = true := by decide
example : Article297_11IntermediaryAct.other.withinRole = false := by decide
example : article297_11PresumedConsent true = true := rfl
example : article297_11ThirdPersonCannotRefuseIntermediary true = true := rfl

example : article297_12CareAndAdvocacyRequirementsMet true false = false := rfl
example : article297_12InformationHandlingAllowed true true = true := rfl
example : article297_12InformationHandlingAllowed true false = false := rfl
example : article297_12InformationHandlingAllowed false true = false := rfl

example : article297_13AdultRetainsCapacity = true := rfl
example : article297_13AssistantActsOutsideStatutoryRole true false = true := rfl
example : article297_13AssistantActsOutsideStatutoryRole false true = true := rfl
example : article297_14EligibleForRecognition true true true = true := rfl
example : article297_14EligibleForRecognition true false true = false := rfl
example : article297_15AssistantBarredByConflict true = true := rfl

example : article297_16RequestedAssistantCountPermitted 0 = false := by decide
example : article297_16RequestedAssistantCountPermitted 1 = true := by decide
example : article297_16RequestedAssistantCountPermitted 2 = true := by decide
example : article297_16RequestedAssistantCountPermitted 3 = false := by decide
example : article297_16JointActionRequired true false = false := rfl
example : article297_16JointActionRequired true true = true := rfl

example : article297_17AssistantEntitledToRemuneration = false := rfl
example : (Article297_17Expense.mk 5000 true true).reimbursableAmount = 5000 := rfl
example : (Article297_17Expense.mk 5000 true false).reimbursableAmount = 0 := rfl
example : (Article297_17Expense.mk 5000 false true).reimbursableAmount = 0 := rfl
example : article297_18ActivityReportDue false = false := rfl
example : article297_18ActivityReportDue true = true := rfl

end QuebecLaw.Persons
