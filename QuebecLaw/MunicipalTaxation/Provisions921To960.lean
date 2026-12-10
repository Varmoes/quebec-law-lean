namespace QuebecLaw.MunicipalTaxation.Provisions921To960

/-- Apply the historical rule only to a matter for which the transitional version and
factual period have been verified. -/
def HistoricalTransitionApplies (verifiedHistoricalApplicability modeledRule : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ modeledRule

/-- F-2.1, s. 510. -/
def AssessorMandateContinues510
    (assessorOrDeputyOnDecember211979 mandateExpiredOrLawfullyTerminated : Prop) : Prop :=
  assessorOrDeputyOnDecember211979 ∧ ¬ mandateExpiredOrLawfullyTerminated

/-- F-2.1, s. 512. -/
def ChapterIXApplicableFrom512 (dateYYYYMMDD : Nat) : Prop :=
  19791221 ≤ dateYYYYMMDD

/-- F-2.1, s. 513. -/
def AssessmentBoardSuccession513 (oldBoardPowersObligationsPersonnelOrRecords : Prop) : Prop :=
  oldBoardPowersObligationsPersonnelOrRecords

/-- F-2.1, s. 514. -/
def PriorBoardActContinues514
    (performedByOrRespectingFormerBoardOrStaff beforeDecember211979 consistentWithNewAct : Prop) : Prop :=
  performedByOrRespectingFormerBoardOrStaff ∧ beforeDecember211979 ∧ consistentWithNewAct

/-- F-2.1, s. 515. -/
def OldBoardComplaintJurisdiction515
    (section44BoardExistedDecember211979 fiscalPeriodBefore1980 withinOldJurisdiction : Prop) : Prop :=
  section44BoardExistedDecember211979 ∧ fiscalPeriodBefore1980 ∧ withinOldJurisdiction

/-- F-2.1, s. 515.1. -/
def SingleMemberDivision515_1
    (wasBoardMemberOnDecember191981 complaintWithinDivisionJurisdiction : Prop) : Prop :=
  wasBoardMemberOnDecember191981 ∧ complaintWithinDivisionJurisdiction

/-- F-2.1, s. 516. -/
def OldLawAppliesToComplaintDecision516
    (complaintDecisionConcernsCoveredRoll fiscalPeriodBefore1980 : Prop) : Prop :=
  complaintDecisionConcernsCoveredRoll ∧ fiscalPeriodBefore1980

/-- F-2.1, s. 518. -/
def VacantLandSurtaxResolutionValid518
    (ordersIdentificationFor1980Roll passedAndTransmittedUnderOldAct : Prop) : Prop :=
  ordersIdentificationFor1980Roll ∧ passedAndTransmittedUnderOldAct

/-- F-2.1, s. 519. -/
def RecognitionDecisionContinues519
    (commissionDecisionRecognizedUnderOldAct18Paragraph1Subparagraph10 : Prop) : Prop :=
  commissionDecisionRecognizedUnderOldAct18Paragraph1Subparagraph10

/-- F-2.1, s. 519.1. -/
def RecognitionRetroactiveDate519_1
    (qualifyingApplicationForFiscal1980 filedBeforeJuly11981 commissionOrdersRetroactivity : Prop) : Prop :=
  qualifyingApplicationForFiscal1980 ∧ filedBeforeJuly11981 ∧ commissionOrdersRetroactivity

/-- F-2.1, s. 520. -/
def ExemptionAgreementContinues520 (agreementUnderOldActSection18Paragraph5 expired : Prop) : Prop :=
  agreementUnderOldActSection18Paragraph5 ∧ ¬ expired

/-- F-2.1, s. 521. -/
def HistoricGolfCourseFiling521
    (deedSurveyPlanAndDescriptionFiledUnderOldAct22 proofFurnishedToMunicipality : Prop) : Prop :=
  deedSurveyPlanAndDescriptionFiledUnderOldAct22 ∧ proofFurnishedToMunicipality

/-- F-2.1, s. 522. -/
def FormerTariffContinues522
    (tariffEstablishedUnderOldAct82 newSection262Paragraph1RegulationInForce : Prop) : Prop :=
  tariffEstablishedUnderOldAct82 ∧ ¬ newSection262Paragraph1RegulationInForce

/-- F-2.1, s. 523. -/
def ForeignGovernmentExemptionOrder523
    (oldAct19OrderExemptsForeignGovernmentImmovables : Prop) : Prop :=
  oldAct19OrderExemptsForeignGovernmentImmovables

/-- F-2.1, s. 525. -/
def FormerRegulationContinues525
    (regulationMadeUnderOldAct98 newRegulationInForceUnder262Paragraph4 : Prop) : Prop :=
  regulationMadeUnderOldAct98 ∧ ¬ newRegulationInForceUnder262Paragraph4

/-- F-2.1, s. 526. -/
def DeemedAssessmentRegulation526 (regulationMadeUnderOldAct7Paragraph2 : Prop) : Prop :=
  regulationMadeUnderOldAct7Paragraph2

/-- F-2.1, s. 527. -/
def LegacyAssessmentNoticeContent527
    (newRegulationNotYetInForce namesAssessmentUnitsOrBusinesses listsValues statesFactorAndProportionIfKnown complaintMethodAndDeadline : Prop) : Prop :=
  newRegulationNotYetInForce ∧
    namesAssessmentUnitsOrBusinesses ∧ listsValues ∧ statesFactorAndProportionIfKnown ∧ complaintMethodAndDeadline

/-- F-2.1, s. 528. -/
def FormerComplaintForm528
    (authorizedFormUnderOldAct65 newRegulationUnder263Paragraph2dInForce : Prop) : Prop :=
  authorizedFormUnderOldAct65 ∧ ¬ newRegulationUnder263Paragraph2dInForce

/-- F-2.1, s. 529. -/
def FormerDeclarationForm529
    (authorizedOldAct97Form newSection265FormPrescribed forHistoricalSection225Use : Prop) : Prop :=
  authorizedOldAct97Form ∧ ¬ newSection265FormPrescribed ∧ forHistoricalSection225Use

/-- F-2.1, s. 530. -/
def HistoricalRollValid530 (rollFor1980 madeAndDepositedUnderOldAct : Prop) : Prop :=
  rollFor1980 ∧ madeAndDepositedUnderOldAct

/-- F-2.1, s. 531. -/
def HistoricalRollAmendment531
    (coveredRoll amendmentCompliesWithChapterXV : Prop) (amendmentDateYYYYMMDD effectiveDateYYYYMMDD : Nat) : Prop :=
  coveredRoll ∧
    amendmentCompliesWithChapterXV ∧ amendmentDateYYYYMMDD < 19800915 ∧ 19800101 ≤ effectiveDateYYYYMMDD

/-- F-2.1, s. 532. -/
def HistoricalRollApplication532
    (applicationUnder37ForSection531 : Prop) (applicationDateYYYYMMDD : Nat) : Prop :=
  applicationUnder37ForSection531 ∧ applicationDateYYYYMMDD < 19800301

/-- F-2.1, s. 533. -/
def HistoricalRentalRoll533
    (no1980RentalRollAsOfDecember211979 section185ResolutionAdoptedAndTransmittedBeforeFebruary291980 : Prop) : Prop :=
  no1980RentalRollAsOfDecember211979 ∧
    section185ResolutionAdoptedAndTransmittedBeforeFebruary291980

/-- F-2.1, s. 534. -/
def HistoricalBudgetDefaultExtensionMonths534 : Nat :=
  3

/-- F-2.1, s. 535. -/
def HistoricalBudgetVoid535
    (budgetUnder534For1980 automaticallyInForceBeforeDecember211979 : Prop) : Prop :=
  budgetUnder534For1980 ∧ automaticallyInForceBeforeDecember211979

/-- F-2.1, s. 536. -/
def HistoricalAvailabilityFraction536 (montrealOrQuebecCity : Bool) : Nat × Nat :=
  if montrealOrQuebecCity then (3, 4) else (1, 2)

/-- F-2.1, s. 537. -/
def ProvisionalTaxAccountDuty537 (fiscalPeriod1980 electsFinalOnlyUnder547 : Prop) : Prop :=
  fiscalPeriod1980 ∧ ¬ electsFinalOnlyUnder547

/-- F-2.1, s. 538. -/
def ProvisionalAccountRecipient538
    (taxableImmovableEnteredInPersonsNameOnCurrentRoll taxableAndEnteredForPeriodBegun1979 onOrAfterJanuary11980 : Prop) : Prop :=
  taxableImmovableEnteredInPersonsNameOnCurrentRoll ∧
    taxableAndEnteredForPeriodBegun1979 ∧ onOrAfterJanuary11980

/-- F-2.1, s. 539. -/
def ProvisionalAccountCap539 (accountCents comparablePriorAmountAnnualizedCents : Nat) : Prop :=
  accountCents ≤ comparablePriorAmountAnnualizedCents

/-- F-2.1, s. 540. -/
def ProvisionalRevenueAdjustment540
    (taxRevenue generalRevenue increaseNumerator increaseDenominator : Nat) : Prop :=
  0 < taxRevenue ∧
    0 < increaseDenominator ∧ 2 * taxRevenue < generalRevenue ∧ increaseNumerator * (2 * taxRevenue) = increaseDenominator * (generalRevenue - 2 * taxRevenue)

/-- F-2.1, s. 541. -/
def ProvisionalLoanTax541
    (loanOrBondFirstRepaymentBeforeJuly11980 financingTaxBasedOnPropertyValue calculatedFromRollInForce : Prop) : Prop :=
  loanOrBondFirstRepaymentBeforeJuly11980 ∧
    financingTaxBasedOnPropertyValue ∧ calculatedFromRollInForce

/-- F-2.1, s. 542. -/
def NoPriorBudgetRules542 (noBudgetForFiscalPeriodBegun1979 : Prop) : Prop :=
  noBudgetForFiscalPeriodBegun1979

/-- F-2.1, s. 543. -/
def ProvisionalCollectionRoll543 (forAccountsUnder537 : Prop) : Prop :=
  forAccountsUnder537

/-- F-2.1, s. 544. -/
def FinalAccountAfterProvisional544
    (provisionalAccountSentUnder537 sendingAfterJuly11980 ministerEstimateReceived budgetAdoptedAmendedOrReplaced : Prop) : Prop :=
  provisionalAccountSentUnder537 ∧
    sendingAfterJuly11980 ∧ ministerEstimateReceived ∧ budgetAdoptedAmendedOrReplaced

/-- F-2.1, s. 545. -/
def FinalAccountRecipient545
    (personNamedInApplicableRoll subjectToImposedTax provisionalAccountPreviouslySent : Prop) : Prop :=
  personNamedInApplicableRoll ∧ (subjectToImposedTax ∨ provisionalAccountPreviouslySent)

/-- F-2.1, s. 546. -/
def FinalAccountRefundClock546
    (coveredFinalAccountUnder545 : Bool) (dateFinalAccountSent : Nat) : Option Nat :=
  if coveredFinalAccountUnder545 then some dateFinalAccountSent else none

/-- F-2.1, s. 547. -/
def FinalOnlyElection547
    (municipalCorporationElectsFinalOnlyFor1980 meets544Conditions montrealWaterOrServiceTax : Prop) : Prop :=
  municipalCorporationElectsFinalOnlyFor1980 ∧ (meets544Conditions ∨ montrealWaterOrServiceTax)

end QuebecLaw.MunicipalTaxation.Provisions921To960
