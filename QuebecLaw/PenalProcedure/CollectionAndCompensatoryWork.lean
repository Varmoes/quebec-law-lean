namespace QuebecLaw.PenalProcedure.CollectionAndCompensatoryWork

/-- Article 324. Conditions for collector’s warrant application. -/
def collectionAppearanceWarrantMayBeRequested (defendantCannotBeFound sumsRemainUnpaid collectorAppliedToJudge : Prop) : Prop :=
  defendantCannotBeFound ∧ sumsRemainUnpaid ∧ collectorAppliedToJudge

/-- Article 324. Release when the defendant cannot be brought before the collector forthwith. -/
def appearanceWarrantConditionalReleaseRequired
    (cannotAppearForthwith addressRequirementsMet undertakingGiven : Prop) : Prop :=
  cannotAppearForthwith ∧ addressRequirementsMet ∧ undertakingGiven

/-- Article 324. Persistent refusal before the authorized judge triggers committal. -/
def persistentRefusalCommittalRequired
    (broughtBeforeAuthorizedJudge persistsInRefusingAddressOrUndertaking : Prop) : Prop :=
  broughtBeforeAuthorizedJudge ∧ persistsInRefusingAddressOrUndertaking

/-- Article 325. Full payment suspends warrant execution. -/
def appearanceWarrantExecutionSuspended (totalAmountDuePaid : Prop) : Prop :=
  totalAmountDuePaid

/-- Article 326. Contents and authentication of warrant. -/
def appearanceWarrantFormComplies (namesDefendant statesGrounds ordersAppearanceForPayment signedByIssuingJudge : Prop) : Prop :=
  namesDefendant ∧ statesGrounds ∧ ordersAppearanceForPayment ∧ signedByIssuingJudge

/-- Article 327. Payment extension. -/
def paymentExtensionMayBeGranted (defendantApplied financialSituationExamined collectorBelievesAbleToPay extensionJustified : Prop) : Prop :=
  defendantApplied ∧ financialSituationExamined ∧ collectorBelievesAbleToPay ∧ extensionJustified

/-- Article 328. Written instalment agreement. -/
def instalmentAgreementComplies (written collectorAndDefendantAgree scheduleAndConditionsDetermined : Prop) : Prop :=
  written ∧ collectorAndDefendantAgree ∧ scheduleAndConditionsDetermined

/-- Article 329. Payment default and seizure authority. -/
def seizureMayProceed (paymentPeriodExpired instalmentAgreementBreached : Prop) : Prop :=
  paymentPeriodExpired ∨ instalmentAgreementBreached

/-- Article 330. Execution notice and seizure procedure. -/
def collectionSeizureProcedureComplies (civilExecutionRulesSubjectToPenalOverrides noticePreparedAndFiled routeSpecificRolesAndServiceComply : Prop) : Prop :=
  civilExecutionRulesSubjectToPenalOverrides ∧ noticePreparedAndFiled ∧ routeSpecificRolesAndServiceComply

/-- Article 331. Jurisdiction over seizure disputes. -/
def seizureCourtHasJurisdiction (paymentOrderMunicipal courtIsOrderingMunicipalCourt superiorOrQuebecCourtByAmount : Prop) : Prop :=
  (paymentOrderMunicipal ∧ courtIsOrderingMunicipalCourt) ∨ (¬ paymentOrderMunicipal ∧ superiorOrQuebecCourtByAmount)

/-- Article 332. Prior judicial authorization for immovable seizure. -/
def immovableSeizureAuthorized (immediateJudicialAuthorization conditionalJudicialAuthorization refusesOrNeglectsCompensatoryWork : Prop) : Prop :=
  immediateJudicialAuthorization ∨ (conditionalJudicialAuthorization ∧ refusesOrNeglectsCompensatoryWork)

