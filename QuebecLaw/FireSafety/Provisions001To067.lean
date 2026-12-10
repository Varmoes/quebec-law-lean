/-! Partial models for archived Fire Safety Act positions 1–67. -/

namespace QuebecLaw.FireSafety.Provisions001To067

/-- Section 1. Treats a fire-likely explosion as fire and limits the forest-fire route to Chapter VI.1. -/
def appliesToFire (verified actualFire explosionLikelyToCauseFire forest chapterVI1Applies : Prop) : Prop :=
  verified ∧ (actualFire ∨ explosionLikelyToCauseFire) ∧ (forest → chapterVI1Applies)

/-- Section 2. Preserves independently operative fire-safety duties and powers. -/
def otherActRulePreserved (verified operativeFireSafetyRuleUnderAnotherAct : Prop) : Prop :=
  verified ∧ operativeFireSafetyRuleUnderAnotherAct

/-- Section 3. Binds the government, departments and state mandataries. -/
def stateBound (verified government department stateMandatary : Prop) : Prop :=
  verified ∧ (government ∨ department ∨ stateMandatary)

/-- Section 4. Models the universal duty of prudent efforts to remove or reduce hazards. -/
def hazardPreventionDutyMet (verified prudentAndForeseeing soughtRemoval soughtReduction : Prop) : Prop :=
  verified ∧ prudentAndForeseeing ∧ (soughtRemoval ∨ soughtReduction)

/-- Section 5. Initial three-month report and 30-day forwarding to both recipients. -/
def hazardReportTimely (verified classifiedByRegulation correctLocalMunicipality : Prop) (monthsSinceSubject : Nat) : Prop :=
  verified ∧ classifiedByRegulation ∧ correctLocalMunicipality ∧ monthsSinceSubject ≤ 3

def hazardCopiesTimely (verified reportCorrectionOrNotice sentToRegion sentToServingService : Prop) (daysAfterReceipt : Nat) : Prop :=
  verified ∧ reportCorrectionOrNotice ∧ sentToRegion ∧ sentToServingService ∧ daysAfterReceipt ≤ 30

/-- Section 6. Owner's duty on notice and abstract gates to A-19.1 remedies. -/
def propertyProtectionDuty (verified threatensPublicSafetyFromHazardsOrDamage formalLocalNoticeToOwner : Prop) : Prop :=
  verified ∧ threatensPublicSafetyFromHazardsOrDamage ∧ formalLocalNoticeToOwner

def crossReferencedRemediesApply (verified propertyThreat emergency missedDeadline unknownUnlocatableOrUnascertainableOwner : Prop) : Prop :=
  verified ∧ propertyThreat ∧ (emergency ∨ missedDeadline ∨ unknownUnlocatableOrUnascertainableOwner)

/-- Section 7. Information-level deferral for insurers and adjusters. -/
def reportInformationMayBeDisclosed (verified requiredAfterFire likelyToAffectInterestedProceedings finalJudgment : Prop) : Prop :=
  verified ∧ requiredAfterFire ∧ (likelyToAffectInterestedProceedings → finalJudgment)

/-- Section 8. Regional authority classification for the duty to establish a plan. -/
def regionalPlanDuty (verified countyMunicipality kativik namedOrDesignatedMunicipality : Prop) : Prop :=
  verified ∧ (countyMunicipality ∨ kativik ∨ namedOrDesignatedMunicipality)

/-- Section 9. Joint plan scope and risk/resource considerations. -/
def jointPlanPermitted (verified participatingRegionalAuthorities considerTerritorialAndContiguousRiskAndResources : Prop) : Prop :=
  verified ∧ participatingRegionalAuthorities ∧ considerTerritorialAndContiguousRiskAndResources

