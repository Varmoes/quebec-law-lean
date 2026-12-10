namespace QuebecLaw.MunicipalDebts.Provisions035To068

/-- D-7, s. 23. -/
def borrowingDebentureRegisterRequired
    (municipalityIssuesBorrowingDebentures section26Route : Prop) : Prop :=
  municipalityIssuesBorrowingDebentures ∧ ¬ section26Route

/-- D-7, s. 24. -/
def debentureRegistrationRequestSatisfied
    (holderOrTransfereeRequests requiredRegisterDetails signedDebentureNotation : Prop) : Prop :=
  holderOrTransfereeRequests → requiredRegisterDetails ∧ signedDebentureNotation

/-- D-7, s. 25. -/
def registerEvidenceOfDebentureRights (lastRegisteredHolderOrTransferee contraryProof : Prop) : Prop :=
  lastRegisteredHolderOrTransferee ∧ ¬ contraryProof

/-- D-7, s. 25.1. -/
def delegatedDebentureRegisterAgreementSatisfied
    (agreementEntrustsRegister namesPersonResponsibleForSections24And25 : Prop) : Prop :=
  agreementEntrustsRegister ∧ namesPersonResponsibleForSections24And25

/-- D-7, s. 26. -/
def foreignCurrencyRegisterRouteAuthorized
    (loanRepayableInForeignCurrency resolutionBeforeIssue authorizedDesignatedPerson registerOutsideQuebec : Prop) : Prop :=
  loanRepayableInForeignCurrency ∧
    resolutionBeforeIssue ∧ authorizedDesignatedPerson ∧ registerOutsideQuebec

/-- D-7, s. 28. -/
def registeredDebentureTransferRecordSatisfied
    (registeredUnderDivisionIX identifiesTransferee payableToBearer : Prop) : Prop :=
  registeredUnderDivisionIX → identifiesTransferee ∨ payableToBearer

/-- D-7, s. 29. -/
def debentureTransfereeMaySueInOwnName (compliantApplicableTransfer : Prop) : Prop :=
  compliantApplicableTransfer

/-- D-7, s. 30. -/
def debentureBelowParAloneNoBarToFullRecovery
    (municipalDebenture heldForValue subjectToNoContrarySinkingFundRule : Prop) : Prop :=
  municipalDebenture ∧ heldForValue ∧ subjectToNoContrarySinkingFundRule

/-- D-7, s. 31. -/
def debentureAndLoanBylawBecomeBinding
    (issuedUnderLoanBylaw issuerPaidAtLeastOneYearInterest issuerPaidPrincipalOfSeriesDebenture : Prop) : Prop :=
  issuedUnderLoanBylaw ∧ (issuerPaidAtLeastOneYearInterest ∨ issuerPaidPrincipalOfSeriesDebenture)

/-- D-7, s. 34. -/
def annualSinkingFundProvisionSatisfiesInstalment
    (qualifyingAnnualRepaymentPattern : Prop) (setAside instalment : Nat) : Prop :=
  qualifyingAnnualRepaymentPattern ∧ instalment ≤ setAside

/-- D-7, s. 35. -/
def alternateSinkingFundInvestmentMayBeAuthorized
    (ministerReportsFinanceAdministrationNotInMunicipalInterest governmentAuthorizes : Prop) : Prop :=
  ministerReportsFinanceAdministrationNotInMunicipalInterest ∧ governmentAuthorizes

/-- D-7, s. 36. -/
def municipalLoanReportSatisfied
    (coveredLoanOrBonds reportMadeToFinanceMinister swornByRequiredOfficers certifiedGoverningInstrumentAttached : Prop) (daysSinceCompletionOrDelivery : Nat) : Prop :=
  coveredLoanOrBonds ∧
    reportMadeToFinanceMinister ∧ swornByRequiredOfficers ∧ certifiedGoverningInstrumentAttached ∧ daysSinceCompletionOrDelivery ≤ 30

/-- D-7, s. 37. -/
def sinkingFundInterestRateWithinRange (basisPoints : Nat) : Prop :=
  150 ≤ basisPoints ∧ basisPoints ≤ 350

/-- D-7, s. 38. -/
def financeManagedSinkingFundMayBeSeized
    (finalCompetentCourtJudgment beneficiaryIsCoveredLenderOrBondholder : Prop) : Prop :=
  finalCompetentCourtJudgment ∧ beneficiaryIsCoveredLenderOrBondholder

/-- D-7, s. 41. -/
def sinkingFundGovernmentRegulationScope (concernsDivisionFormalities orTariffDuties : Prop) : Prop :=
  concernsDivisionFormalities ∨ orTariffDuties

/-- D-7, s. 42. -/
def municipalReportFineWithinLimits (fineDollars : Nat) : Prop :=
  50 ≤ fineDollars ∧ fineDollars ≤ 500

/-- D-7, s. 43. -/
def sinkingFundDivisionPriorityInterpretationApplies (otherwiseInconsistentProvision : Prop) : Prop :=
  otherwiseInconsistentProvision

/-- D-7, s. 45. -/
def specialTaxForMissingSinkingFundBylawGate
    (localMunicipality previouslyBondFinanced loanBylawLackedSinkingFund governmentApprovedSpecialTaxBylaw : Prop) : Prop :=
  localMunicipality ∧
    previouslyBondFinanced ∧ loanBylawLackedSinkingFund ∧ governmentApprovedSpecialTaxBylaw

/-- D-7, s. 46. -/
def sinkingFundBondRedemptionAvailable
    (loanRequiresSinkingFund bondsIssuedForLoan futureInterestTreatedAsSinkingFund : Prop) : Prop :=
  loanRequiresSinkingFund ∧ bondsIssuedForLoan ∧ futureInterestTreatedAsSinkingFund

/-- D-7, s. 47. -/
def supplementarySinkingFundBylawGround
    (authorizedLoanHasNoFund insufficientSinkingFundLevy fundDiversion : Prop) : Prop :=
  authorizedLoanHasNoFund ∨ insufficientSinkingFundLevy ∨ fundDiversion

/-- D-7, s. 48. -/
def section47FundsSubjectToSinkingFundDivision (fundsIntendedUnderSection47 : Prop) : Prop :=
  fundsIntendedUnderSection47

/-- D-7, s. 48.1. -/
def municipalBondRefinancingCapAndTermSatisfied
    (newPrincipal eligibleAnnualAmount termYears : Nat) : Prop :=
  2 * newPrincipal ≤ eligibleAnnualAmount ∧ termYears ≤ 20

/-- D-7, s. 49. -/
def creditorConventionEffective
    (ministerApprovedAuthorizingBylaw : Prop) (ratifyingCreditors coveredCreditors : Nat) : Prop :=
  ministerApprovedAuthorizingBylaw ∧
    0 < coveredCreditors ∧ ratifyingCreditors ≤ coveredCreditors ∧ 2 * coveredCreditors ≤ 3 * ratifyingCreditors

/-- D-7, s. 49.1. -/
def governmentLoanConventionAvailable
    (municipalityIndebtedToGovernment onMunicipalLoan : Prop) : Prop :=
  municipalityIndebtedToGovernment ∧ onMunicipalLoan

/-- D-7, s. 50. -/
def governmentInterestRateOrderInForce
    (asOfDay publicationDay : Nat) (specifiedLaterDay : Option Nat) : Prop :=
  specifiedLaterDay.elim publicationDay (max publicationDay) ≤ asOfDay

end QuebecLaw.MunicipalDebts.Provisions035To068
