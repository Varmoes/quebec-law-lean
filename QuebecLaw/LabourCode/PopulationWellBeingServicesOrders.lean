import QuebecLaw.LabourCode.EssentialServicesTribunalPowers

namespace QuebecLaw.LabourCode

/-- Section 111.22.9. An agreement reached before decision supersedes the determination
    route and is submitted for assessment under section 111.22.8. -/
def tribunalMustDeterminePopulationWellBeingServices
    (noAgreementWithinSection111_22_7Period agreementReachedBeforeTribunalDecision : Bool) : Bool :=
  noAgreementWithinSection111_22_7Period && !agreementReachedBeforeTribunalDecision

def populationWellBeingAgreementPrevailsAndMustBeSubmitted
    (agreementReachedBeforeTribunalDecision : Bool) : Bool :=
  agreementReachedBeforeTribunalDecision

def partiesMeetPopulationWellBeingDeterminationDuties
    (relevantInformationForwardedWithoutDelay summonedSittingsAttended : Bool) : Bool :=
  relevantInformationForwardedWithoutDelay && summonedSittingsAttended

/-- Section 111.22.10. Amendment or revocation may be on the Tribunal's initiative
    or at either party's request. -/
def tribunalMayAmendOrRevokePopulationWellBeingDecision
    (decisionUnderThisChapter tribunalInitiatedOrPartyRequested
      partiesGivenOpportunityToSubmitViews : Bool) : Bool :=
  decisionUnderThisChapter && tribunalInitiatedOrPartyRequested &&
    partiesGivenOpportunityToSubmitViews

/-- Section 111.22.11. The maintenance order alone does not stop ongoing action.
    The exceptional suspension operates only after notification and before determination. -/
def tribunalMayTemporarilySuspendPopulationWellBeingStrikeOrLockout
    (maintenanceDecisionNotifiedToParties exceptionalCircumstancesFound
      renderedDecisionUnderSection111_22_8Or9 : Bool) : Bool :=
  maintenanceDecisionNotifiedToParties && exceptionalCircumstancesFound &&
    !renderedDecisionUnderSection111_22_8Or9

def ongoingPopulationWellBeingStrikeOrLockoutContinues
    (strikeOrLockoutAlreadyInProgress effectiveExceptionalSuspension : Bool) : Bool :=
  strikeOrLockoutAlreadyInProgress && !effectiveExceptionalSuspension

/-- Section 111.22.12. -/
def derogationFromPopulationWellBeingInstrumentProhibited
    (agreementOrTribunalDecisionUnderChapter conductDerogates : Bool) : Bool :=
  agreementOrTribunalDecisionUnderChapter && conductDerogates

/-- Section 111.22.13. An agreement between the parties can permit a change. -/
def changeToPopulationWellBeingWorkersConditionsProhibited
    (employerChangedConditions employeeProvidingCoveredServices partiesAgreed : Bool) : Bool :=
  employerChangedConditions && employeeProvidingCoveredServices && !partiesAgreed

/-- Section 111.22.14. A qualifying inquiry may be initiated on the Tribunal's
    own initiative or at the request of an interested person. -/
def tribunalMayInquireIntoPopulationWellBeingConflict
    (activity : LabourConflictActivity)
    (contraryToLaw agreedOrDeterminedServicesInsufficientOrNotRendered : Bool) : Bool :=
  activity != .otherConcertedAction &&
    (contraryToLaw || agreedOrDeterminedServicesInsufficientOrNotRendered)

def tribunalMaySeekPopulationWellBeingAgreementOrDesignateReporter
    (conflictWithinSection111_22_14 : Bool) : Bool :=
  conflictWithinSection111_22_14

inductive EssentialServicesProvisionAdaptedToPopulationWellBeing where
  | section111_17
  | section111_18
  | section111_19
  | section111_20
  | section111_21
  | section111_21_1
  | section111_22
  | section111_22_1

/-- Section 111.22.15. The nature of any necessary modification is a separate question. -/
def essentialServicesRuleAppliesWithNecessaryModifications
    (_rule : EssentialServicesProvisionAdaptedToPopulationWellBeing)
    (matterUnderPopulationWellBeingChapter : Bool) : Bool :=
  matterUnderPopulationWellBeingChapter

/-- Section 111.22.16. Chapter V.1 keeps its independent scope. -/
def interpretationOfPopulationWellBeingChapterProhibited
    (wouldLimitApplicationOfChapterV_1 : Bool) : Bool :=
  wouldLimitApplicationOfChapterV_1

end QuebecLaw.LabourCode
