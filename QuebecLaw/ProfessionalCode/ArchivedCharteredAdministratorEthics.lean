namespace QuebecLaw.ProfessionalCode.ArchivedCharteredAdministratorEthics

/-- Supply independently verified applicability to the event and edition at issue. -/
def archivedWordingApplies (verified : Prop) : Prop :=
  verified

inductive ArchiveEdition where
  | french
  | english
  deriving DecidableEq, Repr

/-- Section 1. Code determines duties toward public, clients and profession. -/
def dutiesInScope (verified : Prop)
    (charteredAdministrator : Prop) : Prop :=
  archivedWordingApplies verified ∧ (charteredAdministrator)

/-- Section 2. Reasonable compliance measures for collaborators and practice entities. -/
def complianceMeasuresSatisfied (verified : Prop)
    (reasonableMeasuresForCollaborators reasonableMeasuresForCoveredEntities : Prop) : Prop :=
  archivedWordingApplies verified ∧ (reasonableMeasuresForCollaborators ∧ reasonableMeasuresForCoveredEntities)

/-- Section 3. Entity practice and electronic communication preserve professional duties. -/
def dutiesPreserved (verified : Prop)
    (coveredEntityPractice electronicCommunication dutiesNotModifiedOrReduced : Prop) : Prop :=
  archivedWordingApplies verified ∧ ((coveredEntityPractice ∨ electronicCommunication) → dutiesNotModifiedOrReduced)

/-- Section 4. Prohibits committing, advising, recommending or inducing unlawful acts in practice. -/
def lawfulConductSatisfied (verified : Prop)
    (commitsUnlawfulAct advisesRecommendsOrInducesUnlawfulAct : Prop) : Prop :=
  archivedWordingApplies verified ∧ (¬ commitsUnlawfulAct ∧ ¬ advisesRecommendsOrInducesUnlawfulAct)

/-- Section 5. Consider foreseeable public effects of research, work and interventions. -/
def foreseeablePublicEffectsConsidered (verified : Prop)
    (allForeseeableEffectsConsidered : Prop) : Prop :=
  archivedWordingApplies verified ∧ (allForeseeableEffectsConsidered)

/-- Section 6. Promote education and information, and measures integrating ethics in decisions. -/
def educationAndEthicsPromoted (verified : Prop)
    (promotesEducationAndInformation promotesEthicalDecisionMeasures : Prop) : Prop :=
  archivedWordingApplies verified ∧ (promotesEducationAndInformation ∧ promotesEthicalDecisionMeasures)

/-- Section 7. Generally accepted administration standards and skill and knowledge updates. -/
def professionalStandardsSatisfied (verified : Prop)
    (generallyAcceptedStandards followedSkillsAndKnowledgeUpdates : Prop) : Prop :=
  archivedWordingApplies verified ∧ (generallyAcceptedStandards ∧ followedSkillsAndKnowledgeUpdates)

/-- Section 8. Establish and maintain mutual trust. -/
def clientTrustDutySatisfied (verified : Prop)
    (actsToBuildAndMaintainMutualTrust : Prop) : Prop :=
  archivedWordingApplies verified ∧ (actsToBuildAndMaintainMutualTrust)

/-- Section 9. Assess competence and available means and secure necessary assistance if insufficiently prepared. -/
def serviceCompetenceSatisfied (verified : Prop)
    (limitsConsidered insufficientlyPrepared necessaryAssistanceSecured : Prop) : Prop :=
  archivedWordingApplies verified ∧ (limitsConsidered ∧ (insufficientlyPrepared → necessaryAssistanceSecured))

/-- Section 10. Respect second consultation and consult or refer when required and authorized. -/
def consultationDutiesSatisfied (verified : Prop)
    (respectsConsultationRight clientInterestRequires clientAuthorized consultedOrReferred : Prop) : Prop :=
  archivedWordingApplies verified ∧ (respectsConsultationRight ∧ ((clientInterestRequires ∧ clientAuthorized) → consultedOrReferred))

/-- Section 11. Interference with personal affairs requires relevance to the profession and retention purpose. -/
def personalInterferencePermitted (verified : Prop)
    (relevantToProfession relevantToRetainer : Prop) : Prop :=
  archivedWordingApplies verified ∧ (relevantToProfession ∧ relevantToRetainer)