/-- Article 332.1. Vehicle seizure authorization. -/
def vehicleSeizureAuthority (qualifyingParkingOrTrafficPaymentOrder registeredToDefendant localCollectorDirection authorizedActor saleUnderJudicialAuthorityPurpose : Prop) : Prop :=
  qualifyingParkingOrTrafficPaymentOrder ∧ registeredToDefendant ∧ localCollectorDirection ∧ authorizedActor ∧ saleUnderJudicialAuthorityPurpose

/-- Article 332.2. Location and notice safeguards. -/
def vehicleLocationAndNoticeComplies (parkedOnPublicRoadOrMunicipalLand immobilized visibleNoticeWithWarningAndRemovalContact : Prop) : Prop :=
  parkedOnPublicRoadOrMunicipalLand ∧ (immobilized → visibleNoticeWithWarningAndRemovalContact)

/-- Article 332.3. Recovery of vehicle possession. -/
def vehicleRecoveryAllowed (writtenAgreementWithCollector fineAndApplicableCostsPaid : Prop) : Prop :=
  writtenAgreementWithCollector ∨ fineAndApplicableCostsPaid

/-- Article 333. Duty to offer available work. -/
def compensatoryWorkOfferRequired (reasonableGroundsSeizureInsufficient examinedFinances unableToPay availableWorkProgram : Prop) : Prop :=
  reasonableGroundsSeizureInsufficient ∧ examinedFinances ∧ unableToPay ∧ availableWorkProgram

/-- Article 334. Work assignment and youth supervision. -/
def compensatoryWorkAssignmentComplies (defendantUnder18 : Prop) (collectorOrDesigneeDetermined localYouthProtectionDirectorDeterminesAndSupervises : Prop) : Prop :=
  (defendantUnder18 → localYouthProtectionDirectorDeterminesAndSupervises) ∧ (¬ defendantUnder18 → collectorOrDesigneeDetermined)

/-- Article 335. Written work agreement and payment. -/
def allAgreementSumsPaidByWork (defendantAgreedInWriting agreedWorkPerformed : Prop) : Prop :=
  defendantAgreedInWriting ∧ agreedWorkPerformed

/-- Article 336. Work duration and rounding. -/
def workDurationComplies (amountsAggregated scheduleCalculationsAndRoundingApplied alternativeMeasuresOrUnmodified : Prop) : Prop :=
  amountsAggregated ∧ scheduleCalculationsAndRoundingApplied ∧ alternativeMeasuresOrUnmodified

/-- Article 337. 1,500-hour cap and alternative measures exception. -/
def workHourLimitComplies (alternativeMeasures : Prop) (hours : Nat) : Prop :=
  alternativeMeasures ∨ hours ≤ 1500

/-- Article 338. Work completion deadline. -/
def workDeadlineComplies (alternativeMeasures : Prop) (sumsDueCents elapsedMonths : Nat) : Prop :=
  alternativeMeasures ∨ (if 1000000 < sumsDueCents then elapsedMonths ≤ 24 else elapsedMonths ≤ 12)

/-- Article 339. Work completion report and discharge. -/
def workDischargeApplies (workComplete authorizedReport collectorSignedReport : Prop) : Prop :=
  workComplete ∧ authorizedReport ∧ collectorSignedReport

/-- Article 340. Listed labour and public-service exclusions. -/
def listedLabourRulesExcluded (compensatoryWorkUnderChapter instrumentOrPartListed : Prop) : Prop :=
  compensatoryWorkUnderChapter ∧ instrumentOrPartListed

/-- Article 341. Occupational health protections that remain applicable. -/
def occupationalHealthSectionApplies (compensatoryWorkUnderChapter section51Paragraph11 : Prop) (sectionNumber : Nat) : Prop :=
  compensatoryWorkUnderChapter ∧ ((12 ≤ sectionNumber ∧ sectionNumber ≤ 48) ∨ (sectionNumber = 51 ∧ section51Paragraph11))