/-- Section 10. Selected required components, including risk inventory, implementation actions and review procedure. -/
def planContentsMeetSelectedRequirements (verified hazardReports inventoriedEvaluatedClassifiedAndLocatedRisks resourceEvaluation objectives implementationActions periodicAssessment : Prop) : Prop :=
  verified ∧ hazardReports ∧ inventoriedEvaluatedClassifiedAndLocatedRisks ∧ resourceEvaluation ∧ objectives ∧ implementationActions ∧ periodicAssessment

/-- Section 11. Limits binding effect of additional disaster and accident risk measures. -/
def additionalRiskObligation (verified likelySameResources authorityDetermined expresslySpecified : Prop) : Prop :=
  verified ∧ likelySameResources ∧ authorityDetermined ∧ expresslySpecified

/-- Section 12. Cross-reference to prescribed establishment procedure. -/
def planProceduralRequirementMet (verified prescribedEstablishmentProcedureFollowed : Prop) : Prop :=
  verified ∧ prescribedEstablishmentProcedureFollowed

/-- Section 13. Municipal information and identification of means to optimize resources. -/
def localInputDutyMet (verified necessaryInformationProvided meansForOptimizingResourcesIdentified : Prop) : Prop :=
  verified ∧ necessaryInformationProvided ∧ meansForOptimizingResourcesIdentified

/-- Section 14. Regional assessment, objectives and strategies proposal stage. -/
def regionalProposalStageMet (verified reportedItemsListedAndEvaluated protectionObjectivesProposed strategiesProposed : Prop) : Prop :=
  verified ∧ reportedItemsListedAndEvaluated ∧ protectionObjectivesProposed ∧ strategiesProposed

/-- Section 15. Opinions, resource impacts and post-exchange determination. -/
def localOpinionAndObjectivesStageMet (verified opinionsWithResourceImpact exchangesConcluded regionalObjectivesAndActionsDetermined : Prop) : Prop :=
  verified ∧ opinionsWithResourceImpact ∧ exchangesConcluded ∧ regionalObjectivesAndActionsDetermined

/-- Section 16. Adoption distinguishes board-led joint plans. -/
def implementationAdoptionRoute (verified boardInCharge jointPlanAdoptedByMunicipalities planAdoptedByResponsibleAuthority : Prop) : Prop :=
  verified ∧ (boardInCharge → jointPlanAdoptedByMunicipalities) ∧ (¬ boardInCharge → planAdoptedByResponsibleAuthority)

/-- Section 17. Regional verification before incorporation and periodic assessment procedure. -/
def beforeIncorporationDutyMet (verified complianceWithObjectivesAndActionsChecked periodicAssessmentProcedureDetermined : Prop) : Prop :=
  verified ∧ complianceWithObjectivesAndActionsChecked ∧ periodicAssessmentProcedureDetermined

/-- Section 18. Public meetings and circulation to contiguous regional authorities. -/
def draftConsultationMet (verified draftSentToContiguousRegionalAuthorities : Prop) (regionalPublicMeetings : Nat) : Prop :=
  verified ∧ draftSentToContiguousRegionalAuthorities ∧ 0 < regionalPublicMeetings

/-- Section 19. Allows responsive changes to the draft and relevant implementation plans. -/
def postConsultationChangePermitted (verified changeReflectsConsultationResults : Prop) : Prop :=
  verified ∧ changeReflectsConsultationResults

/-- Section 20. Two-year submission with three supporting items and minimum advance extension request. -/
def initialPlanSubmissionTimely (verified municipalOpinions consultationReport costsAndFundingDocument : Prop) (monthsAfterDuty : Nat) : Prop :=
  verified ∧ municipalOpinions ∧ consultationReport ∧ costsAndFundingDocument ∧ monthsAfterDuty ≤ 24

def extensionRequestTimely (verified : Prop) (daysBeforeDeadline : Nat) : Prop :=
  verified ∧ 120 ≤ daysBeforeDeadline