/-- Section 12. Integrity and objectivity, with abstract predicate for proscribed conduct. -/
def integrityAndObjectivitySatisfied (verified : Prop)
    (integrity objectivity proscribedConduct : Prop) : Prop :=
  archivedWordingApplies verified ∧ (integrity ∧ objectivity ∧ ¬ proscribedConduct)

/-- Section 13. Prohibits false representations about competence, qualifications and applicable services. -/
def representationsSatisfied (verified : Prop)
    (falseRepresentationAboutCompetenceQualificationsOrCoveredServices : Prop) : Prop :=
  archivedWordingApplies verified ∧ (¬ falseRepresentationAboutCompetenceQualificationsOrCoveredServices)

/-- Section 14. Service offers must avoid deception and undue or abusive pressure. -/
def serviceOfferSatisfied (verified : Prop)
    (misleadingOffer unduePressure : Prop) : Prop :=
  archivedWordingApplies verified ∧ (¬ misleadingOffer ∧ ¬ unduePressure)

/-- Section 15. Prohibits undue influence or attempted influence of vulnerable persons. -/
def vulnerablePersonProtectionSatisfied (verified : Prop)
    (personVulnerable undueInfluenceOrAttempt : Prop) : Prop :=
  archivedWordingApplies verified ∧ (¬ (personVulnerable ∧ undueInfluenceOrAttempt))

/-- Section 16. Explain work and verify understanding and agreement. -/
def serviceConditionsSatisfied (verified : Prop)
    (objectivesExtentAndConditionsDisclosed clientUnderstands clientAgrees : Prop) : Prop :=
  archivedWordingApplies verified ∧ (objectivesExtentAndConditionsDisclosed ∧ clientUnderstands ∧ clientAgrees)

/-- Section 17. Professional acts must be justified by client needs. -/
def professionalActJustified (verified : Prop)
    (justifiedByClientNeeds : Prop) : Prop :=
  archivedWordingApplies verified ∧ (justifiedByClientNeeds)

/-- Section 18. Client notification and prior written consent for a change required in client interest. -/
def serviceChangePermitted (verified : Prop)
    (changeRequiredInClientInterest clientNotified priorWrittenConsent : Prop) : Prop :=
  archivedWordingApplies verified ∧ (changeRequiredInClientInterest ∧ clientNotified ∧ priorWrittenConsent)

/-- Section 19. Prompt notice of material impact and remediation when applicable. -/
def significantEventResponseSatisfied (verified : Prop)
    (significantActualOrLikelyImpact promptlyInformed remedyApplicable remedyTaken : Prop) : Prop :=
  archivedWordingApplies verified ∧ (significantActualOrLikelyImpact → (promptlyInformed ∧ (remedyApplicable → remedyTaken)))

/-- Section 20. Care, specific authorization for fee payments or other outside purposes and trust-account security. -/
def entrustedAssetsSatisfied (verified : Prop)
    (reasonableCare feesOrOtherOutsidePurpose useSpecificallyAuthorized computedAndSecured : Prop) : Prop :=
  archivedWordingApplies verified ∧ (reasonableCare ∧ (feesOrOtherOutsidePurpose → useSpecificallyAuthorized) ∧ computedAndSecured)

/-- Section 21. Send the client every offer received for them. -/
def clientOffersForwarded (verified : Prop)
    (offerReceivedForClient submittedToClient : Prop) : Prop :=
  archivedWordingApplies verified ∧ (offerReceivedForClient → submittedToClient)

/-- Section 22. Reasonable availability, attention and diligence. -/
def availabilityAndDiligenceSatisfied (verified : Prop)
    (availability attentiveness diligence : Prop) : Prop :=
  archivedWordingApplies verified ∧ (availability ∧ attentiveness ∧ diligence)

/-- Section 23. Provide explanations needed to understand and assess services. -/
def serviceExplanationsSatisfied (verified : Prop)
    (necessaryExplanationsProvided : Prop) : Prop :=
  archivedWordingApplies verified ∧ (necessaryExplanationsProvided)

/-- Section 24. Render accounts on request. -/
def accountingOnRequestSatisfied (verified : Prop)
    (clientRequested accountRendered : Prop) : Prop :=
  archivedWordingApplies verified ∧ (clientRequested → accountRendered)

