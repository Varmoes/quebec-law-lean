namespace QuebecLaw.Watercourses.Provisions065To128

inductive Offender
  | naturalPerson | other

def inFineRange (bounds : Nat × Nat) (amount : Nat) : Prop :=
  bounds.1 ≤ amount ∧ amount ≤ bounds.2

def documentationFine : Offender → Nat × Nat
  | .naturalPerson => (1000, 100000)
  | .other => (3000, 600000)

def concessionFine : Offender → Nat × Nat
  | .naturalPerson => (2500, 250000)
  | .other => (7500, 1500000)

def seriousFine : Offender → Nat × Nat
  | .naturalPerson => (5000, 500000)
  | .other => (15000, 3000000)

/-- The published 2026 charge in cents per thousand kilowatt-hours. -/
def hydraulicCharge2026CentsPerThousandKWh : Nat := 409

/-- Section 69.6. The additional annual rate is five percent. -/
def additionalInstalmentInterestPercent : Nat := 5

/-- Section 84.1. A contrary rule may displace the ordinary interest start. -/
def noticeInterestAccrues (contraryRule : Prop) (daysAfterNotice : Nat) : Prop :=
  ¬ contraryRule ∧ 31 ≤ daysAfterNotice

/-- Section 62. Expropriation gate absent agreement for authorized work and only with protected interests respected. -/
def expropriationProceedingsRequired
    (privateTakingOrOccupationIndispensable unavoidablePrejudiceToPrivatePropertyOrRight noAgreement statutoryWorkPurpose noProtectedInterestPrejudiced : Prop) : Prop :=
  noAgreement ∧ statutoryWorkPurpose ∧ noProtectedInterestPrejudiced ∧ (privateTakingOrOccupationIndispensable ∨ unavoidablePrejudiceToPrivatePropertyOrRight)

/-- Section 65. Government tariff power for use of incremental stored water. -/
def governmentMaySetReservoirTariff
    (ministerReport applicantOwnsPossessesOrOperatesQualifyingReservoir othersUseIncrementalStoredWater : Prop) : Prop :=
  ministerReport ∧ applicantOwnsPossessesOrOperatesQualifyingReservoir ∧ othersUseIncrementalStoredWater

/-- Section 67. Acquisition by agreement in the public interest. -/
def governmentMayAcquireCoveredWork
    (coveredWork governmentDeemsPublicInterest byAgreement : Prop) : Prop :=
  coveredWork ∧ governmentDeemsPublicInterest ∧ byAgreement

/-- Section 68. Payment into Generations Fund and 2026 rate represented separately. -/
def hydraulicChargeDue
    (holdsHydraulicPowersInQuebec generatedElectricityFromThosePowers exemptUnderSection69_2 : Prop) : Prop :=
  holdsHydraulicPowersInQuebec ∧ generatedElectricityFromThosePowers ∧ ¬ exemptUnderSection69_2

/-- Section 69.2. Ordinary exemption and exceptions for Hydro-Québec and specified regional county municipalities. -/
def hydraulicChargeExemptionApplies
    (municipality qualifyingRuralElectricityCooperative stateMandatary hydroQuebec regionalCountyMunicipalityInSection111Partnership : Prop) : Prop :=
  (municipality ∨ qualifyingRuralElectricityCooperative ∨ stateMandatary) ∧ ¬ hydroQuebec ∧ ¬ regionalCountyMunicipalityInSection111Partnership

/-- Section 69.3. Balance due within the two-month period after year-end. -/
def ordinaryAnnualBalanceTimely
    (withinTwoCalendarMonthsOfYearEnd : Prop) : Prop :=
  withinTwoCalendarMonthsOfYearEnd

/-- Section 69.4. Interest on unpaid annual balance after report deadline. -/
def annualChargeInterestApplies
    (annualCharge paidBeforeReportDeadline : Nat) : Prop :=
  paidBeforeReportDeadline < annualCharge

/-- Section 69.5. Interest on unpaid instalment or part. -/
def instalmentInterestApplies
    (owingUnderSection69_3 unpaidPaymentOrPart : Prop) : Prop :=
  owingUnderSection69_3 ∧ unpaidPaymentOrPart

/-- Section 69.6. Additional five percent annual interest for s. 69.5 period. -/
def additionalInstalmentInterestApplies
    (interestPayableUnderSection69_5 unpaidInstalmentOrPart : Prop) : Prop :=
  interestPayableUnderSection69_5 ∧ unpaidInstalmentOrPart

/-- Section 70. Affidavit-supported annual report to both ministers. -/
def annualGenerationReportComplies
    (sentToBothMinisters declarantAffidavit statesQuebecAnnualProduction : Prop) : Prop :=
  sentToBothMinisters ∧ declarantAffidavit ∧ statesQuebecAnnualProduction

