namespace QuebecLaw.ProfessionalCode.SpeechAndAudiologyProfessionalEthics

/-- Section 1. Duties remain applicable across technologies and organizations. -/
def unchangedEthicsDuties
    (usesTechnologyOrPractisesInOrganization reducesDutyOnThatBasis : Prop) : Prop :=
  usesTechnologyOrPractisesInOrganization → ¬ reducesDutyOnThatBasis

/-- Section 2. Reasonable compliance measures for collaborators and organizations. -/
def reasonableComplianceMeasures
    (collaboratorMeasures organizationMeasures : Prop) : Prop :=
  collaboratorMeasures ∧ organizationMeasures

/-- Section 3. Statutory values and conduct. -/
def professionalValues
    (professionalism autonomy privacy capacityForChangeAndAgency : Prop) : Prop :=
  professionalism ∧ autonomy ∧ privacy ∧ capacityForChangeAndAgency

/-- Section 4. Liability evasion and waiver prohibitions. -/
def professionalLiabilitySafeguards
    (evadesLiability seeksWaiverForOwnFault : Prop) : Prop :=
  ¬ evadesLiability ∧ ¬ seeksWaiverForOwnFault

/-- Section 5. Name and title identification. -/
def identificationDuty
    (statesNameAndTitleOrally statesNameAndTitleInWriting : Prop) : Prop :=
  statesNameAndTitleOrally ∧ statesNameAndTitleInWriting

/-- Section 6. Professional conduct duty. -/
def professionalConduct
    (irreproachableWithProfessionalContacts : Prop) : Prop :=
  irreproachableWithProfessionalContacts

/-- Section 7. Dignity, freedom and discrimination prohibition. -/
def dignityAndNonDiscrimination
    (respectsDignityAndFreedom discriminatesOnProtectedGround : Prop) : Prop :=
  respectsDignityAndFreedom ∧ ¬ discriminatesOnProtectedGround

/-- Section 8. False or misleading representation prohibition. -/
def misrepresentationProhibition
    (madeOrAllowedFalseOrMisleadingRepresentation : Prop) : Prop :=
  ¬ madeOrAllowedFalseOrMisleadingRepresentation

/-- Section 9. Competence and recognized standards. -/
def competentStandards
    (actsCompetently appliesRecognizedPrinciplesAndStandards : Prop) : Prop :=
  actsCompetently ∧ appliesRecognizedPrinciplesAndStandards

/-- Section 10. Consideration of knowledge, skills and means. -/
def availableMeansConsidered
    (knowledge skills means : Prop) : Prop :=
  knowledge ∧ skills ∧ means

/-- Section 11. Advice within competence. -/
def adviceWithinCompetence
    (exceedsCompetence : Prop) : Prop :=
  ¬ exceedsCompetence

/-- Section 12. Prior understanding prerequisite. -/
def appropriateUnderstandingFirst
    (properUnderstandingBeforeInterventionOrOpinion : Prop) : Prop :=
  properUnderstandingBeforeInterventionOrOpinion

/-- Section 13. Bar on compromised practice. -/
def practiceQualityGate
    (conditionsOrStateCouldCompromiseQuality : Prop) : Prop :=
  ¬ conditionsOrStateCouldCompromiseQuality

/-- Section 14. Competence maintenance and quality assessment. -/
def selectedQualityDuties
    (maintainsDevelopsUpdatesSkills assessesEvaluationAndInterventionQuality : Prop) : Prop :=
  maintainsDevelopsUpdatesSkills ∧ assessesEvaluationAndInterventionQuality

/-- Section 15. Informed consent and emergency exception. -/
def priorConsentGate
    (emergency validConsentFromAuthorizedPerson communicatedRequiredInformation ensuredUnderstanding : Prop) : Prop :=
  emergency ∨ validConsentFromAuthorizedPerson ∧ communicatedRequiredInformation ∧ ensuredUnderstanding

/-- Section 16. Continuing consent and withdrawal. -/
def continuedConsent
    (freeAndInformedThroughout withdrawalRightRecognized : Prop) : Prop :=
  freeAndInformedThroughout ∧ withdrawalRightRecognized

/-- Section 17. Client trust relationship. -/
def clientTrustRelationship
    (establishesAndMaintainsTrust : Prop) : Prop :=
  establishesAndMaintainsTrust

/-- Section 18. Personal affairs boundary. -/
def personalAffairsBoundary
    (intervenedInPersonalAffairs outsideProfessionalScope : Prop) : Prop :=
  ¬ (intervenedInPersonalAffairs ∧ outsideProfessionalScope)

