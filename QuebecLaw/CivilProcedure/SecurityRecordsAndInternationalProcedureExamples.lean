import QuebecLaw.CivilProcedure.SecurityRecordsAndInternationalProcedure

namespace QuebecLaw.CivilProcedure

example : securityApplicationHasRequiredRegisterStatement true false true = false := rfl
example : ForcedSurrenderJudgment.meetsArticle481 ⟨true, true, true, false⟩ = false := rfl
example : courtMayAnnulEarlySurrenderOrder true true true true 5 = true := by decide
example : courtMayAnnulEarlySurrenderOrder true true true true 6 = false := by decide
example : restitutionAfterSurrenderOrderAnnulled true = .repayAlienationPrice := rfl
example : courtMayAuthorizeHypothecaryExerciseWhenOwnerUncertain true true false true = false :=
  rfl
example : notarialRecordsHolderMustProvideAccess .recordsAssignee
    (.nonPublishedProtectionMandate true true false) true true = false := rfl
example : notarialRecordsHolderMustProvideAccess .notary
    (.nonPublishedTestamentaryAct true true true) true true = true := rfl
example : personMaySeekOrderForNotarialAccess true true = true := rfl
example : applicantMaySeekDepositOfReplacementOriginal true false true = true := rfl
example : interestedPersonMaySeekReconstitutionAppointee true false true = false := rfl
example : reconstitutedDocumentServesAsOriginal true = true := rfl
example : InternationalProcedureCapacityGround.permitsQuebecProceedings
    (.applicableCapacityLaw true true false) = false := rfl
example : internationalProcedureSpecialDeadlinesApply true true false = false := rfl
example : unshortenedInternationalAnswerWithinDeadline 30 = true := by decide
example : internationalProcedureDeadlinesMayBeShortened false true false = false := rfl
example : internationalJurisdictionRulingConsidersRequiredRules true false = false := rfl
example : defendantMaySeekInternationalCostSuretyship true false true .noneApplies = true := rfl
example : defendantMaySeekInternationalCostSuretyship true true false .familyMatter = false := rfl
example : internationalNotificationMethodPermitted true .bookOneProcedure = false := rfl
example : internationalNotificationMethodPermitted false .lawOfPlaceOfNotification = true := rfl
example : internationalNotificationCertificateSentCorrectly true false = false := rfl

end QuebecLaw.CivilProcedure
