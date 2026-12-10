/-! Partial models for R-18.1 archive positions 1–33. -/

namespace QuebecLaw.RegulationsAct.Provisions001To033

/-- Section 1. Defines regulatory instruments and distinguishes proposals that must be submitted for approval. -/
def isRegulation (applies : Prop) (normative generalAndImpersonal madeUnderStatute forceOfLawWhenInEffect : Prop) : Prop :=
  applies ∧ (normative ∧ generalAndImpersonal ∧ madeUnderStatute ∧ forceOfLawWhenInEffect)

/-- Section 1. Defines regulatory instruments and distinguishes proposals that must be submitted for approval. -/
def isProposedRegulation (applies : Prop) (approvalRequired proposesToMake mustSubmitForApproval : Prop) : Prop :=
  applies ∧ ((approvalRequired ∧ mustSubmitForApproval) ∨ (¬ approvalRequired ∧ proposesToMake))

/-- Section 2. Agency coverage via either appointment route or at least one-half state ownership. -/
def agencyWithinApplication (applies : Prop) (membersMostlyGovernmentOrMinisterAppointed staffStatutorilyPublicServiceAppointed : Prop) (stateOwnedCapital totalCapital : Nat) : Prop :=
  applies ∧ (membersMostlyGovernmentOrMinisterAppointed ∨ staffStatutorilyPublicServiceAppointed ∨ (0 < totalCapital ∧ totalCapital ≤ 2 * stateOwnedCapital))

/-- Section 3. Exclusion categories, with exact institution, instrument and government order coverage as findings. -/
def instrumentExcluded (applies : Prop) (internalManagement borrowing humanResources municipalOrRegional educationOrTraining institutionHealthOrSocial courtRegulation governmentOrder : Prop) : Prop :=
  applies ∧ (internalManagement ∨ borrowing ∨ humanResources ∨ municipalOrRegional ∨ educationOrTraining ∨ institutionHealthOrSocial ∨ courtRegulation ∨ governmentOrder)

/-- Section 4. Correct transmitting authority and recipient for examination. -/
def examinationReferralCompliant (applies : Prop) (approvalRequired sentByApprovingAuthority sentByMakingAuthority sentToJusticeMinisterOrDesignee : Prop) : Prop :=
  applies ∧ (sentToJusticeMinisterOrDesignee ∧ ((approvalRequired ∧ sentByApprovingAuthority) ∨ (¬ approvalRequired ∧ sentByMakingAuthority)))

/-- Section 5. All five examination criteria. -/
def examinationCriteriaMet (applies : Prop) (authorizedByEnablingAct harmonized appropriateToObject coherent draftingStandardsMet : Prop) : Prop :=
  applies ∧ (authorizedByEnablingAct ∧ harmonized ∧ appropriateToObject ∧ coherent ∧ draftingStandardsMet)

/-- Section 6. Substantiated opinion following examination. -/
def examOpinionCompliant (applies : Prop) (examCompleted substantiatedOpinion deliveredToTransmittingAuthority : Prop) : Prop :=
  applies ∧ (examCompleted ∧ substantiatedOpinion ∧ deliveredToTransmittingAuthority)

/-- Section 7. Referral back after amendment departing from opinion. -/
def reexaminationRequired (applies : Prop) (opinionGiven laterAmendment departsFromOpinion : Prop) : Prop :=
  applies ∧ (opinionGiven ∧ laterAmendment ∧ departsFromOpinion)

/-- Section 8. Publication obligation, with exceptions or overrides supplied. -/
def draftGazettePublicationRequired (applies : Prop) (proposedRegulation noApplicableException : Prop) : Prop :=
  applies ∧ (proposedRegulation ∧ noApplicableException)

/-- Section 9. Referenced text excluded from section 8 publication duty. -/
def draftReferenceOutsidePublicationRequirement (applies : Prop) (textReferredToByDraft : Prop) : Prop :=
  applies ∧ (textReferredToByDraft)

/-- Section 10. Companion notice states the waiting period and identifies recipient of interested persons' comments. -/
def draftNoticeMeetsSelectedRequirements (applies : Prop) (draftGazettePublished noticeAccompanies barredPeriodStated commentRecipientDesignated : Prop) : Prop :=
  applies ∧ (draftGazettePublished ∧ noticeAccompanies ∧ barredPeriodStated ∧ commentRecipientDesignated)

/-- Section 11. At least 45 days after publication or any longer notice or statutory period. -/
def ordinaryDraftWaitElapsed (applies : Prop) (daysFromPublication noticePeriod statutoryPeriod : Nat) : Prop :=
  applies ∧ (max 45 (max noticePeriod statutoryPeriod) ≤ daysFromPublication)

/-- Section 12. Gate for shortening or dispensing with draft publication. -/
def mayUseExceptionalDraftProcedure (applies : Prop) (makerOrApproverConcludesWarranted statutoryReason urgency fiscalNorms : Prop) : Prop :=
  applies ∧ (makerOrApproverConcludesWarranted ∧ (statutoryReason ∨ urgency ∨ fiscalNorms))

/-- Section 13. Assigns the correct publication vehicle for each departure from ordinary procedure. -/
def draftExceptionReasonProperlyPublished (applies : Prop) (shortenedPublication absenceOfPublication reasonWithDraft reasonWithRegulation : Prop) : Prop :=
  applies ∧ ((shortenedPublication → reasonWithDraft) ∧ (absenceOfPublication → reasonWithRegulation))