/-- Section 74. Documentation to both ministers for covered works. -/
def coveredWorkDocumentationRequired
    (intendsCoveredWaterRetainingWork notOtherwiseSubjectToAct : Prop) : Prop :=
  intendsCoveredWaterRetainingWork ∧ notOtherwiseSubjectToAct

/-- Section 80. Broad definition independent of time and prior approval. -/
def workWithinDivisionDefinition
    (coveredConstruction : Prop) : Prop :=
  coveredConstruction

/-- Section 83.1. Order for legal opinion concerning affected rights. -/
def ministerMayOrderLegalAdvice
    (operatorOfWork adviceConcernsRightsOverAffectedLand : Prop) : Prop :=
  operatorOfWork ∧ adviceConcernsRightsOverAffectedLand

/-- Section 83.2. Court authority for unlawful work and restoration. -/
def courtMayOrderRemovalOrRestoration
    (applicationByAttorneyGeneralOrInterestedParty unlawfullyConstructedOrOperatedWork : Prop) : Prop :=
  applicationByAttorneyGeneralOrInterestedParty ∧ unlawfullyConstructedOrOperatedWork

/-- Section 83.3. Fine categories for proven breaches of notices, publication and residual obligations. -/
def section83_3FineWithinRange
    (offenceEstablished : Prop) (offender : Offender) (amount : Nat) : Prop :=
  offenceEstablished ∧ inFineRange (documentationFine offender) amount

/-- Section 83.4. Fine categories for established charge, concession and statutory compliance offences. -/
def section83_4FineWithinRange
    (offenceEstablished : Prop) (offender : Offender) (amount : Nat) : Prop :=
  offenceEstablished ∧ inFineRange (concessionFine offender) amount

/-- Section 83.5. Fine categories for established statutory offences. -/
def section83_5FineWithinRange
    (offenceEstablished : Prop) (offender : Offender) (amount : Nat) : Prop :=
  offenceEstablished ∧ inFineRange (seriousFine offender) amount

/-- Section 83.6. Second offence doubles, later offences triple the fine limits. -/
def repeatFineBoundMatches
    (offenceCount baseBound adjustedBound : Nat) : Prop :=
  2 ≤ offenceCount ∧ adjustedBound = (if offenceCount = 2 then 2 else 3) * baseBound

/-- Section 83.7. Director/officer fine limits twice natural-person limits. -/
def directorOfficerFineBoundMatches
    (directorOrOfficerCommittedOffence : Prop) (naturalPersonBound adjustedBound : Nat) : Prop :=
  directorOrOfficerCommittedOffence ∧ adjustedBound = 2 * naturalPersonBound

/-- Section 83.8. Each continuing day counts separately. -/
def eachDaySeparateOffence
    (continuesCoveredOffenceOnDay : Prop) : Prop :=
  continuesCoveredOffenceOnDay

/-- Section 83.9. Liability for aiding, advising, encouraging or inciting. -/
def accessoryLiabilityApplies
    (offenceUnderActOrRegulation aidsAdvisesEncouragesOrIncites : Prop) : Prop :=
  offenceUnderActOrRegulation ∧ aidsAdvisesEncouragesOrIncites

/-- Section 83.10. Attribution through agent or employee, subject to diligence defence. -/
def offenceAttributedThroughAgent
    (provedAgentMandataryOrEmployeeOffence dueDiligenceAndPrecautionsEstablished : Prop) : Prop :=
  provedAgentMandataryOrEmployeeOffence ∧ ¬ dueDiligenceAndPrecautionsEstablished

/-- Section 83.11. Director or officer presumption with diligence defence. -/
def directorOrOfficerPresumedResponsible
    (entityOffenceEstablished qualifyingDirectorOrOfficer dueDiligenceAndPrecautionsEstablished : Prop) : Prop :=
  entityOffenceEstablished ∧ qualifyingDirectorOrOfficer ∧ ¬ dueDiligenceAndPrecautionsEstablished

/-- Section 83.12. Reasons required if minimum fine notwithstanding aggravating factor. -/
def minimumFineWithAggravationRequiresReasons
    (aggravatingFactorPresent minimumFineImposed : Prop) : Prop :=
  aggravatingFactorPresent ∧ minimumFineImposed

/-- Section 83.13. Additional fine capped by realized benefit. -/
def extraBenefitFineAllowed
    (applicationWithStatementOfOffence : Prop) (fine financialBenefit : Nat) : Prop :=
  applicationWithStatementOfOffence ∧ fine ≤ financialBenefit

/-- Section 83.14. Judgment may include statutory remedial orders. -/
def remedialOrderAvailable
    (coveredConviction orderWithinStatutoryPowers : Prop) : Prop :=
  coveredConviction ∧ orderWithinStatutoryPowers

/-- Section 83.15. Ten-day prior notice unless parties before judge. -/
def coveredRemedialApplicationNoticeComplies
    (partiesBeforeJudge : Prop) (priorNoticeDays : Nat) : Prop :=
  partiesBeforeJudge ∨ 10 ≤ priorNoticeDays

