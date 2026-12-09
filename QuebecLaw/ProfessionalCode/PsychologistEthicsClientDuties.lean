namespace QuebecLaw.ProfessionalCode.PsychologistEthicsClientDuties

/-- Section 1. Code applies in professional activity. -/
def dutiesApply (professionalActivity : Prop) : Prop :=
  professionalActivity

/-- Section 2. Direct and indirect evasion. -/
def didNotEvadeDuties (directEvasion indirectEvasion : Prop) : Prop :=
  ¬ (directEvasion ∨ indirectEvasion)

/-- Section 3. Dignity and freedom. -/
def dignityAndFreedomRespected (respectsDignity respectsFreedom : Prop) : Prop :=
  respectsDignity ∧ respectsFreedom

/-- Section 4. Professional conduct. -/
def professionalConductComplies (professionalRelationship beyondReproach : Prop) : Prop :=
  professionalRelationship → beyondReproach

/-- Section 5. Recognized principles and good practice. -/
def recognizedPracticeComplies (recognizedScientificPrinciples professionalPrinciples goodPractice : Prop) : Prop :=
  recognizedScientificPrinciples ∧ professionalPrinciples ∧ goodPractice

/-- Section 6. Foreseeable societal consequences of research and work. -/
def consequencesConsidered (consideredForeseeableSocietalConsequences : Prop) : Prop :=
  consideredForeseeableSocietalConsequences

/-- Section 7. Competence, manner and representations. -/
def professionalObligationsComply (competent integrity objective moderate noMisrepresentation : Prop) : Prop :=
  competent ∧ integrity ∧ objective ∧ moderate ∧ noMisrepresentation

/-- Section 8. Personal civil liability. -/
def personalLiabilityRespected (assumedFullPersonalLiability evadedOrAttempted urgedWaiver invokedAnotherLiabilityToExcludeOrLimit : Prop) : Prop :=
  assumedFullPersonalLiability ∧ ¬ (evadedOrAttempted ∨ urgedWaiver ∨ invokedAnotherLiabilityToExcludeOrLimit)

/-- Section 9. Reasonable compliance measures for collaborators and practice organization. -/
def collaborationOversightComplies (reasonableMeasuresForCollaborators reasonableMeasuresForOrganization : Prop) : Prop :=
  reasonableMeasuresForCollaborators ∧ reasonableMeasuresForOrganization

/-- Section 10. Pre-agreement review. -/
def preAgreementReviewComplies (requestAndExpectationsReviewed skillsAndResourcesReviewed : Prop) : Prop :=
  requestAndExpectationsReviewed ∧ skillsAndResourcesReviewed

/-- Section 11. Consent and emergency exception. -/
def initialConsentComplies (emergency properConsentingPerson freeAndInformed serviceDisclosures refusalAndWithdrawalDisclosed confidentialityDisclosed adaptedToContext : Prop) : Prop :=
  emergency ∨ (properConsentingPerson ∧ freeAndInformed ∧ serviceDisclosures ∧ refusalAndWithdrawalDisclosed ∧ confidentialityDisclosed ∧ adaptedToContext)

/-- Section 12. Measures to ensure informed consent. -/
def understandingChecked (reasonableNecessaryMeasures clientUnderstood : Prop) : Prop :=
  reasonableNecessaryMeasures ∧ clientUnderstood

/-- Section 13. Continuing consent. -/
def ongoingConsentComplies (freeAndInformedThroughout : Prop) : Prop :=
  freeAndInformedThroughout

/-- Section 14. Relevance limits on gathering private information. -/
def privacyRespected (unrelatedPrivateInformationCollected unrelatedPrivateLifeExplored : Prop) : Prop :=
  ¬ (unrelatedPrivateInformationCollected ∨ unrelatedPrivateLifeExplored)

/-- Section 15. Authorization for client information disclosure. -/
def secrecyDisclosureAuthorized (writtenAuthorization emergency verbalAuthorization orderedByLaw : Prop) : Prop :=
  writtenAuthorization ∨ (emergency ∧ verbalAuthorization) ∨ orderedByLaw

/-- Section 16. Individual secrecy in couple and family services. -/
def familySecrecyComplies (eachMemberSecrecyPreserved : Prop) : Prop :=
  eachMemberSecrecyPreserved

/-- Section 17. Group privacy warning and commitment. -/
def groupSecrecyComplies (riskDisclosed confidentialityCommitmentSecured : Prop) : Prop :=
  riskDisclosed ∧ confidentialityCommitmentSecured

/-- Section 18. Protective disclosure exception. -/
def preventiveDisclosureAuthorized (violencePreventionPurpose reasonableCause imminentDeathOrSeriousInjury identifiableAtRisk
      authorizedRecipient onlyNecessaryInformation : Prop) : Prop :=
  violencePreventionPurpose ∧ reasonableCause ∧ imminentDeathOrSeriousInjury ∧
    identifiableAtRisk ∧ authorizedRecipient ∧ onlyNecessaryInformation

/-- Section 19. Documentation of protective disclosure. -/
def preventiveDisclosureRecorded (reasonsRecorded inadequateAlternativesRecorded circumstancesRecorded informationRecorded recipientsRecorded : Prop) : Prop :=
  reasonsRecorded ∧ inadequateAlternativesRecorded ∧ circumstancesRecorded ∧ informationRecorded ∧ recipientsRecorded

/-- Section 20. Access request response time. -/
def accessResponseTimely (properWrittenRequest prompt : Prop) (elapsedDays : Nat) : Prop :=
  properWrittenRequest → prompt ∧ elapsedDays ≤ 30

