import QuebecLaw.ConsumerProtection.FinalProvisions

namespace QuebecLaw.ConsumerProtection.FinalProvisions

example : predecessorPermitDisposition true false = .continuesUnderPredecessor := rfl
example : predecessorPermitDisposition true true = .renewalUnderCurrentAct := rfl
example : predecessorPermitDisposition false true = .outsideTransition := rfl
example : predecessorRegulationContinues true true false false = true := by decide
example : predecessorRegulationContinues true true false true = false := by decide
example : continuationUnderP40 true .committedOffence = some .offenceProsecuted := rfl
example : continuationUnderP40 true .runningPrescription = some .prescriptionCompleted := rfl
example : continuationUnderP40 false .institutedProceeding = none := rfl
example : fundingSource .alreadyAllocatedUnderP40 = .transferredAllocation := rfl
example : fundingSource .supplementary1978_1979 = .consolidatedRevenueFund := rfl
example : fundingSource .laterFiscalYear = .annualParliamentaryGrant := rfl
example : commencementDate true (some 12) none = none := rfl
example : inForceUnderProclamation 12 (commencementDate true (some 12) (some 13)) = false :=
  by decide
example : inForceUnderProclamation 13 (commencementDate true (some 12) (some 13)) = true :=
  by decide

end QuebecLaw.ConsumerProtection.FinalProvisions
