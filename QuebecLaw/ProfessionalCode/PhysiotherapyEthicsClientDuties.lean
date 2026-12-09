namespace QuebecLaw.ProfessionalCode.PhysiotherapyEthicsClientDuties

/-- Section 1. Scope across practice settings and use of technology. -/
def codeApplies
    (isOrderMember : Prop) : Prop :=
  isOrderMember

/-- Section 2. Compliance of collaborators and organizations. -/
def collaboratorCompliance
    (reasonableComplianceMeasures urgesOrAllowsContravention : Prop) : Prop :=
  reasonableComplianceMeasures ∧ ¬ urgesOrAllowsContravention

/-- Section 3. Professional dignity and reputation. -/
def professionalDignity
    (actsWithDignity avoidsConductLikelyToTarnishProfession : Prop) : Prop :=
  actsWithDignity ∧ avoidsConductLikelyToTarnishProfession

/-- Section 4. Conduct toward persons encountered in practice. -/
def professionalConduct
    (irreproachableTowardPeopleEncounteredInPractice : Prop) : Prop :=
  irreproachableTowardPeopleEncounteredInPractice

/-- Section 5. Situations requiring abstention from practice. -/
def dutyToRefrainFromPractice
    (healthObstructsPractice circumstancesRiskQualityDignityOrImage : Prop) : Prop :=
  healthObstructsPractice ∨ circumstancesRiskQualityDignityOrImage

/-- Section 6. Professional respect and prohibitions. -/
def respectfulConduct
    (respectfulCourteousModerate harasses physicalOrVerbalAbuse : Prop) : Prop :=
  respectfulCourteousModerate ∧ ¬ harasses ∧ ¬ physicalOrVerbalAbuse

/-- Section 7. Integrity and listed misconduct. -/
def professionalIntegrity
    (integrity abusesTrust deliberatelyMisleads : Prop)
    (takesAdvantageOfGoodFaith usesUnfairPractices takesUndeservedCredit : Prop) : Prop :=
  integrity ∧ ¬ abusesTrust ∧ ¬ deliberatelyMisleads ∧ ¬ takesAdvantageOfGoodFaith ∧ ¬ usesUnfairPractices ∧ ¬ takesUndeservedCredit

/-- Section 8. Listed prohibited attempts to avoid liability. -/
def liabilityEvasion
    (acceptsOwnLiabilityWaiver acceptsOrganizationLiabilityWaiverForOwnFault invokesOrganizationLiabilityAgainstClient : Prop) : Prop :=
  acceptsOwnLiabilityWaiver ∨ acceptsOrganizationLiabilityWaiverForOwnFault ∨ invokesOrganizationLiabilityAgainstClient

/-- Section 9. Listed prohibited conduct. -/
def improperConduct
    (collusion corruption malfeasance : Prop)
    (abuseOfTrust influencePeddling : Prop) : Prop :=
  collusion ∨ corruption ∨ malfeasance ∨ abuseOfTrust ∨ influencePeddling

/-- Section 10. Display, badge alternative and dual-capacity disclosure. -/
def professionalIdentification
    (identifiesAccordingToPermit visiblePermitOrNameAndTitle unableToDisplay : Prop)
    (badgeWithNameAndTitle hasOtherOccupation clearlyStatesCapacity : Prop) : Prop :=
  identifiesAccordingToPermit ∧ (visiblePermitOrNameAndTitle ∨ (unableToDisplay ∧ badgeWithNameAndTitle)) ∧ (hasOtherOccupation → clearlyStatesCapacity)

/-- Section 11. Trust-building duty. -/
def trustRelationship
    (seeksToEstablishAndMaintainTrust : Prop) : Prop :=
  seeksToEstablishAndMaintainTrust

/-- Section 12. Ban on exploiting vulnerability. -/
def vulnerability
    (exploitsClientVulnerability : Prop) : Prop :=
  ¬ exploitsClientVulnerability

/-- Section 13. Privacy and information minimization. -/
def clientPrivacy
    (gathersOnlyNecessaryInformation avoidsInterferenceInPersonalAffairs : Prop) : Prop :=
  gathersOnlyNecessaryInformation ∧ avoidsInterferenceInPersonalAffairs

/-- Section 14. Duty toward beliefs and values. -/
def clientValues
    (respectsValuesAndConvictions : Prop) : Prop :=
  respectsValuesAndConvictions

/-- Section 15. Boundaries involving client or person close to client. -/
def professionalBoundaries
    (duringProfessionalRelationship compromisingFriendship amorousOrSexualRelationship : Prop)
    (sexualRemarksOrGestures : Prop) : Prop :=
  duringProfessionalRelationship → ¬ compromisingFriendship ∧ ¬ amorousOrSexualRelationship ∧ ¬ sexualRemarksOrGestures