/-- Section 21. Correction, deletion or comment request response time. -/
def correctionResponseTimely (properWrittenRequest prompt : Prop) (elapsedDays : Nat) : Prop :=
  properWrittenRequest → prompt ∧ elapsedDays ≤ 30

/-- Section 22. Written requests to return documents. -/
def returnRequestComplies (clientWrittenReturnRequest promptResponse : Prop) : Prop :=
  clientWrittenReturnRequest → promptResponse

/-- Section 23. Client interests take priority. -/
def clientInterestsPrioritized (personalAndOtherApplicableInterestsSubordinated : Prop) : Prop :=
  personalAndOtherApplicableInterestsSubordinated

/-- Section 24. Prior relationship limits and emergency exception. -/
def priorRelationshipServicesComply (emergency priorRelationshipLikelyToAffectProfessionalNatureAndQuality : Prop) : Prop :=
  emergency ∨ ¬ priorRelationshipLikelyToAffectProfessionalNatureAndQuality

/-- Section 25. Client’s personal affairs. -/
def personalAffairsRespected (interferedWithClientPersonalAffairs : Prop) : Prop :=
  ¬ interferedWithClientPersonalAffairs

/-- Section 26. Relationship boundaries. -/
def boundariesComply (duringProfessionalRelationship impairingIntimacy amorousOrSexualRelationship improperSexualConduct : Prop) : Prop :=
  duringProfessionalRelationship → ¬ (impairingIntimacy ∨ amorousOrSexualRelationship ∨ improperSexualConduct)

/-- Section 27. Adverse role in a client dispute. -/
def adverseThirdPartyRoleAllowed (actsForThirdPartyInDisputeAgainstClient : Prop) : Prop :=
  ¬ actsForThirdPartyInDisputeAgainstClient

/-- Section 28. Same-client intervention quality. -/
def interventionComplies (sameClient likelyToAffectQuality : Prop) : Prop :=
  ¬ (sameClient ∧ likelyToAffectQuality)

/-- Section 29. Change from expert to attending psychologist. -/
def expertRoleChangeAllowed (expertBecomesAttending expressRequest concernedPersonsAuthorized : Prop) : Prop :=
  expertBecomesAttending → expressRequest ∧ concernedPersonsAuthorized

/-- Section 30. Prohibited uses of a professional relationship. -/
def relationshipUseComplies (personalPoliticalOrCommercialUse : Prop) : Prop :=
  ¬ personalPoliticalOrCommercialUse

/-- Section 31. Independence and conflicts. -/
def independencePreserved (independenceProtected conflictsAvoided : Prop) : Prop :=
  independenceProtected ∧ conflictsAvoided

/-- Section 32. Action on an actual or apparent conflict. -/
def discoveredConflictHandled (awareOfActualOrApparentConflict obligationsDefined clientNotified appropriateMeasuresAgreedIfAny : Prop) : Prop :=
  awareOfActualOrApparentConflict → obligationsDefined ∧ clientNotified ∧ appropriateMeasuresAgreedIfAny

/-- Section 33. Duties when clients’ interests diverge. -/
def multiClientDutiesComply (potentialDivergence objectivityAndActionsDisclosed objectivityIrreconcilable relationshipTerminated : Prop) : Prop :=
  potentialDivergence → objectivityAndActionsDisclosed ∧ (objectivityIrreconcilable → relationshipTerminated)

/-- Section 34. Practice benefits, rebates and commissions. -/
def practiceBenefitAllowed (entitledRemuneration customaryToken smallGift : Prop) : Prop :=
  entitledRemuneration ∨ customaryToken ∨ smallGift

/-- Section 35. Grounds for ending services. -/
def groundsForEndingServices (justAndReasonableGrounds : Prop) : Prop :=
  justAndReasonableGrounds

/-- Section 36. Notice, prejudice and continuity on withdrawal. -/
def withdrawalDutiesComply (reasonableNotice prejudiceAvoidedOrMinimized continuityEnsuredAsAble : Prop) : Prop :=
  reasonableNotice ∧ prejudiceAvoidedOrMinimized ∧ continuityEnsuredAsAble

/-- Section 37. Health and professional fitness. -/
def fitnessToPractise (healthObstructsPractice conditionMayCompromiseQuality : Prop) : Prop :=
  ¬ (healthObstructsPractice ∨ conditionMayCompromiseQuality)

/-- Section 38. Information prerequisites for diagnosis or advice. -/
def diagnosisOrAdviceAllowed (sufficientProfessionalInformation sufficientScientificInformation : Prop) : Prop :=
  sufficientProfessionalInformation ∧ sufficientScientificInformation

/-- Section 39. Continuing knowledge and skills. -/
def skillsMaintained (developed perfected maintained relevantToPractice : Prop) : Prop :=
  developed ∧ perfected ∧ maintained ∧ relevantToPractice

/-- Section 40. Consultation or referral in the client’s interests. -/
def referralDutiesComply (clientInterestRequires consultedOrReferredToCompetentPerson : Prop) : Prop :=
  clientInterestRequires → consultedOrReferredToCompetentPerson

/-- Section 41. Duty to seek trust and respect. -/
def trustAndRespectSought (seeksMutualTrust seeksMutualRespect : Prop) : Prop :=
  seeksMutualTrust ∧ seeksMutualRespect

/-- Section 42. Client’s right to consult others and freedom of choice. -/
def freedomOfChoiceRespected (rightToConsultAcknowledged interferedWithChoice : Prop) : Prop :=
  rightToConsultAcknowledged ∧ ¬ interferedWithChoice

end QuebecLaw.ProfessionalCode.PsychologistEthicsClientDuties
