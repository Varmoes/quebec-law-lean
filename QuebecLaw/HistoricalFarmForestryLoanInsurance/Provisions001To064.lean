namespace QuebecLaw.HistoricalFarmForestryLoanInsurance.Provisions001To064

/-- The instrument-level archive identifies repeal effective 1 October 2011. -/
def historicalScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ dateYYYYMMDD < 20111001

/-- A-29.1, s. 1. -/
def historicalInterpretationDefault (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (contextIndicatesDifferentMeaning : Bool) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (contextIndicatesDifferentMeaning = false)

/-- A-29.1, s. 2. -/
def statutoryInsuranceFundIdentity (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (isFondsDAssurancePretsAgricolesEtForestiers : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (isFondsDAssurancePretsAgricolesEtForestiers)

/-- A-29.1, s. 3. -/
def statutoryFundHasLegalPersonality (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (isStatutoryFund : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (isStatutoryFund)

/-- A-29.1, s. 4. -/
def qualifyingLoanLossWithinGuarantee
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (farmOrForestryLoan qualifyingLossOrAllowableExpense programDoesNotProvideOtherwise : Prop) (deemedGrantDateYYYYMMDD : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (farmOrForestryLoan ∧
    qualifyingLossOrAllowableExpense ∧ programDoesNotProvideOtherwise ∧ 19780801 ≤ deemedGrantDateYYYYMMDD)

/-- A-29.1, s. 5. -/
def annualInsuranceChargePayer (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (farmLoan agencyPays governmentPays : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ ((farmLoan → agencyPays) ∧ (¬ farmLoan → governmentPays))

/-- A-29.1, s. 5.2. -/
def insuranceChargeRevisionWithinFourYears
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (actuarialAnalysisCompleted : Prop) (yearsSincePriorRevision : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (actuarialAnalysisCompleted ∧ yearsSincePriorRevision ≤ 4)

/-- A-29.1, s. 6. -/
def fundAssetsAvailableToSatisfyOwnObligations (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (fundAsset fundObligation : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (fundAsset ∧ fundObligation)

/-- A-29.1, s. 7. -/
def agencyMembersComposeFundBoard (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (personIsAgencyMember : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (personIsAgencyMember)

/-- A-29.1, s. 8. -/
def agencyBoardOfficesCarryOverToFundBoard (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (agencyChairOrSecretary : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (agencyChairOrSecretary)

/-- A-29.1, s. 9. -/
def fundHeadOfficeMatchesAgency (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (samePlaceAsAgencyHeadOffice : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (samePlaceAsAgencyHeadOffice)

/-- A-29.1, s. 10. -/
def fundBoardMinutesAuthenticityGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (certifiedBySecretaryOrAuthorizedPerson : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (certifiedBySecretaryOrAuthorizedPerson)

/-- A-29.1, s. 11. -/
def goodFaithFundPersonnelImmunityGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (coveredDirectorOfficerOrEmployee officialAct goodFaith : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (coveredDirectorOfficerOrEmployee ∧ officialAct ∧ goodFaith)

/-- A-29.1, s. 12. -/
def fundStaffAppointmentsUnderPublicServiceAct (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (fundOfficerOrEmployeeAppointment : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (fundOfficerOrEmployeeAppointment)

/-- A-29.1, s. 13. -/
def protectedProceedingBarScope
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (coveredExtraordinaryRecourseOrInjunction coveredFundPartyActingInOfficialCapacity : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (coveredExtraordinaryRecourseOrInjunction ∧ coveredFundPartyActingInOfficialCapacity)

/-- A-29.1, s. 14. -/
def appealJudgeMayAnnulContraryOrder
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (motionBeforeCourtOfAppealJudge writOrderOrInjunctionContravenesSection13 : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (motionBeforeCourtOfAppealJudge ∧ writOrderOrInjunctionContravenesSection13)

/-- A-29.1, s. 15. -/
def fiscalYearClosesLastDayOfMarch (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (monthDay : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (monthDay = 331)

/-- A-29.1, s. 16. -/
def fundAgreementPowerGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (agreementInConformityWithLaw facilitatesImplementation : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (agreementInConformityWithLaw ∧ facilitatesImplementation)

/-- A-29.1, s. 17. -/
def nonAgencyClaimPaymentObligation
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (nonAgencyLenderQualifyingLoss regulatoryConditionsMet agencyRecommendedPayment : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (nonAgencyLenderQualifyingLoss ∧ regulatoryConditionsMet ∧ agencyRecommendedPayment)

/-- A-29.1, s. 17.1. -/
def provisionalClaimFilingGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (securityRealizationMayNotBePossibleForOverYear qualifyingLossOrExpense beforeOrdinaryClaim : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (securityRealizationMayNotBePossibleForOverYear ∧ qualifyingLossOrExpense ∧ beforeOrdinaryClaim)

/-- A-29.1, s. 17.2. -/
def agencyMayRequestClaimForInevitableLoss (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (qualifyingLossAppearsInevitableToAgency : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (qualifyingLossAppearsInevitableToAgency)

/-- A-29.1, s. 17.3. -/
def lateFilingMayLoseInterestCoverage
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (writtenRequestForCoveredMaterial sixtyDayPeriodExpired unmetRequest : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (writtenRequestForCoveredMaterial ∧ sixtyDayPeriodExpired ∧ unmetRequest)

/-- A-29.1, s. 17.4. -/
def recoveryPrescriptionWindow (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (withinFiveYearsFromFinalPayment : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (withinFiveYearsFromFinalPayment)

/-- A-29.1, s. 18. -/
def agencyLossPaymentGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (agencyRequested qualifyingAgencyLossOrExpense : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (agencyRequested ∧ qualifyingAgencyLossOrExpense)

/-- A-29.1, s. 19. -/
def ordinaryRecoveryRemittanceGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (agencyRecoveredOnLoanPreviouslyPaidByFund : Prop) (workingCapitalWithholdingApplies : Bool) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (agencyRecoveredOnLoanPreviouslyPaidByFund ∧ workingCapitalWithholdingApplies = false)

/-- A-29.1, s. 23.1. -/
def fundBorrowingAuthorizationGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (governmentAuthorizedBeforeBorrowing permissibleSecuritiesAndTerms : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (governmentAuthorizedBeforeBorrowing ∧ permissibleSecuritiesAndTerms)

/-- A-29.1, s. 23.2. -/
def statutoryEndowmentConversionPrincipal (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (advancePrincipalDollars : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (advancePrincipalDollars = 10000000)

/-- A-29.1, s. 23.3. -/
def governmentFinanceSupportPower (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (qualifyingGuarantee qualifyingAdvanceAuthority : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (qualifyingGuarantee ∨ qualifyingAdvanceAuthority)

/-- A-29.1, s. 23.4. -/
def preApril1992PaymentFromEndowmentIncome (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (coveredSectionFourObligation : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (dateYYYYMMDD < 19920401 ∧ coveredSectionFourObligation)

inductive FundPaymentCategory where
  | insuranceObligations
  | fundBorrowingInterest
  | dueFundBorrowingPrincipal
  | financeMinisterAdvanceInterest
  | financeMinisterAdvancePrincipal
  deriving DecidableEq

/-- A-29.1, s. 23.5. The categories correspond to paragraphs (a) through (e). -/
def fundAllocationPriorityOrder (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (orderedPayments : List FundPaymentCategory) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧
    19920401 ≤ dateYYYYMMDD ∧
    orderedPayments = [.insuranceObligations, .fundBorrowingInterest, .dueFundBorrowingPrincipal,
      .financeMinisterAdvanceInterest, .financeMinisterAdvancePrincipal]

/-- A-29.1, s. 23.6. -/
def idleFundSumsMustBeDeposited (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (noShortTermNeedForSection235Payments : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (noShortTermNeedForSection235Payments)

/-- A-29.1, s. 24. -/
def governmentInsuranceChargeRegulationPower (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (regulationPrescribesChargeEstablishment : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (regulationPrescribesChargeEstablishment)

/-- A-29.1, s. 25. -/
def earlierApprovedLoanDeemedGrantedFromThreshold
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (approvedBeforeAugust1978 eligibleInstrumentSigned : Prop) (signatureDateYYYYMMDD : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (approvedBeforeAugust1978 ∧ eligibleInstrumentSigned ∧ 19780801 ≤ signatureDateYYYYMMDD)

/-- A-29.1, s. 25.1. -/
def qualifyingSubrogatedLenderMayRetainInsurance
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (eligibleLenderOrDesignee qualifyingFarmLoanSubrogation : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (eligibleLenderOrDesignee ∧ qualifyingFarmLoanSubrogation)

/-- A-29.1, s. 26. -/
def generalInsuranceActExclusion (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (coveredFundOrPersonnel forStatutoryPurpose : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (coveredFundOrPersonnel ∧ forStatutoryPurpose)

/-- A-29.1, s. 27. -/
def agencyPersonnelNoExtraRemuneration (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (coveredAgencyRole providesServicesToFund : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (coveredAgencyRole ∧ providesServicesToFund)

/-- A-29.1, s. 28. -/
def annualAdministrationReportDeadline (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (monthDay : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (monthDay ≤ 930)

/-- A-29.1, s. 48. -/
def ministryAdministersInsuranceAct (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ministerOfAgricultureFisheriesAndFood : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ministerOfAgricultureFisheriesAndFood)

end QuebecLaw.HistoricalFarmForestryLoanInsurance.Provisions001To064
