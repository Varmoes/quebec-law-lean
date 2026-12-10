import QuebecLaw.PenalProcedure.TrialEvidenceAndFitness

namespace QuebecLaw.PenalProcedure.TrialEvidenceAndFitness

example : transcriptionCosts .defendant = .defendant := rfl
example : transcriptAttested true false = false := by decide
example : transferRequired true false = true := by decide
example : guaranteesOffenceJurisdiction true .unmetRequirements = true := by decide
example : guaranteesDefendantJurisdiction true .defendantAbsent = true := by decide
example : raiseDismissalGround true = true := rfl
example : decisionDueBeforeProofCloses true false = false := by decide
example : conformingAmendmentRequired true true true false true = false := by decide
example : maySeekAcquittal true true = true := by decide
example : admitAdditionalProof true false true true = true := by decide
example : requiredAddressOrder false = some (.prosecutor, .defendant) := rfl
example : adjournForFitnessDecision .physicianReport true false true = false := by decide
example : adjournForFitnessDecision .testimony true false false = true := by decide
example : examinationMayBeOrdered true = true := rfl
example : suspensionMayBeOrdered true false true = false := by decide
example : reconsiderationMayProceed true true false = false := by decide
example : fitnessDisposition false = .continueSuspension := rfl
example : continuationBarred false = false := rfl
example : furtherProsecutionBarred true false false true = true := by decide

end QuebecLaw.PenalProcedure.TrialEvidenceAndFitness