/-- Article 342. Full payment before work. -/
def fullPaymentBeforeWorkAllowed (agreedToWork beforeWorkBegins paysAgreementCollector : Prop) : Prop :=
  agreedToWork ∧ beforeWorkBegins ∧ paysAgreementCollector

/-- Article 343. Balance payment during work. -/
def balancePaymentDuringWorkAllowed (carryingOutWork paysBalanceToCollector : Prop) : Prop :=
  carryingOutWork ∧ paysBalanceToCollector

/-- Article 344. Partial payment before or during work. -/
def partialPaymentAllowed (agreedToWork beforeOrDuringWork paysAgreementCollector : Prop) : Prop :=
  agreedToWork ∧ beforeOrDuringWork ∧ paysAgreementCollector

/-- Article 345. Proportional reduction survives incomplete work. -/
def uncompletedWorkReductionApplies (ceasedBeforeCompletion positiveCompletedOrPaidHours : Prop) : Prop :=
  ceasedBeforeCompletion ∧ positiveCompletedOrPaidHours

/-- Article 345.1. Costs-first allocation and agreement priorities. -/
def fineCostAllocationComplies (fineSentenceAndPaymentWorkOrImprisonment costsCreditedFirst agreementApplies prioritizedApplicableJudgment : Prop) : Prop :=
  (fineSentenceAndPaymentWorkOrImprisonment → costsCreditedFirst) ∧ (agreementApplies → prioritizedApplicableJudgment)

/-- Article 345.2. Remittance of part of recovered costs. -/
def prosecutionCostsRemittanceRequired (qualifyingArticle9ProsecutingParty disbursedProsecutionSums regulatoryConditionsMet : Prop) : Prop :=
  qualifyingArticle9ProsecutingParty ∧ disbursedProsecutionSums ∧ regulatoryConditionsMet

/-- Article 345.3. Recovery division scope. -/
def recoveryDivisionApplies (sumsDueUnderCode sumsCoveredByDivisionIII : Prop) : Prop :=
  sumsDueUnderCode ∧ ¬ sumsCoveredByDivisionIII

/-- Article 346. Threshold for committal application. -/
def committalApplicationMayBeMade (sumsUnpaid failedToAppearUnderAgreement couldNotOfferWork refusedOrNeglectedWork : Prop) : Prop :=
  sumsUnpaid ∧ (failedToAppearUnderAgreement ∨ couldNotOfferWork ∨ refusedOrNeglectedWork)

/-- Article 347. Judicial conditions and written reasons for committal. -/
def committalOrderSafeguardsSatisfied (otherMeasuresCannotFullyRecover refusalOrNeglectWithoutReasonableExcuse reasonsRecordedInWriting : Prop) : Prop :=
  otherMeasuresCannotFullyRecover ∧ refusalOrNeglectWithoutReasonableExcuse ∧ reasonsRecordedInWriting


/-- Article 336. Round a schedule portion to the nearest hour, taking ties downward. Supply a positive denominator. -/
def roundedPortionHours (numerator denominator : Nat) : Nat :=
  numerator / denominator + if denominator < 2 * (numerator % denominator) then 1 else 0

/-- Articles 343 and 345. Exact proportional credit, before any applicable money rounding. -/
def workCreditComplies (originalAmount originalHours completedOrPaidHours creditedAmount : Nat) :
    Prop :=
  0 < originalHours ∧ completedOrPaidHours ≤ originalHours ∧
    creditedAmount * originalHours = originalAmount * completedOrPaidHours

/-- Article 344. Exact proportional reduction in hours, before any applicable hour rounding. -/
def paymentHourReductionComplies (originalAmount originalHours amountPaid reducedHours : Nat) :
    Prop :=
  0 < originalAmount ∧ amountPaid ≤ originalAmount ∧
    reducedHours * originalAmount = originalHours * amountPaid

end QuebecLaw.PenalProcedure.CollectionAndCompensatoryWork
