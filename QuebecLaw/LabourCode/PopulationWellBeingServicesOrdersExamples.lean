import QuebecLaw.LabourCode.PopulationWellBeingServicesOrders

namespace QuebecLaw.LabourCode

example : tribunalMustDeterminePopulationWellBeingServices true false = true := rfl
example : tribunalMustDeterminePopulationWellBeingServices true true = false := rfl
example : populationWellBeingAgreementPrevailsAndMustBeSubmitted true = true := rfl
example : partiesMeetPopulationWellBeingDeterminationDuties true false = false := rfl
example : tribunalMayAmendOrRevokePopulationWellBeingDecision true true false = false := rfl
example : tribunalMayTemporarilySuspendPopulationWellBeingStrikeOrLockout true true false =
    true := rfl
example : tribunalMayTemporarilySuspendPopulationWellBeingStrikeOrLockout true true true =
    false := rfl
example : ongoingPopulationWellBeingStrikeOrLockoutContinues true false = true := rfl
example : derogationFromPopulationWellBeingInstrumentProhibited true true = true := rfl
example : changeToPopulationWellBeingWorkersConditionsProhibited true true true = false := rfl
example : tribunalMayInquireIntoPopulationWellBeingConflict .strike false true = true := rfl
example : tribunalMayInquireIntoPopulationWellBeingConflict .otherConcertedAction true true =
    false := rfl
example : essentialServicesRuleAppliesWithNecessaryModifications .section111_22_1 true = true :=
  rfl
example : interpretationOfPopulationWellBeingChapterProhibited true = true := rfl

end QuebecLaw.LabourCode