/-- Section 19. Professional relationship boundaries. -/
def professionalRelationshipBoundaries
    (duringProfessionalRelationship impairingFriendshipOrRomanticOrSexualRelationship : Prop) : Prop :=
  ¬ (duringProfessionalRelationship ∧ impairingFriendshipOrRomanticOrSexualRelationship)

/-- Section 20. Consultation choice protection. -/
def freeChoiceOfOtherProvider
    (acknowledgesConsultationRight preservesFreeChoice : Prop) : Prop :=
  acknowledgesConsultationRight ∧ preservesFreeChoice

/-- Section 21. Authorized consultation or referral. -/
def consultationOrReferralDuty
    (clientInterestRequires clientAuthorized consultedOrReferred : Prop) : Prop :=
  clientInterestRequires ∧ clientAuthorized → consultedOrReferred

/-- Section 22. Availability and diligence. -/
def diligenceAndAvailability
    (diligent available : Prop) : Prop :=
  diligent ∧ available

/-- Section 23. Sufficiency of reasons and proportionality. -/
def professionalActProportionality
    (sufficientReasons appropriateAndProportionate : Prop) : Prop :=
  sufficientReasons ∧ appropriateAndProportionate

/-- Section 24. Notice, record and response duties. -/
def incidentNoticeAndDocumentation
    (coveredIncident promptNotice recorded promptlyTookNecessaryMeasures : Prop) : Prop :=
  coveredIncident → promptNotice ∧ recorded ∧ promptlyTookNecessaryMeasures

/-- Section 25. Selected expert duties. -/
def expertAssessmentDisclosure
    (informedPurposeRecipientAndCopyProcess usesRelevantMaterialOnly : Prop) : Prop :=
  informedPurposeRecipientAndCopyProcess ∧ usesRelevantMaterialOnly

/-- Section 26. Express request or authorization for role transition. -/
def selectedExpertRoleTransitionPrerequisite
    (expressRequestOrAuthorization : Prop) : Prop :=
  expressRequestOrAuthorization

/-- Section 27. Release from secrecy. -/
def professionalSecrecyRelease
    (clientAuthorized expressLegalRuleOrdersOrAuthorizes : Prop) : Prop :=
  clientAuthorized ∨ expressLegalRuleOrdersOrAuthorizes

/-- Section 28. Necessity limit on protective disclosures. -/
def protectiveDisclosureScope
    (onlyNecessaryInformation : Prop) : Prop :=
  onlyNecessaryInformation

/-- Section 29. Selected secrecy safeguards. -/
def selectedSecrecySafeguards
    (avoidsIndiscreetConversation avoidsRevealingUseOrIntendedUse : Prop) : Prop :=
  avoidsIndiscreetConversation ∧ avoidsRevealingUseOrIntendedUse

/-- Section 30. Authorization and scope of disclosure. -/
def authorizedDisclosureMinimum
    (authorized useful necessary relevant : Prop) : Prop :=
  authorized ∧ useful ∧ necessary ∧ relevant

/-- Section 31. Continuing file safeguards. -/
def responsibleRecordConfidentiality
    (reasonableSafeguards includingDepartureFromEmployerOrOrganization : Prop) : Prop :=
  reasonableSafeguards ∧ includingDepartureFromEmployerOrOrganization

/-- Section 32. Integrity and misconduct prohibition. -/
def integrityAndMisconduct
    (integrity listedMisconduct : Prop) : Prop :=
  integrity ∧ ¬ listedMisconduct

/-- Section 33. Solicitation prohibition. -/
def improperServiceSolicitation
    (insidiousPressingOrRepeatedInducement : Prop) : Prop :=
  ¬ insidiousPressingOrRepeatedInducement

/-- Section 34. Objectivity and client priority. -/
def professionalObjectivityAndClientPriority
    (objectiveAndDisinterested clientInterestsPriority : Prop) : Prop :=
  objectiveAndDisinterested ∧ clientInterestsPriority

/-- Section 35. Selected independence duties. -/
def professionalIndependence
    (disregardsCompromisingInfluence rejectsIncompatibleTasksOrConduct : Prop) : Prop :=
  disregardsCompromisingInfluence ∧ rejectsIncompatibleTasksOrConduct

/-- Section 36. Conflict avoidance and prevention. -/
def conflictAvoidance
    (avoidsRealAndApparentConflicts identifiesPotentialConflicts takesPreventiveMeasures : Prop) : Prop :=
  avoidsRealAndApparentConflicts ∧ identifiesPotentialConflicts ∧ takesPreventiveMeasures

end QuebecLaw.ProfessionalCode.SpeechAndAudiologyProfessionalEthics