/-- Section 21. 120-day deadline after receipt of all documents. -/
def ministerResponseTimely (verified completeDocuments certificateIssued amendmentsProposed : Prop) (daysAfterReceipt : Nat) : Prop :=
  verified ∧ completeDocuments ∧ (certificateIssued ∨ amendmentsProposed) ∧ daysAfterReceipt ≤ 120

/-- Section 22. Consultation-free amendment route for Minister-proposed amendments. -/
def ministerProposedAmendmentWithoutConsultation (verified proposedByMinister implementationPlan madeByAuthorityConcerned madeByRegionalAuthority : Prop) : Prop :=
  verified ∧ proposedByMinister ∧ ((implementationPlan ∧ madeByAuthorityConcerned) ∨ (¬ implementationPlan ∧ madeByRegionalAuthority))

/-- Section 23. Council adoption after certificate, unamended and with prior notice accompanied by draft. -/
def planAdoptionConditions (verified certificateIssued adoptedUnchanged regionalCouncil priorMeetingNoticeWithDraft : Prop) : Prop :=
  verified ∧ certificateIssued ∧ adoptedUnchanged ∧ regionalCouncil ∧ priorMeetingNoticeWithDraft

/-- Section 24. 90-day default from certificate receipt and conditional litigation costs despite immunity. -/
def ordinaryPlanStartOffset (earlierOffset : Option Nat) : Nat :=
  (earlierOffset.map (min 90)).getD 90

def lateNoticeCosts (verified section47Suit againstResponsibleAuthorities eventBeforeDissemination noticeNotDisseminatedBeforeStart : Prop) : Prop :=
  verified ∧ section47Suit ∧ againstResponsibleAuthorities ∧ eventBeforeDissemination ∧ noticeNotDisseminatedBeforeStart

/-- Section 25. In-force plan binds concerned authorities subject to section 11. -/
def planBindsAuthority (verified inForce coveredAuthority section11PermitsBindingEffect : Prop) : Prop :=
  verified ∧ inForce ∧ coveredAuthority ∧ section11PermitsBindingEffect

/-- Section 26. Required circulation of plan and subsequent amendments. -/
def planDistributionMet (verified certifiedCopyAndSummary municipalities contiguousRegions minister promptly : Prop) : Prop :=
  verified ∧ certifiedCopyAndSummary ∧ municipalities ∧ contiguousRegions ∧ minister ∧ promptly

/-- Section 27. Retention and access subject to applicable legislation. -/
def municipalDocumentAccessMet (verified legislationAllows retainedInOffice consultationAndReproduction : Prop) : Prop :=
  verified ∧ legislationAllows ∧ retainedInOffice ∧ consultationAndReproduction

/-- Section 29. Eight-year start and ten-year commencement from original commencement. -/
def revisionMilestonesMet (verified : Prop) (yearsToBegin yearsToComeIntoForce : Nat) : Prop :=
  verified ∧ yearsToBegin ≤ 8 ∧ yearsToComeIntoForce ≤ 10

/-- Section 30. 24-month policy-conformance deadline. -/
def policyAmendmentTimely (verified inForce newPoliciesRequireAmendment : Prop) (monthsFromTransmission : Nat) : Prop :=
  verified ∧ inForce ∧ newPoliciesRequireAmendment ∧ monthsFromTransmission ≤ 24

/-- Section 30.1. Eligibility for discretionary extension authorization, distinct from its adoption and commencement. -/
def exceptionalExtensionEligible (verified inForce regionalReasonedRequest objectivesUnchanged validInabilityDemonstrated : Prop) : Prop :=
  verified ∧ inForce ∧ regionalReasonedRequest ∧ objectivesUnchanged ∧ validInabilityDemonstrated

/-- Section 31. Deeming after certification or authorization and prescribed adoption. -/
def deemedPlanCompliance (verified certificate authorization procedurallyAdopted : Prop) : Prop :=
  verified ∧ (certificate ∨ authorization) ∧ procedurallyAdopted