/-- Section 83.16. Ability-to-pay discretion after financial proof. -/
def judgeMayConsiderAbilityToPay
    (fineAboveMinimumOrSetsPaymentTime assetsAndLiabilitiesProved : Prop) : Prop :=
  fineAboveMinimumOrSetsPaymentTime ∧ assetsAndLiabilitiesProved

/-- Section 83.17. Five-year standard limit or qualifying inspection-based extension. -/
def penalProceedingTimely
    (withinFiveYearsFromOffence falseRepresentationsToQualifiedOfficial withinTwoYearsFromInspectionStart : Prop) : Prop :=
  withinFiveYearsFromOffence ∨ (falseRepresentationsToQualifiedOfficial ∧ withinTwoYearsFromInspectionStart)

/-- Section 84. Legal entry and records authority and its statutory preconditions. -/
def inspectionAuthorityApplies
    (ministerOrAuthorizedPerson reasonableTime statutoryPurpose : Prop) : Prop :=
  ministerOrAuthorizedPerson ∧ reasonableTime ∧ statutoryPurpose

/-- Section 84.1. Claim by notified notice and separate thirty-first day interest rule. -/
def noticeMayClaimAmountOwing
    (amountOwedUnderActOrRegulations noticeNotifiedToDebtor : Prop) : Prop :=
  amountOwedUnderActOrRegulations ∧ noticeNotifiedToDebtor

/-- Section 84.2. Director/officer solidarity for default subject to diligence defence. -/
def directorOrOfficerSolidarilyLiable
    (legalPersonDefaulted directorOrOfficer dueCareAndDiligenceEstablished : Prop) : Prop :=
  legalPersonDefaulted ∧ directorOrOfficer ∧ ¬ dueCareAndDiligenceEstablished

/-- Section 84.3. Legal hypothec securing statutory debts. -/
def legalHypothecSecuresAmount
    (owedToMinisterUnderActOrRegulations : Prop) : Prop :=
  owedToMinisterUnderActOrRegulations

/-- Section 84.4. Payment agreement for statutory debt, subject to non-admission rule. -/
def paymentAgreementAvailable
    (debtorAndMinisterAgree amountOwing : Prop) : Prop :=
  debtorAndMinisterAgree ∧ amountOwing

/-- Section 84.5. Certificate after default and applicable deadline or statutory early trigger. -/
def recoveryCertificateMayIssue
    (notPaidInFullOrPaymentAgreementBreached deadlineExpiredOrMinisterFindsAttemptToEvadePayment : Prop) : Prop :=
  notPaidInFullOrPaymentAgreementBreached ∧ deadlineExpiredOrMinisterFindsAttemptToEvadePayment

/-- Section 84.6. Fiscal refund setoff interrupts prescription. -/
def fiscalRefundSetoffInterruptsPrescription
    (recoveryCertificateIssued refundAppliedUnderSection31 : Prop) : Prop :=
  recoveryCertificateIssued ∧ refundAppliedUnderSection31

/-- Section 84.7. Filing confers final-judgment enforcement effect. -/
def debtDecisionBecomesEnforceableUponFiling
    (certificateAndFinalDecisionFiledInCompetentCourt : Prop) : Prop :=
  certificateAndFinalDecisionFiledInCompetentCourt

/-- Section 84.8. Recovery charge in prescribed circumstances. -/
def ministerialRecoveryChargePayable
    (orderPrescribesCharge conditionsAndCasesMet : Prop) : Prop :=
  orderPrescribesCharge ∧ conditionsAndCasesMet

/-- Section 84.9. Recovery powers delegated by agreement. -/
def recoveryPowersMayBeDelegated
    (agreementWithOtherMinisterOrBody powerConcernsRecoveryUnderActOrRegulations : Prop) : Prop :=
  agreementWithOtherMinisterOrBody ∧ powerConcernsRecoveryUnderActOrRegulations

/-- Section 84.10. Tribunal challenge for order or notice of claim. -/
def tribunalContestationAvailable
    (concernedPersonOrPartnership challengesMinisterOrderOrNoticeOfClaimUnderAct : Prop) : Prop :=
  concernedPersonOrPartnership ∧ challengesMinisterOrderOrNoticeOfClaimUnderAct

/-- Section 88. Regulation power for concession charges or flood plain recognition. -/
def concessionOrFloodPlainRegulationWithinAuthority
    (concernsConcessionChargesOrRecognizesSection8FloodPlain : Prop) : Prop :=
  concernsConcessionChargesOrRecognizesSection8FloodPlain

/-- Section 88.1. Regulatory fine ceiling tied to s. 83.5. -/
def regulatoryFineMaximumPermitted
    (governmentDeterminesRegulatoryOffence : Prop) (offender : Offender) (maximum : Nat) : Prop :=
  governmentDeterminesRegulatoryOffence ∧ maximum ≤ (seriousFine offender).2

end QuebecLaw.Watercourses.Provisions065To128
