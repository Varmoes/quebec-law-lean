import QuebecLaw.AdministrativeJustice.TribunalOperationsAndParticipation

namespace QuebecLaw.AdministrativeJustice

example : courtClerkMustProvidePremisesToTribunal true true = false := rfl
example : tribunalPropertyAssessmentLocalSittingAvailable true 100 100 = true := by decide
example : tribunalPropertyAssessmentGroupingDistanceComplies 101 = false := by decide
example : tribunalPersonnelActImmuneFromJudicialProceedings true false = false := rfl
example : tribunalProvidesFinancialMarketsTribunalServices true true false = false := rfl
example : tribunalSecretaryHasCustodyOfRecords = true := rfl
example : tribunalDocumentAuthentic true true true false true = false := rfl
example : protectedSocialAffairsRecordAccessible true false = false := rfl
example : protectedSocialAffairsRecordCopyMustBeDestroyed true true = true := rfl
example : tribunalMustOmitDecisionNames true true = false := rfl
example : tribunalMayDestroyUnclaimedFiledMaterial true true true = false := rfl
example : tribunalTariffRegulationSubjects.length = 4 := rfl
example : tribunalFinancialYearEnd = (3, 31) := rfl
example : tribunalBudgetRequiresJointPreparationWithFinanceAndTreasury = false := rfl
example : tribunalAccountsAuditRequired false true = true := rfl
example : tribunalOperationsReportDeadline = (6, 30) := rfl
example : tribunalOperationsReportTablingStartsAtNextSession false = true := rfl
example : tribunalFundSourceCategories.length = 4 := rfl
example : tribunalFundExcludedFinancialAdministrationReferences.contains (54, some 2) = true :=
  by decide
example : tribunalAdjudicationChapterSupplementsTitleIChapterII = true := rfl
example : tribunalPartyHearingGate false true = true := rfl
example : tribunalMayProceedOnRecordByConsent true true = false := rfl
example : tribunalMayProceedDespiteFailureToBeHeard true true false = true := rfl
example : tribunalProceedingParty false true = true := rfl
example : socialAffairsChosenRepresentativeAllowed true true = false := rfl
example : socialAffairsIncomeAssistanceChosenRepresentativeAllowed true true = true := rfl
example : socialAffairsImmigrationRepresentativeAllowed true true false = false := rfl

end QuebecLaw.AdministrativeJustice
