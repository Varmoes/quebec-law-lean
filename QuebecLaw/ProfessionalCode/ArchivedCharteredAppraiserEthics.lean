namespace QuebecLaw.ProfessionalCode.ArchivedCharteredAppraiserEthics

/-- Supply independently verified applicability to the event and edition at issue. -/
def archivedWordingApplies (verified : Prop) : Prop :=
  verified


/-- Section 1. Duties toward public, clients and profession. -/
def ethicsScope (verified : Prop)
    (appraiser professionalActivity : Prop) : Prop :=
  archivedWordingApplies verified ∧ (appraiser ∧ professionalActivity)

/-- Section 1.1. Reasonable compliance measures for collaborators and practice organizations. -/
def collaboratorCompliance (verified : Prop)
    (reasonableMeasures : Prop) : Prop :=
  archivedWordingApplies verified ∧ (reasonableMeasures)

/-- Section 1.2. Organization practice leaves professional obligations intact. -/
def dutiesRemain (verified : Prop)
    (organizationPractice dutiesUnreduced : Prop) : Prop :=
  archivedWordingApplies verified ∧ (organizationPractice → dutiesUnreduced)

/-- Section 1.3. Organizational obligations as director or officer must be compatible with client duties. -/
def organizationalObligationsCompatible (verified : Prop)
    (directorOrOfficer compatibleWithClientDuties : Prop) : Prop :=
  archivedWordingApplies verified ∧ (directorOrOfficer → compatibleWithClientDuties)

/-- Section 2. Competence, integrity and high-quality service obligations. -/
def professionalQualitySatisfied (verified : Prop)
    (competent integrity highQualityServices : Prop) : Prop :=
  archivedWordingApplies verified ∧ (competent ∧ integrity ∧ highQualityServices)

/-- Section 3. Maintain, increase and continually improve professional skills. -/
def skillMaintenanceSatisfied (verified : Prop)
    (maintainsAndIncreasesSkills seeksConstantImprovement : Prop) : Prop :=
  archivedWordingApplies verified ∧ (maintainsAndIncreasesSkills ∧ seeksConstantImprovement)

/-- Section 4. Practice according to professional standards. -/
def practiceStandardsSatisfied (verified : Prop)
    (meetsPracticeStandards : Prop) : Prop :=
  archivedWordingApplies verified ∧ (meetsPracticeStandards)

/-- Section 5. Consider limitations and secure necessary assistance if insufficiently qualified. -/
def appraisalCompetenceSatisfied (verified : Prop)
    (consideredLimitations insufficientlyQualified assistanceObtained : Prop) : Prop :=
  archivedWordingApplies verified ∧ (consideredLimitations ∧ (insufficientlyQualified → assistanceObtained))

/-- Section 6. Avoid practice in conditions threatening quality or professional dignity. -/
def mayPractiseInConditions (verified : Prop)
    (likelyCompromiseQualityOrDignity : Prop) : Prop :=
  archivedWordingApplies verified ∧ (¬ likelyCompromiseQualityOrDignity)

/-- Section 7. Consider general public effects of research and work. -/
def publicImpactConsidered (verified : Prop)
    (consideredWorkAndResearchEffectsOnPublic : Prop) : Prop :=
  archivedWordingApplies verified ∧ (consideredWorkAndResearchEffectsOnPublic)

/-- Section 8. Promote availability and quality improvements in practice field. -/
def serviceImprovementPromoted (verified : Prop)
    (likelyImprovement promoted : Prop) : Prop :=
  archivedWordingApplies verified ∧ (likelyImprovement → promoted)

/-- Section 9. Enumerated conduct qualities. -/
def conductSatisfied (verified : Prop)
    (courtesy dignity moderation objectivity : Prop) : Prop :=
  archivedWordingApplies verified ∧ (courtesy ∧ dignity ∧ moderation ∧ objectivity)

/-- Section 10. Avoid harmful, discriminatory, fraudulent and illegal methods. -/
def methodsCompliant (verified : Prop)
    (underminesProfessionOrPublicInterest discriminatory fraudulent illegal : Prop) : Prop :=
  archivedWordingApplies verified ∧ (¬ (underminesProfessionOrPublicInterest ∨ discriminatory ∨ fraudulent ∨ illegal))

/-- Section 10.1. Compatibility of covered activities outside professional practice. -/
def otherActivityCompatible (verified : Prop)
    (qualifyingNonPracticeActivity compatible : Prop) : Prop :=
  archivedWordingApplies verified ∧ (qualifyingNonPracticeActivity → compatible)

