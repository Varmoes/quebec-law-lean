import QuebecLaw.Persons.AdultTutorshipEndingAndTemporaryRepresentation

namespace QuebecLaw.Persons

example : article289AdultRetainsAdministrationOfWorkProceeds false = true := rfl
example : article289AdultRetainsAdministrationOfWorkProceeds true = false := rfl

example : article289_1RequiredAuthorizer .security false = some .council := rfl
example : article289_1RequiredAuthorizer (.partition true) true =
    some .courtSeekingCouncilAdvice := rfl
example : article289_1LoanOnerousAlienationOrSecurityConditions
    ⟨false, false, false, false, true, true⟩ (.loan true) = false := rfl
example : article289_1LoanOnerousAlienationOrSecurityConditions
    ⟨false, true, false, false, false, false⟩ (.loan true) = true := rfl

example : article290PreTutorshipReliefAvailable true false true = true := rfl
example : article290PreTutorshipReliefAvailable false true true = false := rfl
example : article295AdultTutorshipEnds false false true = true := rfl
example : article296MayConfirmOtherwiseNullAct true true false = false := rfl
example : article296MayConfirmOtherwiseNullAct true false false = true := rfl
example : article296_1TutorMayRenounce false = false := rfl
example : article296_1TutorMayApplyForRelease false true false true = true := rfl
example : article296_2ReplacementTakesEffect ⟨true, true, true, true⟩ = false := rfl
example : article296_2ReplacementTakesEffect ⟨true, true, true, false⟩ = true := rfl
example : article296_2AttestationDutyDischarged true false = false := rfl
example : article297TutorshipContinuesDuringVacancy false = true := rfl
example : article297VacancyResponse false = .councilMustInitiateAndInterestedPersonMayInitiate :=
  rfl

example : article297_1CourtMayAuthorizeSpecificAct true true = true := rfl
example : article297_1IncapacityApplies 1 2 true true = false := rfl
example : article297_1IncapacityApplies 1 1 true false = false := rfl
example : article297_2MayApply .adultConcerned = true := rfl
example : article297_2MayBeDesignated .adultConcerned = false := rfl
example : article297_2MayBeDesignated .publicCurator = true := rfl
example : article297_3CourtProcessCompliant true true true false true = true := rfl
example : article297_3CourtProcessCompliant true false false true true = false := rfl
example : article297_4CourtFixesExerciseTerms false = false := rfl
example : article297_4AccountingRecipientAvailable .publicCurator true = false := rfl
example : article297_4AccountingRecipientAvailable .publicCurator false = true := rfl
example : article297_5PropertyTransactionConditions ⟨false, false, false, false, true, false⟩
    (.security true) = true := rfl
example : article297_5PropertyTransactionConditions ⟨false, true, false, false, false, false⟩
    (.security false) = false := rfl
example : article297_6DecisionCompliant ⟨true, true, false, true, true, true⟩ = false := rfl
example : article297_7InjuryConditionForRelief true true false = false := rfl
example : article297_8MinorTutorshipRuleExtends .replacementOfTutor = true := rfl
example : article297_8MinorTutorshipRuleExtends .other = false := rfl
example : article297_9RepresentationEnds false false true = true := rfl
example : article297_9CompletionNoticeCompliant true true false = false := rfl

end QuebecLaw.Persons
