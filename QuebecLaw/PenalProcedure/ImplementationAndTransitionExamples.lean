import QuebecLaw.PenalProcedure.ImplementationAndTransition

namespace QuebecLaw.PenalProcedure.ImplementationAndTransition

example : (temporarySubstitutionTargets true).length = 17 := by decide
example : temporarySubstitutionTargets false = [] := rfl
example : predecessorInstrumentContinues true true true false = false := by decide
example : inconsistentMunicipalProvisionVoid true true = true := by decide
example : summonsRuleContinues true false false true = false := by decide
example : deemedUnderCode true false = false := by decide
example : startedActContinuation true false false false true = .consistentEnablingProvision := by decide
example : startedActContinuation false true true true true = .furtherAuthorityRequired := by decide
example : historicPleadingValid false true true = false := by decide
example : witnessWarrantRenewalAvailable true false = false := by decide
example : searchGovernedByCode (searchWarrantPreserved true) true = false := by decide
example : imprisonmentWarrantRenewalAvailable true true false = false := by decide
example : firstInstanceContinuesUnderCode true true = false := by decide
example : priorJudgmentReviewRulesApply true = true := rfl
example : appealContinuesUnderCode true false = true := by decide
example : executionContinuesUnderCode true = true := rfl
example : directorMayOfferCompensatoryWork true false = false := by decide
example : prisonSentenceContinues true = true := rfl
example : formerProsecutorMayContinue true true true = false := by decide
example : authorizationApplicationRequired true = true := rfl
example : prescriptionForEarlierOffence false true = .earlier := rfl
example : historicalSeizureCustody true false true false = .transferToClerk := rfl
example : earlierWrittenProceedingValid true true = true := by decide
example : statementRequiredBeforeBeginning false = true := by decide
example : summonsEquivalentOnFirstAppearance true true true false = false := by decide
example : pleaRequiredOnSummons true true = false := by decide
example : judgeMayPermitImmediateStatement true false true = true := by decide
example : supplementCanMakeEquivalent true true false true = false := by decide
example : pleaPeriodDays = 30 := rfl
example : appearanceDisposition .notGuilty = .scheduleTrial := rfl
example : pendingHearingMayContinueWithOriginalDocument true false = false := by decide
example : judgmentNeedsNewStatementUnderTransition = false := rfl
example : mayOrderDispositionAtJudgment true true = true := by decide
example : noCostAdjournmentRequired true true true false true = false := by decide
example : article230TransitionAllowsApplication true = false := by decide
example : costReductionTransitionAllowsEarlierJudgment = true := rfl
example : article326WarrantValidityYears true = some 2 := rfl
example : qualifyingImprisonmentCancelled true false = false := by decide

end QuebecLaw.PenalProcedure.ImplementationAndTransition