/-- Section 11. Respect inquiry commissions, bodies, courts and members. -/
def respectForDecisionMakers (verified : Prop)
    (respectsInstitutionsAndMembers : Prop) : Prop :=
  archivedWordingApplies verified ∧ (respectsInstitutionsAndMembers)

/-- Section 12. Bar on public comment in pending case with covered involvement. -/
def pendingPublicCommentForbidden (verified : Prop)
    (pendingCase publicComment appraiserOrSameOrganizationPersonInvolved : Prop) : Prop :=
  archivedWordingApplies verified ∧ (pendingCase ∧ publicComment ∧ appraiserOrSameOrganizationPersonInvolved)

/-- Section 13. Prohibits misleading or attempting to mislead a court. -/
def misleadingCourtForbidden (verified : Prop)
    (misleadsOrAttemptsToMisleadCourt : Prop) : Prop :=
  archivedWordingApplies verified ∧ (misleadsOrAttemptsToMisleadCourt)

/-- Section 14. Client interests take priority over personal and organizational interests. -/
def clientInterestPriority (verified : Prop)
    (clientInterestPrevails : Prop) : Prop :=
  archivedWordingApplies verified ∧ (clientInterestPrevails)

/-- Section 15. Warn client of possible duplicate costs and services. -/
def duplicateEngagementPermitted (verified : Prop)
    (knowsExistingContractForSameServices informedClientOfPossibleMultiplication : Prop) : Prop :=
  archivedWordingApplies verified ∧ (knowsExistingContractForSameServices → informedClientOfPossibleMultiplication)

/-- Section 16. Reasonable cause required to refuse services. -/
def mayRefuseService (verified : Prop)
    (reasonableCause : Prop) : Prop :=
  archivedWordingApplies verified ∧ (reasonableCause)

/-- Section 17. Maintain professional independence. -/
def independenceProtected (verified : Prop)
    (independenceSafeguarded : Prop) : Prop :=
  archivedWordingApplies verified ∧ (independenceSafeguarded)

/-- Section 18. Written capacity and remuneration disclosure, independence explanation and separate agreement where acting only in other capacity. -/
def otherCapacityDisclosureSatisfied (verified : Prop)
    (actsInOtherCapacity writtenDisclosureWithRemuneration explainedIndependence solelyOtherCapacity clientAgreesNoOpinionOfValue : Prop) : Prop :=
  archivedWordingApplies verified ∧ (actsInOtherCapacity → (writtenDisclosureWithRemuneration ∧ explainedIndependence ∧ (solelyOtherCapacity → clientAgreesNoOpinionOfValue)))

/-- Section 19. Avoid potential conflicts. -/
def conflictAvoidanceSatisfied (verified : Prop)
    (possibleConflict avoided : Prop) : Prop :=
  archivedWordingApplies verified ∧ (possibleConflict → avoided)

/-- Section 19.1. Protect professional secrecy from conflicted same-organization personnel. -/
def secrecyBarrierRequired (verified : Prop)
    (awareOfConflict coveredSameOrganizationPerson : Prop) : Prop :=
  archivedWordingApplies verified ∧ (awareOfConflict ∧ coveredSameOrganizationPerson)

/-- Section 20. Special multiple-party route requires professional duty and disclosures. -/
def multiplePartiesRuleSatisfied (verified : Prop)
    (actsForMultiple professionalDutyRequires explainedDuties disclosedWithdrawalCondition : Prop) : Prop :=
  archivedWordingApplies verified ∧ (actsForMultiple → (professionalDutyRequires ∧ explainedDuties ∧ disclosedWithdrawalCondition))

/-- Section 21. Prohibits acceptance or provision of extra practice-related benefits. -/
def extraBenefitsCompliant (verified : Prop)
    (acceptedExtraBenefit paidOfferedOrUndertook : Prop) : Prop :=
  archivedWordingApplies verified ∧ (¬ acceptedExtraBenefit ∧ ¬ paidOfferedOrUndertook)

/-- Section 22. Reasonable availability and diligence. -/
def serviceAvailabilitySatisfied (verified : Prop)
    (reasonableAvailability reasonableDiligence : Prop) : Prop :=
  archivedWordingApplies verified ∧ (reasonableAvailability ∧ reasonableDiligence)

/-- Section 23. Fees must be warranted and proportional. -/
def feesFair (verified : Prop)
    (warrantedInCircumstances proportionalToServices : Prop) : Prop :=
  archivedWordingApplies verified ∧ (warrantedInCircumstances ∧ proportionalToServices)

/-- Section 24. Seven expressly named fee factors. -/
def feeFactorsConsidered (verified : Prop)
    (skills responsibility difficultyAndImportance experience unusualOrUrgentWork suggestedTariff time : Prop) : Prop :=
  archivedWordingApplies verified ∧ (skills ∧ responsibility ∧ difficultyAndImportance ∧ experience ∧ unusualOrUrgentWork ∧ suggestedTariff ∧ time)