/-- Section 31.1. Discretionary order to amend or revise when statutory need is found. -/
def ministerMayOrderReview (verified statutoryNeedFound : Prop) : Prop :=
  verified ∧ statutoryNeedFound

/-- Section 31.2. Eligibility and prior ministerial action bar. -/
def arbitrationApplicationAvailable (verified eligibleParties disagreementPreventsOptimumObjectives priorMunicipalAffairsExercise : Prop) : Prop :=
  verified ∧ eligibleParties ∧ disagreementPreventsOptimumObjectives ∧ ¬ priorMunicipalAffairsExercise

/-- Section 32. Authorized inspector, reasonable time and grounds for fire-hazard inspection. -/
def reportingInspectionAuthority (verified designatedInspector reasonableTime reasonableGroundsReportableHazard : Prop) : Prop :=
  verified ∧ designatedInspector ∧ reasonableTime ∧ reasonableGroundsReportableHazard

/-- Section 33. Exceptional assistance threshold and requester capacity. -/
def outsideAssistanceMayBeRequested (verified territorialConnection availableAndAgreedResourcesExceeded authorizedRequester : Prop) : Prop :=
  verified ∧ territorialConnection ∧ availableAndAgreedResourcesExceeded ∧ authorizedRequester

/-- Section 34. Municipal report information-level deferral. -/
def municipalReportInformationMayBeDisclosed (verified fireInMunicipality likelyToAffectInterestedProceedings finalJudgment : Prop) : Prop :=
  verified ∧ fireInMunicipality ∧ (likelyToAffectInterestedProceedings → finalJudgment)

/-- Section 35. Local three-month deadline and regional biennial reporting year. -/
def localActivityReportTimely (verified planImplementer adoptedByResolution sentToRegion : Prop) (monthsAfterFiscalYear : Nat) : Prop :=
  verified ∧ planImplementer ∧ adoptedByResolution ∧ sentToRegion ∧ monthsAfterFiscalYear ≤ 3

def regionalReportingFiscalYear (yearsAfterCommencementFiscalYear : Nat) : Prop :=
  2 ≤ yearsAfterCommencementFiscalYear ∧ yearsAfterCommencementFiscalYear % 2 = 0

/-- Section 36. Mandate for firefighting and rescue at fire. -/
def serviceInChargeOfFireResponse (verified serviceEstablishedByCompetentAuthority fireEvent : Prop) : Prop :=
  verified ∧ serviceEstablishedByCompetentAuthority ∧ fireEvent

/-- Section 37. Fire chief must be firefighter. -/
def fireChiefMeetsStatusRequirement (verified chiefIsFirefighter : Prop) : Prop :=
  verified ∧ chiefIsFirefighter

/-- Section 38. Government qualification authority. School validation is gated by separate commencement proof: second subsection carries 9999-01-01 in both editions. -/
def governmentMaySetQualifications (verified section53PracticeArea fireSafetyServiceFunctions : Prop) : Prop :=
  verified ∧ section53PracticeArea ∧ fireSafetyServiceFunctions

def trainingValidationDuty (verified validationSubsectionInForce trainingMeetsGovernmentConditions : Prop) : Prop :=
  verified ∧ validationSubsectionInForce ∧ trainingMeetsGovernmentConditions

/-- Section 39. First-arriving firefighter's interim statutory authority. -/
def interimIncidentDirection (verified firstArrivingFirefighter chiefOrDesigneeArrived : Prop) : Prop :=
  verified ∧ firstArrivingFirefighter ∧ ¬ chiefOrDesigneeArrived

/-- Section 40. Abstract first-paragraph legal authority. -/
def emergencyEntryAuthority (verified firefighterPerformingDuties affectedThreatenedOrAdjacent statutoryEmergencyPurpose : Prop) : Prop :=
  verified ∧ firefighterPerformingDuties ∧ affectedThreatenedOrAdjacent ∧ statutoryEmergencyPurpose

