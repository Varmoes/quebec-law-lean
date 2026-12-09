import QuebecLaw.Obligations.PersonsInsuranceClaims

namespace QuebecLaw.Obligations

private def timelyNotice : Article2435AccidentOrSicknessNoticeFacts :=
  ⟨true, 30, true, 90, false, true⟩

example : timelyNotice.deadlineOutcome = .ordinaryDeadlinesMet := rfl
example : ({ timelyNotice with noticeDaysAfterAwarenessOfLoss := 31 }).deadlineOutcome =
    .deadlinesUnmetWithoutEstablishedException := rfl
example : ({ timelyNotice with informationDaysFromApplicableStart := 91 }).deadlineOutcome =
    .deadlinesUnmetWithoutEstablishedException := rfl
example : Article2435AccidentOrSicknessNoticeFacts.deadlineOutcome
    { timelyNotice with
      informationDaysFromApplicableStart := 91
      impossibilityOfMeetingPrescribedTimeProven := true } =
    .paymentPreservedDespiteDeadlineByProvenImpossibility := rfl
example : Article2435AccidentOrSicknessNoticeFacts.deadlineOutcome
    { timelyNotice with
      informationDaysFromApplicableStart := 91
      impossibilityOfMeetingPrescribedTimeProven := true
      lossInformationSentWithinOneYearOfLoss := false } =
    .deadlinesUnmetWithoutEstablishedException := rfl

example : article2436PaymentDaysAfterRequiredProof .accidentOrSicknessOtherThanDisabilityIncome =
    60 := rfl
example : article2436PaymentDaysAfterRequiredProof .disabilityIncome = 30 := rfl
example : article2436PaymentDaysAfterRequiredProof .other = 30 := rfl
example : article2437FirstPaymentDaysAfterWaitingPeriod true = some 30 := rfl
example : article2437FirstPaymentDaysAfterWaitingPeriod false = none := rfl
example : article2437SubsequentMaximumPaymentInterval true false = none := rfl
example : article2437SubsequentMaximumPaymentInterval true true = some 30 := rfl
example : article2437SubsequentMaximumPaymentInterval false false = some 30 := rfl
example : article2438InsuredMustSubmitToMedicalExam true = true := rfl
example : article2438InsuredMustSubmitToMedicalExam false = false := rfl

example : article2439PermittedReducedIndemnityAfterRiskIncrease 5 100 40 = none := rfl
example : article2439PermittedReducedIndemnityAfterRiskIncrease 6 100 40 = some 40 := rfl
example : article2439RiskDecreaseRequiredAction true .reducePremiumRate = some .reducePremiumRate :=
  rfl
example : article2439RiskDecreaseRequiredAction true .extendInsuranceUsingNewRiskRate =
    some .extendInsuranceUsingNewRiskRate := rfl
example : article2439RiskDecreaseRequiredAction false .reducePremiumRate = none := rfl

example : article2440MayRequireLumpSum true true = true := rfl
example : article2440MayRequireLumpSum false true = false := rfl
example : article2441MayRefuseForSuicide true true false = true := rfl
example : article2441MayRefuseForSuicide true true true = false := rfl
example : article2441MayRefuseForSuicide true false false = false := rfl
example : article2441MayRefuseAdditionalCoverageForSuicide true true true = true := rfl
example : article2441MayRefuseAdditionalCoverageForSuicide true true false = false := rfl

example : article2442QualifyingContractIsNull true (some .paymentOfFuneralExpenses) = true := rfl
example : article2442QualifyingContractIsNull true none = false := rfl
example : Article2442AnnulmentOrRecoveryClaimant.paidPremiumOrInstalments.mayApply = true := rfl
example : Article2442AnnulmentOrRecoveryClaimant.authorityActingOnPayersBehalf.mayApply = true := rfl
example : Article2442AnnulmentOrRecoveryClaimant.other.mayApply = false := rfl

example : article2443AttemptEffect true .policyholder =
    some .cancellationByLawAndSurrenderValuePayable := rfl
example : article2443AttemptEffect true .otherPerson = some .onlyActorsRightToCoverageForfeited := rfl
example : article2443AttemptEffect false .policyholder = none := rfl
example : article2444BenefitsUnseizable (some .membersCivilUnionSpouse) .member = true := rfl
example : article2444BenefitsUnseizable (some .membersDescendant) .beneficiary = true := rfl
example : article2444BenefitsUnseizable (some .member) .other = false := rfl

end QuebecLaw.Obligations