/-- Section 14. Post-publication amendment without republication under this section. -/
def draftAmendmentDoesNotRequireRepublication (applies : Prop) (draftPublished afterwardsAmended : Prop) : Prop :=
  applies ∧ (draftPublished ∧ afterwardsAmended)

/-- Section 15. Ordinary final regulation publication duty. -/
def finalGazettePublicationRequired (applies : Prop) (regulation : Prop) : Prop :=
  applies ∧ (regulation)

/-- Section 16. Conviction bar for unpublished incorporated text unless alternative publication and prior accessibility proved. -/
def incorporatedTextConvictionBar (applies : Prop) (referredToInRegulation unpublishedInGazette otherwisePublished couldKnowBeforeOffence : Prop) : Prop :=
  applies ∧ (referredToInRegulation ∧ unpublishedInGazette ∧ ¬ (otherwisePublished ∧ couldKnowBeforeOffence))

/-- Section 17. Default 15 days after Gazette publication, or later date specified by regulation or enabling Act. -/
def ordinaryEffectiveOffset (regulationDays statutoryDays : Nat) : Nat :=
  max 15 (max regulationDays statutoryDays)

/-- Section 18. Early commencement on or after publication and before ordinary offset, with qualifying finding and published reason. -/
def earlierCommencementAvailable (applies : Prop) (authorityConcludesWarranted statutoryReason urgency fiscalNorms publishedReason : Prop) (daysFromPublication ordinaryOffset : Nat) : Prop :=
  applies ∧ (authorityConcludesWarranted ∧ (statutoryReason ∨ urgency ∨ fiscalNorms) ∧ publishedReason ∧ daysFromPublication < ordinaryOffset)

/-- Section 19. Conviction bar for protected window through the statutory fifteenth-day boundary, subject to proof of prior accessibility. -/
def earlyCommencementConvictionBar (applies : Prop) (underSection18 offenceInProtectedWindow couldKnowBeforeOffence : Prop) : Prop :=
  applies ∧ (underSection18 ∧ offenceInProtectedWindow ∧ ¬ couldKnowBeforeOffence)

/-- Section 20. Gazette publication removes need for special pleading. -/
def publishedRegulationNeedsNoSpecialPleading (applies : Prop) (gazettePublished : Prop) : Prop :=
  applies ∧ (gazettePublished)

/-- Section 21. Assembly may disallow a whole regulation or any prescription in accordance with standing orders. -/
def assemblyMayDisallow (applies : Prop) (assemblyVote standingOrdersMet regulationOrPrescription : Prop) : Prop :=
  applies ∧ (assemblyVote ∧ standingOrdersMet ∧ regulationOrPrescription)

/-- Section 22. Immediate Gazette publication and date in notice. -/
def disallowanceNoticeCompliant (applies : Prop) (disallowance secretaryGeneralCausedImmediateGazettePublication statedDate : Prop) : Prop :=
  applies ∧ (disallowance ∧ secretaryGeneralCausedImmediateGazettePublication ∧ statedDate)

/-- Section 23. Effective on passage or later stipulated date, using ordered date inputs. -/
def disallowanceEffectiveDate (motionDate dateIndicated : Nat) : Nat :=
  max motionDate dateIndicated

/-- Section 24. Disallowance has the equivalent effect of repeal. -/
def repealEquivalentEffect (applies : Prop) (disallowanceOfRegulationOrPrescription : Prop) : Prop :=
  applies ∧ (disallowanceOfRegulationOrPrescription)

/-- Section 25. Enumerates exceptions to the no-invalidation rule. -/
def failureCanAffectValidity (applies : Prop) (obligationFailed : Prop) (sectionNumber : Nat) (secondParagraph : Prop) : Prop :=
  applies ∧ (obligationFailed ∧ (sectionNumber = 8 ∨ sectionNumber = 10 ∨ sectionNumber = 13 ∨ sectionNumber = 15 ∨ (sectionNumber = 18 ∧ secondParagraph)))

/-- Section 26. Priority of sections 1–25 over inconsistent statutes assented to before September 1, 1986, with narrow exception. -/
def priorStatuteMayOverrideSection8 (applies : Prop) (assentedBeforeCutoff expressDraftPublicationDispensation : Prop) : Prop :=
  applies ∧ (assentedBeforeCutoff ∧ expressDraftPublicationDispensation)

/-- Section 26. Priority of sections 1–25 over inconsistent statutes assented to before September 1, 1986, with narrow exception. -/
def actRulePrevailsOverPriorStatute (applies : Prop) (inSections1Through25 priorInconsistentStatute section8DispensationApplies : Prop) : Prop :=
  applies ∧ (inSections1Through25 ∧ priorInconsistentStatute ∧ ¬ section8DispensationApplies)

/-- Section 27. Express enabling-law exception for effect before Gazette publication. -/
def priorEffectNotBarred (applies : Prop) (enablingActExpresslyProvidesPriorEffect : Prop) : Prop :=
  applies ∧ (enablingActExpresslyProvidesPriorEffect)

/-- Section 31. Excludes sections 1–19, 25, 28, and 29 for either historical transition branch. -/
def transitionExcludesListedSections (applies : Prop) (regulationMadeBefore19860901 draftSentForGazetteBy19860901 : Prop) : Prop :=
  applies ∧ (regulationMadeBefore19860901 ∨ draftSentForGazetteBy19860901)

/-- Section 32. Minister of Justice administers except Division V. -/
def justiceMinisterAdministers (applies : Prop) (withinDivisionV : Prop) : Prop :=
  applies ∧ (¬ withinDivisionV)

end QuebecLaw.RegulationsAct.Provisions001To033