/-- Section 41. Common repute suffices for appointment and capacity at a section 40 event. -/
def reputeSuffices (verified section40Event commonRepute : Prop) : Prop :=
  verified ∧ section40Event ∧ commonRepute

/-- Section 42. Claim and award time limits. -/
def assistanceCompensationTimely (verified acceptedRequiredOrRequisitionedUnder40 claimFiled : Prop) (monthsFromEndToClaim monthsFromClaimToAward : Nat) : Prop :=
  verified ∧ acceptedRequiredOrRequisitionedUnder40 ∧ claimFiled ∧ monthsFromEndToClaim ≤ 12 ∧ monthsFromClaimToAward ≤ 3

/-- Section 43. Statutory duty subject to police restrictions. -/
def determinationDutyApplies (verified chiefOrQualifiedDesignee fireInServiceTerritory policeRestrictionBarsDetermination : Prop) : Prop :=
  verified ∧ chiefOrQualifiedDesignee ∧ fireInServiceTerritory ∧ ¬ policeRestrictionBarsDetermination

/-- Section 44. Authority and 24-hour window only. -/
def section44TimeAndAuthorityGate (verified chiefOrDesignee section43Purpose withinFollowing24Hours : Prop) : Prop :=
  verified ∧ chiefOrDesignee ∧ section43Purpose ∧ withinFollowing24Hours

/-- Section 45. Triggers immediate police referral before search. -/
def policeReferralRequired (verified death nonObviouslyAccidental indictableOffenceSuspectedOnGrounds policeSpecifiedCase : Prop) : Prop :=
  verified ∧ (death ∨ nonObviouslyAccidental ∨ indictableOffenceSuspectedOnGrounds ∨ policeSpecifiedCase)

/-- Section 46. Cross-reference to penal seizure rules with modifications. -/
def penalProcedureSeizureRulesApply (verified thingsSeizedUnder44 : Prop) : Prop :=
  verified ∧ thingsSeizedUnder44

/-- Section 47. Individual immunity and additional authority requirements. -/
def individualInterventionImmunity (verified serviceMemberOrExpresslyAcceptedOrRequiredHelper damageFromIntervention fire mandatoryPlanEmergencyOrDisaster intentionalOrGrossFault : Prop) : Prop :=
  verified ∧ serviceMemberOrExpresslyAcceptedOrRequiredHelper ∧ damageFromIntervention ∧ (fire ∨ mandatoryPlanEmergencyOrDisaster) ∧ ¬ intentionalOrGrossFault

def authorityImmunityGate (verified underlyingImmunity establishingOrRequestingAuthority adoptedRequiredImplementationPlan implementedRelevantMeasures requiredAmendmentsAndRevisionsDone : Prop) : Prop :=
  verified ∧ underlyingImmunity ∧ establishingOrRequestingAuthority ∧ adoptedRequiredImplementationPlan ∧ implementedRelevantMeasures ∧ requiredAmendmentsAndRevisionsDone

/-- Section 48. Division-level assimilation of contracted service and its firefighters. -/
def contractedServiceHasDivisionStatus (verified contractingLocalRegionalOrBoard providesFireSafetyUnderContract : Prop) : Prop :=
  verified ∧ contractingLocalRegionalOrBoard ∧ providesFireSafetyUnderContract

/-- Section 49. Names the school established by the provision. -/
def schoolStatutoryName : String :=
  "École nationale des pompiers du Québec"

/-- Section 50. Own-name obligation rule. -/
def schoolOwnNameBindsOnlySchool (verified actsInOwnName : Prop) : Prop :=
  verified ∧ actsInOwnName

/-- Section 51. Government designation and Gazette publication. -/
def headOfficeRequirementsMet (verified governmentDeterminedLocation noticeOfLocationOrChangePublished : Prop) : Prop :=
  verified ∧ governmentDeterminedLocation ∧ noticeOfLocationOrChangePublished

