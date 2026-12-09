import QuebecLaw.Interpretation.RepealAndPublication

namespace QuebecLaw.Interpretation

example : section11ParliamentaryPowerReserved .repealStatute true = true := rfl
example : section11ParliamentaryPowerReserved .modifyConferredPowerPrivilegeOrAdvantage false =
    false := rfl
example : section12SavingApplies .exerciseAcquiredRight true = true := rfl
example : section12SavingApplies .continueInstitutedProceeding true = true := rfl
example : section13TransitionApplies .continueLegalPersonUnderNewProvisions true false =
    true := rfl
example : section13TransitionApplies .completeBegunPrescriptionUnderNewProvisions true false =
    false := rfl
example : section13InstrumentTransition true true = .continuesAndDeemedMadeUnderNewProvisions :=
  rfl
example : section13InstrumentTransition true false = .outsideSaving := rfl
example : section18PublicationComplies true true false = false := rfl
example : section18PublicationComplies true true true = true := rfl
example : section19GazettePublicationExclusivelyFulfilsDuty false true = false := rfl
example : section19GazettePublicationExclusivelyFulfilsDuty true true = true := rfl

end QuebecLaw.Interpretation
