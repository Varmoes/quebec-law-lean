namespace QuebecLaw.HistoricalForestResourcesUse.Provisions001To009

/-- Chapter U-2 was replaced by the Forest Act on April 1, 1987. -/
def historicalApplicability (verifiedApplicableEdition : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableEdition ∧ dateYYYYMMDD < 19870401

/-- Section 1. Default definition predicates remain subject to contrary context. -/
def defaultForestConcessionDefinition (historical qualifyingLegalInstrument
    grantsQuebecPublicDomainCuttingRight : Prop) : Prop :=
  historical ∧ qualifyingLegalInstrument ∧ grantsQuebecPublicDomainCuttingRight

def defaultConsumerDefinition (historical quebecDomicileOrPlaceOfBusiness
    publishesPrintsOrCausesNewspaperPublicationOrPrintingInQuebec : Prop) : Prop :=
  historical ∧ quebecDomicileOrPlaceOfBusiness ∧
    publishesPrintsOrCausesNewspaperPublicationOrPrintingInQuebec

def defaultForestProductDefinition (historical rawWood orWoodProcessedToPulp : Prop) : Prop :=
  historical ∧ (rawWood ∨ orWoodProcessedToPulp)

/-- Section 2. Complete processing means preparation for final use in definitive delivery form. -/
def quebecCompleteProcessingRequired (historical woodFromQuebecPublicDomain
    validSection3ShipmentPermit : Prop) : Prop :=
  historical ∧ woodFromQuebecPublicDomain ∧ ¬ validSection3ShipmentPermit

def completelyProcessedInQuebec (historical necessaryTreatmentsAndManufacturingInQuebec
    definitiveFormForFinalUseAndDelivery : Prop) : Prop :=
  historical ∧ necessaryTreatmentsAndManufacturingInQuebec ∧ definitiveFormForFinalUseAndDelivery

/-- Section 3. Special permit exception including specified quantities and conditions. -/
def exportPermitRouteAvailable (historical quebecPublicDomainWoodIncompletelyProcessed
    governmentConsidersOtherDispositionContraryToGeneralInterest : Prop) : Prop :=
  historical ∧ quebecPublicDomainWoodIncompletelyProcessed ∧
    governmentConsidersOtherDispositionContraryToGeneralInterest

/-- The caller measures elapsed days from the order if sitting, otherwise the next session. -/
def exportOrderTablingComplies (historical tabledBeforeAssembly : Prop)
    (daysAfterApplicableEvent : Nat) : Prop :=
  historical ∧ tabledBeforeAssembly ∧ daysAfterApplicableEvent ≤ 15

/-- Section 4. Permissible subjects of government action. -/
inductive RegulatorySubject where
  | cuttingQuantityLimits | swornReporting | specialPermitAdministration | otherConsistentProvisions

def subjectMayBeRegulated (historical applicableConditions : Prop) (_ : RegulatorySubject) :
    Prop :=
  historical ∧ applicableConditions

/-- Section 5. Applicability of the offence text and qualifying violation are separate facts. -/
def offenceApplies (historical verifiedCoveredViolation attemptedCoveredViolation
    assistedCoveredViolation : Prop) : Prop :=
  historical ∧ (verifiedCoveredViolation ∨ attemptedCoveredViolation ∨ assistedCoveredViolation)

def fineRangeDollars (subsequentOffence corporation : Bool) : Nat × Nat :=
  let multiplier := if corporation then 3 else 1
  if subsequentOffence then (10000 * multiplier, 50000 * multiplier)
  else (2000 * multiplier, 5000 * multiplier)

def woodConfiscationAuthorized (historical provedCoveredContravention : Prop) : Prop :=
  historical ∧ provedCoveredContravention

/-- Section 6. Authorized historical proceedings use the specified judicial routes. -/
def offenceProceedingsComply (historical attorneyGeneralAuthorized
    judgeOfSessionsOrProvincialCourt usesOnlyPartOneOfSummaryConvictionsAct : Prop) : Prop :=
  historical ∧ attorneyGeneralAuthorized ∧ judgeOfSessionsOrProvincialCourt ∧
    usesOnlyPartOneOfSummaryConvictionsAct

/-- Section 7. Statutory rules and government orders or regulations are deemed incorporated. -/
def conditionDeemedPartOfConcession (historical coveredForestConcession
    actProvisionOrGovernmentInstrumentUnderAct : Prop) : Prop :=
  historical ∧ coveredForestConcession ∧ actProvisionOrGovernmentInstrumentUnderAct

/-- Section 8. Priority is confined to matters dealt with by Division II. -/
def divisionIIPrevails (historical matterDealtWithByDivisionII otherActOrRegulation : Prop) :
    Prop :=
  historical ∧ matterDealtWithByDivisionII ∧ otherActOrRegulation

/-- Section 9. Distinguish archived section coverage from independently verified effect. -/
def notwithstandingClauseApplies (historical constitutionalEffectVerified : Prop)
    (constitutionalSection : Nat) : Prop :=
  historical ∧ constitutionalEffectVerified ∧
    (constitutionalSection = 2 ∨ (7 ≤ constitutionalSection ∧ constitutionalSection ≤ 15))

end QuebecLaw.HistoricalForestResourcesUse.Provisions001To009