/-- Section 16. Diligence and availability. -/
def diligenceAndAvailability
    (reasonableDiligence reasonableAvailability : Prop) : Prop :=
  reasonableDiligence ∧ reasonableAvailability

/-- Section 17. Just and reasonable grounds gate. -/
def serviceRefusalOrCessation
    (refusesOrCeases justAndReasonableGround : Prop) : Prop :=
  refusesOrCeases → justAndReasonableGround

/-- Section 18. Preconditions to cessation. -/
def cessationSafeguards
    (reasonablePriorNotice imminentHealthRisk unduePrejudice : Prop) : Prop :=
  reasonablePriorNotice ∧ ¬ imminentHealthRisk ∧ ¬ unduePrejudice

/-- Section 19. Ban on direct or indirect guarantees. -/
def outcomeGuarantees
    (guaranteesRecovery guaranteesTreatmentEffectiveness : Prop) : Prop :=
  ¬ guaranteesRecovery ∧ ¬ guaranteesTreatmentEffectiveness

/-- Section 20. Prompt notice and appropriate mitigation. -/
def complicationDisclosure
    (relatedComplicationOrAccident promptlyInformedClient measuresAppropriate : Prop)
    (tookAppropriateMitigationMeasuresWithoutDelay : Prop) : Prop :=
  relatedComplicationOrAccident → promptlyInformedClient ∧ (measuresAppropriate → tookAppropriateMitigationMeasuresWithoutDelay)

/-- Section 21. Choice of second opinion and supplier. -/
def clientChoice
    (recognizesRightToConsult assistanceApplicable facilitatesAndCollaborates : Prop)
    (recognizesSupplierChoice : Prop) : Prop :=
  recognizesRightToConsult ∧ (assistanceApplicable → facilitatesAndCollaborates) ∧ recognizesSupplierChoice

/-- Section 22. Expert and assessor conduct. -/
def expertDuties
    (clearObjectiveImpartialDisclosure relevantInformationAndCommentsOnly relevantReportRecommendationsAndTestimonyOnly : Prop) : Prop :=
  clearObjectiveImpartialDisclosure ∧ relevantInformationAndCommentsOnly ∧ relevantReportRecommendationsAndTestimonyOnly

/-- Section 23. Prior consent, disclosure and additional writing condition. -/
def priorConsent
    (priorFreeInformedConsent explainedServiceAndRisks explainedLimitsAndAlternatives : Prop)
    (explainedWithdrawal verifiedUnderstanding physiotherapistPlansSpecifiedManipulation : Prop)
    (clientConsentedInWriting : Prop) : Prop :=
  priorFreeInformedConsent ∧ explainedServiceAndRisks ∧ explainedLimitsAndAlternatives ∧ explainedWithdrawal ∧ verifiedUnderstanding ∧ (physiotherapistPlansSpecifiedManipulation → clientConsentedInWriting)

/-- Section 24. Continuing consent and withdrawal. -/
def ongoingConsent
    (remainsFreeAndInformed recognizesWithdrawalRight : Prop) : Prop :=
  remainsFreeAndInformed ∧ recognizesWithdrawalRight

/-- Section 25. Permit limits and available means. -/
def professionalLimits
    (considersPermitConditionsAndRestrictions considersKnowledgeSkillsAndResources : Prop) : Prop :=
  considersPermitConditionsAndRestrictions ∧ considersKnowledgeSkillsAndResources

/-- Section 26. Competence and standard of practice. -/
def professionalCompetence
    (competent followsCurrentPracticeAndRecognizedStandards : Prop) : Prop :=
  competent ∧ followsCurrentPracticeAndRecognizedStandards

/-- Section 27. Competence maintenance. -/
def ongoingCompetence
    (developsAndUpdatesCompetence : Prop) : Prop :=
  developsAndUpdatesCompetence

/-- Section 28. Grounding and completeness of advice. -/
def professionalAdvice
    (seeksAdequateFactsFirst avoidsContradictoryOrIncompleteAdvice : Prop) : Prop :=
  seeksAdequateFactsFirst ∧ avoidsContradictoryOrIncompleteAdvice

/-- Section 29. Evaluation duty matched to permit category. -/
def pretreatmentAssessment
    (evaluationOrDataCollectionMatchesPermit : Prop) : Prop :=
  evaluationOrDataCollectionMatchesPermit

/-- Section 30. Service proportionality and appropriateness. -/
def proportionateServices
    (proportionate appropriateToClientNeeds : Prop) : Prop :=
  proportionate ∧ appropriateToClientNeeds

/-- Section 31. Justification for equipment and product recommendations. -/
def productRecommendations
    (recommendsUsePurchaseOrLease justifiedForClient : Prop) : Prop :=
  recommendsUsePurchaseOrLease → justifiedForClient