/-- Section 52. School's mission beneficiary scope. -/
def schoolTrainingMissionApplies (verified quebec firefighterOrOtherMunicipalFireSafetyPersonnel : Prop) : Prop :=
  verified ∧ quebec ∧ firefighterOrOtherMunicipalFireSafetyPersonnel

/-- Section 53. Preparation and entitlement within statutory training areas. -/
def qualifyingTraining (verified preparesForSpecificActivity entitlesExercise statutoryFirefightingArea : Prop) : Prop :=
  verified ∧ preparesForSpecificActivity ∧ entitlesExercise ∧ statutoryFirefightingArea

/-- Section 54. Distinguishes basic training and firefighter advanced training. -/
def basicTrainingScope (verified providesRequiredSkillsAndKnowledge : Prop) : Prop :=
  verified ∧ providesRequiredSkillsAndKnowledge

def advancedTrainingScope (verified traineeIsFirefighter upgradesOrAcquiresParticularSkill : Prop) : Prop :=
  verified ∧ traineeIsFirefighter ∧ upgradesOrAcquiresParticularSkill

/-- Section 55. Education authorization branch, conditioned on prescribed credentials or equivalent. -/
def schoolBasicProgramAuthorizationMet (verified diplomaAttestationOrEquivalent authorizationByCompetentEducationMinister prescribedConditionsMet : Prop) : Prop :=
  verified ∧ (diplomaAttestationOrEquivalent → authorizationByCompetentEducationMinister ∧ prescribedConditionsMet)

/-- Section 56. Training mandate agreement and applicable validation standards. -/
def trainingMandateAgreementMet (verified eligiblePartner agreement applicableValidationStandardsSpecified : Prop) : Prop :=
  verified ∧ eligiblePartner ∧ agreement ∧ applicableValidationStandardsSpecified

/-- Section 57. School research publication and dissemination. -/
def trainingResearchPublicationDutyMet (verified qualifyingResearchOrStudy resultsPublished resultsDisseminated : Prop) : Prop :=
  verified ∧ qualifyingResearchOrStudy ∧ resultsPublished ∧ resultsDisseminated

/-- Section 58. International and other government agreements subject to applicable law. -/
def outsideExpertiseAgreementPermitted (verified eligibleGovernmentAgencyOrInternationalOrganization applicableLegislationSatisfied : Prop) : Prop :=
  verified ∧ eligibleGovernmentAgencyOrInternationalOrganization ∧ applicableLegislationSatisfied

/-- Section 59. Approval after board consultation and 15-day tabling from approval or session resumption, as applicable. -/
def guidelinesApprovalEffective (verified boardConsulted governmentApproved : Prop) : Prop :=
  verified ∧ boardConsulted ∧ governmentApproved

def guidelinesTablingTimely (verified statutoryStartEstablished : Prop) (daysFromApplicableStart : Nat) : Prop :=
  verified ∧ statutoryStartEstablished ∧ daysFromApplicableStart ≤ 15

/-- Section 60. By-law submission for Minister approval. -/
def schoolBylawSubmitted (verified trainingAndEquivalenceStandardsBylaw submittedForMinisterApproval : Prop) : Prop :=
  verified ∧ trainingAndEquivalenceStandardsBylaw ∧ submittedForMinisterApproval

/-- Section 61. School may provide accommodation to its students. -/
def schoolMayLodge (verified schoolStudent : Prop) : Prop :=
  verified ∧ schoolStudent

/-- Section 62. Thirteen government appointees including chair and director general. -/
def boardCompositionMet (verified allAppointedByGovernment chairIncluded directorGeneralIncluded : Prop) (members : Nat) : Prop :=
  verified ∧ allAppointedByGovernment ∧ chairIncluded ∧ directorGeneralIncluded ∧ members = 13

end QuebecLaw.FireSafety.Provisions001To067