/-- Section 24.1. Models the enumerated consultation exception away from adjudicative appearances. -/
def conditionalConsultingFeesPermitted (verified : Prop)
    (beforeAdjudicator qualifyingConsultation : Prop) : Prop :=
  archivedWordingApplies verified ∧ (¬ beforeAdjudicator ∧ qualifyingConsultation)

/-- Section 24.2. Determination terms must be written before conditional-fee services. -/
def conditionalFeeWritingSatisfied (verified : Prop)
    (conditionalFeesAgreed determinationTermsAgreedInWriting : Prop) : Prop :=
  archivedWordingApplies verified ∧ (conditionalFeesAgreed → determinationTermsAgreedInWriting)

/-- Section 24.3. Specified appraisal and expropriation services require preliminary analysis regardless of remuneration. -/
def preliminaryAnalysisRequired (verified : Prop)
    (rollVerification expropriationNegotiations : Prop) : Prop :=
  archivedWordingApplies verified ∧ (rollVerification ∨ expropriationNegotiations)

/-- Section 26. Single source absent express agreement, and prior notice of third-party payment. -/
def thirdPartyFeeAcceptanceSatisfied (verified : Prop)
    (singleSource allPartiesExplicitlyAgree thirdPartyPayer informedBeforePayment : Prop) : Prop :=
  archivedWordingApplies verified ∧ ((singleSource ∨ allPartiesExplicitlyAgree) ∧ (thirdPartyPayer → informedBeforePayment))

/-- Section 27. Share fees only if responsibilities and services are shared. -/
def feeSharingPermitted (verified : Prop)
    (responsibilitiesShared servicesShared : Prop) : Prop :=
  archivedWordingApplies verified ∧ (responsibilitiesShared ∧ servicesShared)

/-- Section 28. Arrears interest requires agreed and reasonable rate. -/
def arrearsInterestPermitted (verified : Prop)
    (rateAgreedWithClientOrResponsiblePayer reasonableRate : Prop) : Prop :=
  archivedWordingApplies verified ∧ (rateAgreedWithClientOrResponsiblePayer ∧ reasonableRate)

/-- Section 29. Exhaust other collection means before legal proceedings. -/
def feeProceedingsPrerequisite (verified : Prop)
    (allOtherAvailableMeansExhausted : Prop) : Prop :=
  archivedWordingApplies verified ∧ (allOtherAvailableMeansExhausted)

/-- Section 30. Where possible ensure delegate collects with tact and moderation. -/
def collectionDelegationSatisfied (verified : Prop)
    (delegated reasonableConductMeasuresPossible measuresTaken : Prop) : Prop :=
  archivedWordingApplies verified ∧ ((delegated ∧ reasonableConductMeasuresPossible) → measuresTaken)

/-- Section 31. Explain account and payment terms to client or responsible payer. -/
def billingExplanationSatisfied (verified : Prop)
    (requestedByClientOrResponsiblePayer necessaryExplanationsProvided : Prop) : Prop :=
  archivedWordingApplies verified ∧ (requestedByClientOrResponsiblePayer → necessaryExplanationsProvided)

/-- Section 32. No exclusion or limiting of civil liability or signing contract with exclusion clause. -/
def civilLiabilityPreserved (verified : Prop)
    (excludedOrLimitedLiability signedExclusionContract : Prop) : Prop :=
  archivedWordingApplies verified ∧ (¬ excludedOrLimitedLiability ∧ ¬ signedExclusionContract)

/-- Section 33. Train, supervise and review delegated work. -/
def delegatedWorkComplianceSatisfied (verified : Prop)
    (trained supervised reviewedForCompliance : Prop) : Prop :=
  archivedWordingApplies verified ∧ (trained ∧ supervised ∧ reviewedForCompliance)

/-- Section 34. Identify Order membership and sign documents indicating professional capacity. -/
def professionalCapacityDisclosed (verified : Prop)
    (identifiedAsOrderMember signedAndIndicatedCapacityOnProfessionalDocuments : Prop) : Prop :=
  archivedWordingApplies verified ∧ (identifiedAsOrderMember ∧ signedAndIndicatedCapacityOnProfessionalDocuments)

/-- Section 35. Seek mutual trust with client. -/
def mutualTrustSought (verified : Prop)
    (soughtMutualTrustWithClient : Prop) : Prop :=
  archivedWordingApplies verified ∧ (soughtMutualTrustWithClient)

end QuebecLaw.ProfessionalCode.ArchivedCharteredAppraiserEthics