/-- Section 32. Consultation or referral when client interests require. -/
def referralAndConsultation
    (clientInterestsRequire consultsOrRefersToCompetentPerson : Prop) : Prop :=
  clientInterestsRequire → consultsOrRefersToCompetentPerson

/-- Section 33. Client interests take priority. -/
def priorityOfClientInterests
    (putsClientBeforeOwnAndRelatedInterests : Prop) : Prop :=
  putsClientBeforeOwnAndRelatedInterests

/-- Section 34. Professional independence. -/
def professionalIndependence
    (preservesIndependence disregardsPotentialInterference : Prop) : Prop :=
  preservesIndependence ∧ disregardsPotentialInterference

/-- Section 35. Protection of other professionals under authority. -/
def othersIndependence
    (usesRoleToUndermineOthersIndependence : Prop) : Prop :=
  ¬ usesRoleToUndermineOthersIndependence

/-- Section 36. Restriction on self-treatment and treatment within certain relationships. -/
def relatedPersonTreatmentRestriction
    (selfOrRelationshipRisksQuality emergency visiblyUnserious : Prop) : Prop :=
  selfOrRelationshipRisksQuality ∧ ¬ emergency ∧ ¬ visiblyUnserious

/-- Section 37. Conflict identification and prevention. -/
def conflictPrevention
    (avoidsActualAndApparentConflicts identifiesPotentialConflicts preventsResultingConflicts : Prop)
    (practisesInOrganization assessesOrganizationAndAllClients : Prop) : Prop :=
  avoidsActualAndApparentConflicts ∧ identifiesPotentialConflicts ∧ preventsResultingConflicts ∧ (practisesInOrganization → assessesOrganizationAndAllClients)

/-- Section 38. Prompt disclosure and protective measures. -/
def conflictNotification
    (awareOfActualOrApparentConflict promptlyNotifiesClient measuresApplicable : Prop)
    (agreesMeasuresToPreventPrejudice : Prop) : Prop :=
  awareOfActualOrApparentConflict → promptlyNotifiesClient ∧ (measuresApplicable → agreesMeasuresToPreventPrejudice)

/-- Section 39. Conflict and mitigation document categories. -/
def conflictRecords
    (conflictNatureRecorded measuresAndReasonsRecorded disclosureDatesAndDescriptionsRecorded : Prop)
    (consentApplicable consentDocumentRetained : Prop) : Prop :=
  conflictNatureRecorded ∧ measuresAndReasonsRecorded ∧ disclosureDatesAndDescriptionsRecorded ∧ (consentApplicable → consentDocumentRetained)

/-- Section 40. Training and information activity disclosures. -/
def trainingInterestDisclosure
    (activityOrganizerOrResource disclosesDirectAndIndirectInterestsToParticipantsAndApplicableCollaborators : Prop) : Prop :=
  activityOrganizerOrResource → disclosesDirectAndIndirectInterestsToParticipantsAndApplicableCollaborators

/-- Section 41. Improper benefit and records prohibition. -/
def improperBenefits
    (obtainsUnjustifiedOrIllicitBenefit falsifiesOrDestroysListedRecords : Prop) : Prop :=
  ¬ obtainsUnjustifiedOrIllicitBenefit ∧ ¬ falsifiesOrDestroysListedRecords

/-- Section 42. Receipt, payment and promise restriction subject to exceptions. -/
def benefitExchangeRestriction
    (professionalBenefitRebateOrCommission usualThanksOrModestGift : Prop) : Prop :=
  professionalBenefitRebateOrCommission ∧ ¬ usualThanksOrModestGift

/-- Section 43. Ban on pressing or repeated service solicitation. -/
def unsolicitedPressure
    (pressingOrRepeatedInducementToRetainServices : Prop) : Prop :=
  ¬ pressingOrRepeatedInducementToRetainServices

/-- Section 44. Grounds to lift professional secrecy. -/
def secrecyRelease
    (clientAuthorized lawOrders lawExpresslyAllows : Prop) : Prop :=
  clientAuthorized ∨ lawOrders ∨ lawExpresslyAllows

/-- Section 45. Professional secrecy safeguards. -/
def secretPreservation
    (authorizedNecessaryAccessOnly avoidsIndiscretion reasonableCollaboratorSafeguards : Prop)
    (avoidsPrejudicialOrAdvantageSeekingUse newPurpose priorWrittenConsent : Prop)
    (reasonableTechnologySafeguards recordsThirdPartyDisclosures : Prop) : Prop :=
  authorizedNecessaryAccessOnly ∧ avoidsIndiscretion ∧ reasonableCollaboratorSafeguards ∧ avoidsPrejudicialOrAdvantageSeekingUse ∧ (newPurpose → priorWrittenConsent) ∧ reasonableTechnologySafeguards ∧ recordsThirdPartyDisclosures

end QuebecLaw.ProfessionalCode.PhysiotherapyEthicsClientDuties
