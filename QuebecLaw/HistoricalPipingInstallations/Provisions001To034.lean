namespace QuebecLaw.HistoricalPipingInstallations.Provisions001To034

/-- Archived I-12.1 was replaced on 1 October 2002. -/
def historicalScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ dateYYYYMMDD < 20021001

private def ordinaryFineRange (naturalPerson : Bool) (multiplier dollars : Nat) : Prop :=
  if naturalPerson then 325 * multiplier ≤ dollars ∧ dollars ≤ 700 * multiplier
  else 700 * multiplier ≤ dollars ∧ dollars ≤ 1400 * multiplier

/-- I-12.1, s. 1. -/
def miningActMineExcluded (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (mineGovernedByMiningAct pipingActAppliesToMine : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (mineGovernedByMiningAct → ¬ pipingActAppliesToMine)

/-- I-12.1, s. 2. -/
def historicalPipingContractorDefinition (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (performsOrCausesWorkForAnother qualifyingPipingSystem qualifyingPipingWork : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (performsOrCausesWorkForAnother ∧ qualifyingPipingSystem ∧ qualifyingPipingWork)

/-- I-12.1, s. 4. -/
def historicalBoardDelegationGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (delegationInWriting withinSpecifiedScope statutoryRecipient : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (delegationInWriting ∧ withinSpecifiedScope ∧ statutoryRecipient)

/-- I-12.1, s. 12. -/
def historicalPlumbingLicenceSuspensionGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (buildingActLicence failsToAlterNoncompliantPlumbing section129Point3Agreement activeDecisionMakerIsCorporation activeDecisionMakerIsBoard : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (buildingActLicence ∧ failsToAlterNoncompliantPlumbing ∧ (section129Point3Agreement → activeDecisionMakerIsCorporation) ∧ (¬ section129Point3Agreement → activeDecisionMakerIsBoard))

/-- I-12.1, s. 13. -/
def historicalInspectionFeeDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (prescribedInspectionFee contractorPays boardCollectsAndRemitsToMinisterOfFinance : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (prescribedInspectionFee → contractorPays ∧ boardCollectsAndRemitsToMinisterOfFinance)

/-- I-12.1, s. 15. -/
def historicalPipingOffenceGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (obstructedInspectorOrOfficer unpaidPrescribedInspectionFees contravenedActOrRegulations : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (obstructedInspectorOrOfficer ∨ unpaidPrescribedInspectionFees ∨ contravenedActOrRegulations)

/-- I-12.1, s. 15.1. -/
def historicalPipingOffenceFineRange (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (section15Conviction noAlternativeSentenceProvided : Prop) (naturalPerson : Bool) (priorConvictions fineDollars : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (section15Conviction ∧ noAlternativeSentenceProvided ∧ ordinaryFineRange naturalPerson (min 3 (priorConvictions + 1)) fineDollars)

/-- I-12.1, s. 15.2. -/
def historicalInspectorOrderOffenceDailyFineRange (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (failsToComplyWithSection20Point3Order : Prop) (naturalPerson : Bool) (dailyFineDollars : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (failsToComplyWithSection20Point3Order ∧ ordinaryFineRange naturalPerson 1 dailyFineDollars)

/-- I-12.1, s. 19. -/
def historicalPipingProsecutionTimeGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (withinOneYearOfProsecutorAwareness noMoreThanFiveYearsFromOffence : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (withinOneYearOfProsecutorAwareness ∧ noMoreThanFiveYearsFromOffence)

/-- I-12.1, s. 20. -/
def historicalPipingInspectorFunctions (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (appointedForStatutoryCompliance carriesOutInspectionsMakesLawKnownAndReportsViolations : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (appointedForStatutoryCompliance ∧ carriesOutInspectionsMakesLawKnownAndReportsViolations)

/-- I-12.1, s. 20.1. -/
def historicalPipingWorkDeclarationDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (coveredContractorWork usedApprovedForm forceMajeurePreventsPriorDeclaration declaredBeforeBeginning declaredAsSoonAsPossible : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (coveredContractorWork → usedApprovedForm ∧ (forceMajeurePreventsPriorDeclaration → declaredAsSoonAsPossible) ∧ (¬ forceMajeurePreventsPriorDeclaration → declaredBeforeBeginning))

/-- I-12.1, s. 20.2. -/
def historicalPipingPlansDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (coveredByRegulation heldPrescribedPlansAndSpecificationsBeforeWork boardRequestedCopy sentCopy : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ ((coveredByRegulation → heldPrescribedPlansAndSpecificationsBeforeWork) ∧ (coveredByRegulation ∧ boardRequestedCopy → sentCopy))

/-- I-12.1, s. 20.3. -/
def historicalPipingAlterationOrderGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (inspector issuesWrittenOrder directedToContractorOrStatutoryOwner withinRegulatoryPeriod : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (inspector ∧ issuesWrittenOrder ∧ directedToContractorOrStatutoryOwner ∧ withinRegulatoryPeriod)

/-- I-12.1, s. 21. -/
def historicalPipingStopWorkAndNoticeDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (coveredInspectorOrPolice hasReasonToBelieveContravention orderIssued reportedImmediatelyToBoard : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (orderIssued → coveredInspectorOrPolice ∧ hasReasonToBelieveContravention ∧ reportedImmediatelyToBoard)

/-- I-12.1, s. 21.1. -/
def historicalUrgentPipingOrderObservationGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (coveredOrderWithoutPriorNotice urgencyOrIrreparableDamageInOfficialOpinion observationsWithinOrderTime : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (coveredOrderWithoutPriorNotice ∧ urgencyOrIrreparableDamageInOfficialOpinion ∧ observationsWithinOrderTime)

/-- I-12.1, s. 22. -/
def historicalPipingInspectionEntryGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (boardOrAppointedInspector reasonableHour oversightOrOtherStatutoryPurpose : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (boardOrAppointedInspector ∧ reasonableHour ∧ oversightOrOtherStatutoryPurpose)

/-- I-12.1, s. 24. -/
def historicalPipingRegulationStandardsScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (prescribesStandardsForCoveredPipingSystems : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (prescribesStandardsForCoveredPipingSystems)

/-- I-12.1, s. 25. -/
def historicalPipingRegulationDraftNoticeDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (regulationMadeUnderAct priorDraftPublishedInGazette noticeSpecifiesFortyFiveDayObjectionPeriod : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (regulationMadeUnderAct → priorDraftPublishedInGazette ∧ noticeSpecifiesFortyFiveDayObjectionPeriod)

/-- I-12.1, s. 26. -/
def historicalPipingRegulationEffectiveDate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (gazetteAdoptionNoticeDate : Nat) (laterDateFixed : Option Nat) (effectiveDate : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (effectiveDate = max gazetteAdoptionNoticeDate (laterDateFixed.getD gazetteAdoptionNoticeDate))

end QuebecLaw.HistoricalPipingInstallations.Provisions001To034
