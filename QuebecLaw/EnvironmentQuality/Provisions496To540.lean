namespace QuebecLaw.EnvironmentQuality.Provisions496To540

/-- §95.17. The Administration transmits the final report and adjusts its program. -/
def administrationFinalReportDuties (reportSent programAdjustedToFindings : Prop) : Prop :=
  reportSent ∧ programAdjustedToFindings

/-- §95.18. Publication in the register and online within 15 days after receipt. -/
def finalReportPublicationComplies
    (publishedInRegister publishedOnline : Prop) (daysAfterReceipt : Nat) : Prop :=
  publishedInRegister ∧ publishedOnline ∧ daysAfterReceipt ≤ 15

/-- §95.19. Interval for the Minister's proposed review of the chapter regulations. -/
def regulationReviewIntervalComplies (yearsBetweenProposals : Nat) : Prop :=
  yearsBetweenProposals ≤ 5

/-- §113. The Minister may execute an Act order after refusal or neglect. -/
def substitutePerformanceAvailable (orderedUnderAct refused neglected : Prop) : Prop :=
  orderedUnderAct ∧ (refused ∨ neglected)

/-- §114, first paragraph. Person or site relationship for a remedial order. -/
def remedialOrderTarget
    (contravention contravener owner lessee inCharge : Prop) : Prop :=
  contravention ∧ (contravener ∨ owner ∨ lessee ∨ inCharge)

/-- §114, fifth paragraph. A restriction in either instrument triggers registration. -/
def landUseRestrictionNoticeRequired (restrictionInOrder restrictionInRestorationPlan : Prop) :
    Prop :=
  restrictionInOrder ∨ restrictionInRestorationPlan

/-- §114.1. Selected predicates governing availability of an urgent order. -/
def urgentWaterOrSoilOrderAvailable
    (ministerConsidersUrgent ownerOrFormerCustodianOrController waterOrSoilRelease
      accidental unlawful : Prop) : Prop :=
  ministerConsidersUrgent ∧ ownerOrFormerCustodianOrController ∧ waterOrSoilRelease ∧
    (accidental ∨ unlawful)

/-- §114.2, version dated 2022-05-12. Payment clause for applicable charges that
would have been payable had the necessary instrument been obtained. -/
def omittedInstrumentPaymentClauseAvailable
    (orderIssued carriedOnActivity missingRequiredInstrument wouldHaveBeenPayable : Prop) : Prop :=
  orderIssued ∧ carriedOnActivity ∧ missingRequiredInstrument ∧ wouldHaveBeenPayable

/-- §114.3. A challenge suspends the order cost claim pending confirmation in
whole or in part. -/
def orderCostClaimSuspended (contestedBeforeTribunal confirmedInWholeOrPart : Prop) : Prop :=
  contestedBeforeTribunal ∧ ¬ confirmedInWholeOrPart

/-- §115. Post-conviction measure at the offender's expense under §114 conditions. -/
def postConvictionMeasureAvailable (convictedUnderActOrRegulations section114Conditions : Prop) :
    Prop :=
  convictedUnderActOrRegulations ∧ section114Conditions

/-- §115.0.1. Direct or indirect costs of a classified qualifying intervention;
prosecution is independent of the statutory test. -/
def interventionCostsClaimAvailable
    (qualifyingIntervention currentCustodyOrControl custodyOrControlAtRelease
      responsibleForOccurrence : Prop) : Prop :=
  qualifyingIntervention ∧
    (currentCustodyOrControl ∨ custodyOrControlAtRelease ∨ responsibleForOccurrence)

end QuebecLaw.EnvironmentQuality.Provisions496To540