/-- Section 25. Serious reason needed to refuse or cease acting. -/
def withdrawalOrRefusalPermitted (verified : Prop)
    (seriousReason : Prop) : Prop :=
  archivedWordingApplies verified ∧ (seriousReason)

/-- Section 26. Ordinary prior written notice and precautions, or immediate withdrawal on unlawful or fraudulent inducement with subsequent written reasons. -/
def cessationProcedureSatisfied (verified : Prop)
    (inducementToIllegalOrFraudulentActs immediateCessation writtenReasonsWithinReasonableTime priorWrittenNoticeNecessarySafeguards : Prop) : Prop :=
  archivedWordingApplies verified ∧ ((inducementToIllegalOrFraudulentActs ∧ immediateCessation ∧ writtenReasonsWithinReasonableTime) ∨ (¬ inducementToIllegalOrFraudulentActs ∧ priorWrittenNoticeNecessarySafeguards))

/-- Section 27. Prohibits evading professional liability through the named waivers or entity liability claims. -/
def professionalLiabilityPreserved (verified : Prop)
    (personalWaiver entityWaiver invokesEntityLiabilityAgainstClient : Prop) : Prop :=
  archivedWordingApplies verified ∧ (¬ personalWaiver ∧ ¬ entityWaiver ∧ ¬ invokesEntityLiabilityAgainstClient)

/-- Section 28. Client interest takes priority over personal, covered entity and associated persons’ interests. -/
def clientPrioritySatisfied (verified : Prop)
    (clientInterestsPrevailOverOwnAndCoveredInterests : Prop) : Prop :=
  archivedWordingApplies verified ∧ (clientInterestsPrevailOverOwnAndCoveredInterests)

/-- Section 29. Maintain professional independence at all times. -/
def independenceSafeguarded (verified : Prop)
    (professionalIndependenceProtected : Prop) : Prop :=
  archivedWordingApplies verified ∧ (professionalIndependenceProtected)

/-- Section 30. Exceptional representation of parties with different interests requires professional duty, role explanation and warning. -/
def differentInterestsRepresentationSatisfied (verified : Prop)
    (actsForDifferentInterests professionalDutiesRequire rolesExplained partiesWarnedOfWithdrawal : Prop) : Prop :=
  archivedWordingApplies verified ∧ (actsForDifferentInterests → (professionalDutiesRequire ∧ rolesExplained ∧ partiesWarnedOfWithdrawal))

/-- Section 31. Two non-exhaustive conflict categories. -/
def specifiedConflictExists (verified : Prop)
    (couldFavourOtherInterestsOrImpairDuties undueBenefitPossible : Prop) : Prop :=
  archivedWordingApplies verified ∧ (couldFavourOtherInterestsOrImpairDuties ∨ undueBenefitPossible)

/-- Section 32. Record likely conflict, give written disclosure and request authorization, written where applicable. -/
def conflictDisclosureSatisfied (verified : Prop)
    (awareLikelyConflict recorded writtenDisclosure askedPermission authorizationRequired writtenAuthorization : Prop) : Prop :=
  archivedWordingApplies verified ∧ (awareLikelyConflict → (recorded ∧ writtenDisclosure ∧ askedPermission ∧ (authorizationRequired → writtenAuthorization)))

/-- Section 33. Shared services and responsibilities plus eligible recipient under selected edition. -/
def feeSharingPermitted (verified : Prop)
    (edition : ArchiveEdition) (recipientAdministrator practiceOrganization qualifiesUnderR17Point1 dividedServicesAndResponsibilities : Prop) : Prop :=
  archivedWordingApplies verified ∧ (dividedServicesAndResponsibilities ∧ (recipientAdministrator ∨ (match edition with | .french => practiceOrganization | .english => qualifiesUnderR17Point1)))

/-- Section 34. Professional benefits prohibited subject to entitled fees and costs, appreciation tokens and small gifts. -/
def professionalBenefitCompliant (verified : Prop)
    (acceptsOrOffers permittedFeeCostTokenOrSmallGift : Prop) : Prop :=
  archivedWordingApplies verified ∧ (acceptsOrOffers → permittedFeeCostTokenOrSmallGift)

end QuebecLaw.ProfessionalCode.ArchivedCharteredAdministratorEthics
