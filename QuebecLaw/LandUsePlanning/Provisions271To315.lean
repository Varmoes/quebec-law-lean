namespace QuebecLaw.LandUsePlanning.Provisions271To315

/-- Section 79.19.20. Ministerial request based on new government directions or public safety. -/
def MinisterialRegionalBylawAmendmentRequestAvailable
    (bylawUnder79Point2 warrantedConsistencyWithNewDirections warrantedPublicSafetyImprovement : Prop) : Prop :=
  bylawUnder79Point2 ∧ (warrantedConsistencyWithNewDirections ∨ warrantedPublicSafetyImprovement)

/-- Section 79.19.21. Ministerial request on inadequate protection in local context. -/
def EnvironmentalMinisterAmendmentRequestAvailable
    (bylawUnder79Point2Or79Point3 localFeaturesConsidered insufficientWaterAndWetlandProtection : Prop) : Prop :=
  bylawUnder79Point2Or79Point3 ∧ localFeaturesConsidered ∧ insufficientWaterAndWetlandProtection

/-- Section 79.19.22. Specified paragraphs of section 53.12 apply by adaptation. -/
def AdaptedMinisterialRequestProcedureApplies
    (requestUnder79Point19Point20Or21 : Prop) : Prop :=
  requestUnder79Point19Point20Or21

/-- Section 79.19.23. Excludes qualifying by-law limited to requested compliance amendments. -/
def LimitedAmendmentExcludedFromSubdivisionTwo
    (requestForPublicSafetyOrWaterProtection amendmentsOnlyAsNecessaryToComply : Prop) : Prop :=
  requestForPublicSafetyOrWaterProtection ∧ amendmentsOnlyAsNecessaryToComply

/-- Section 80.1. May adopt complementary participation policy promoting statutory objectives. -/
def MunicipalParticipationPolicyEligible
    (localMunicipality complementsAct promotesInformationConsultationAndParticipation : Prop) : Prop :=
  localMunicipality ∧ complementsAct ∧ promotesInformationConsultationAndParticipation

/-- Section 80.2. Compliant policy exempts eligible instruments from referendum except existing processes. -/
def ParticipationPolicyReferendumExceptionApplies
    (instrumentUnderAct adoptedByMunicipalCouncil participationPolicyRegulationCompliant processAlreadyUnderWayWhenPolicyCommenced : Prop) : Prop :=
  instrumentUnderAct ∧ adoptedByMunicipalCouncil ∧ participationPolicyRegulationCompliant ∧ ¬ processAlreadyUnderWayWhenPolicyCommenced

/-- Section 80.3. Regulatory duty for public participation and policy contents. -/
def ParticipationRequirementsRegulated
    (ministerPrescribedPublicParticipationAndPolicyRequirements : Prop) : Prop :=
  ministerPrescribedPublicParticipationAndPolicyRequirements

/-- Section 80.4. By-law and adapted statutory procedure for policy changes. -/
def ParticipationPolicyBylawDutySatisfied
    (adoptingAmendingOrRepealingPolicy bylawUsed applicableProcedureSatisfied : Prop) : Prop :=
  adoptingAmendingOrRepealingPolicy → bylawUsed ∧ applicableProcedureSatisfied

/-- Section 80.5. Permanent publication on appropriate website. -/
def ParticipationPolicyPublicationSatisfied
    (municipalityHasWebsite permanentlyOnMunicipalitySite permanentlyOnContainingRCMSite : Prop) : Prop :=
  (municipalityHasWebsite → permanentlyOnMunicipalitySite) ∧ (¬ municipalityHasWebsite → permanentlyOnContainingRCMSite)

/-- Section 81. Prohibits repeal of in-force municipal program. -/
def PlanningProgramRepealProhibited
    (municipalPlanningProgramInForce : Prop) : Prop :=
  municipalPlanningProgramInForce

/-- Section 83. Sustainable development planning, coordination and policy contents. -/
def CorePlanningProgramRequirementsSatisfied
    (setsSustainablePlanningAndDevelopment harmonizesWithRCMPlan setsDirectionsObjectivesTargetsAndMeasures : Prop) : Prop :=
  setsSustainablePlanningAndDevelopment ∧ harmonizesWithRCMPlan ∧ setsDirectionsObjectivesTargetsAndMeasures

/-- Section 84. May include special planning program for part of territory. -/
def SpecialPlanningProgramAvailable
    (partOfMunicipalTerritory includedWithinPlanningProgram : Prop) : Prop :=
  partOfMunicipalTerritory ∧ includedWithinPlanningProgram

/-- Section 85. Implementation of acquisition program after conforming by-laws take effect. -/
def MunicipalAcquisitionProgramImplementationAvailable
    (programAdoptedByBylaw acquisitionServesSpecialProgramPurpose conformingPlanningBylawsInForce : Prop) : Prop :=
  programAdoptedByBylaw ∧ acquisitionServesSpecialProgramPurpose ∧ conformingPlanningBylawsInForce

/-- Section 86. Authority to acquire even outside an acquisition program for eligible project. -/
def MunicipalAcquisitionOutsideProgramAvailable
    (conformingProject intendedAlienationOrLeaseToPersonRequiringProperty : Prop) : Prop :=
  conformingProject ∧ intendedAlienationOrLeaseToPersonRequiringProperty

/-- Section 87. French archive only. Revitalization by-law gate for designated territory where planning program contains that objective. -/
def FrenchArchiveRevitalizationProgramAvailable
    (verifiedApplicableVersion municipalBylaw urbanPlanContainsRevitalizationObjective coveredTerritory : Prop) : Prop :=
  verifiedApplicableVersion ∧ municipalBylaw ∧ urbanPlanContainsRevitalizationObjective ∧ coveredTerritory

/-- Section 88. Preliminary proposal by resolution and presented as alternatives. -/
def PreliminaryPlanningProposalAdoptionSatisfied
    (councilResolution presentedAsAlternatives : Prop) : Prop :=
  councilResolution ∧ presentedAsAlternatives

/-- Section 89. Referral to regional council for opinion. -/
def PreliminaryProposalReferralSatisfied
    (proposalPrepared submittedToRCMCouncilForOpinion : Prop) : Prop :=
  proposalPrepared → submittedToRCMCouncilForOpinion

/-- Section 90. Public meeting, eligible chair and arrangements. -/
def PreliminaryProposalMeetingDutySatisfied
    (publicMeetingHeld mayorOrDesignatedCouncilMemberPresides arrangementsFixedByCouncilOrDelegate : Prop) : Prop :=
  publicMeetingHeld ∧ mayorOrDesignatedCouncilMemberPresides ∧ arrangementsFixedByCouncilOrDelegate

/-- Section 91. Adjacency distribution of proposal and meeting notice. -/
def PreliminaryProposalNeighbourNoticeSatisfied
    (proposalAndMeetingNoticeSentToAdjacentMunicipalities : Prop) : Prop :=
  proposalAndMeetingNoticeSentToAdjacentMunicipalities

/-- Section 92. Fifteen clear days minimum for newspaper notice. -/
def PreliminaryMeetingPublicationTimely
    (noticePublishedInLocalNewspaper : Prop) (clearDaysBeforeMeeting : Nat) : Prop :=
  noticePublishedInLocalNewspaper ∧ 15 ≤ clearDaysBeforeMeeting

/-- Section 93. Chair explains proposal and hears willing persons and bodies. -/
def PreliminaryMeetingParticipationSatisfied
    (chairExplainedProposal everyPersonAndBodyWishingToBeHeardHeard : Prop) : Prop :=
  chairExplainedProposal ∧ everyPersonAndBodyWishingToBeHeardHeard

/-- Section 94. Municipality accounts for applicable proposal, opinion, consultation and other facts. -/
def PlanningProgramRelevantInputsConsidered
    (applicablePreliminaryProposalRegionalOpinionConsultationAndRelevantFactsConsidered : Prop) : Prop :=
  applicablePreliminaryProposalRegionalOpinionConsultationAndRelevantFactsConsidered

/-- Section 95. Pre-adoption consultation even if preliminary proposal consulted. -/
def PreAdoptionPlanningConsultationSatisfied
    (consultedBeforeAdoption consideredProgramComponentsAndConsequences : Prop) : Prop :=
  consultedBeforeAdoption ∧ consideredProgramComponentsAndConsequences

/-- Section 96. Alternative distribution and accompanying notice fifteen clear days before meeting. -/
def ProgramAbstractBeforeMeetingSatisfied
    (abstractDistributedToEveryCivicAddress abstractPublishedInLocalNewspaper requiredNoticeAccompanies : Prop) (clearDaysBeforeMeeting : Nat) : Prop :=
  (abstractDistributedToEveryCivicAddress ∨ abstractPublishedInLocalNewspaper) ∧ requiredNoticeAccompanies ∧ 15 ≤ clearDaysBeforeMeeting

/-- Section 97. Affirmative majority of all council members by by-law. -/
def PlanningProgramBylawVoteSatisfied
    (adoptedByBylaw : Prop) (members votesInFavour : Nat) : Prop :=
  adoptedByBylaw ∧ votesInFavour ≤ members ∧ members < 2 * votesInFavour

/-- Section 98. Certification branch or publication and later-date branch. -/
def PlanningProgramCommencementDateSatisfied
    (usesCertificate : Bool) (certificateDate publicationDate effectiveDate : Nat) (laterBylawDate : Option Nat) : Prop :=
  if usesCertificate then effectiveDate = certificateDate else effectiveDate = laterBylawDate.getD publicationDate ∧ publicationDate ≤ effectiveDate

/-- Section 99. Send both program and commencement notice to statutory recipients. -/
def EffectiveProgramNeighbourNoticeSatisfied
    (copyAndCommencementDateNoticeSentToNeighboursAndRCMCouncil : Prop) : Prop :=
  copyAndCommencementDateNoticeSentToNeighboursAndRCMCouncil

/-- Section 100. Ninety-day distribution or publication with commencement and inspection notices. -/
def ProgramPostCommencementPublicationSatisfied
    (deliveredToAllCivicAddresses publishedInLocalNewspaper noticeOfCommencementAndInspectionIncluded : Prop) (daysAfterCommencement : Nat) : Prop :=
  (deliveredToAllCivicAddresses ∨ publishedInLocalNewspaper) ∧ noticeOfCommencementAndInspectionIncluded ∧ daysAfterCommencement ≤ 90

/-- Section 101. Program imposes no timetable or terms for implementing public services or infrastructure. -/
def MunicipalProgramDoesNotMandateInfrastructureSchedule
    (municipalPlanningProgram : Prop) : Prop :=
  municipalPlanningProgram

/-- Section 102. One-hundred-eighty-day implementation duty for prescribed by-laws and copies. -/
def ImplementingBylawDutySatisfied
    (adoptedOrUpdatedApplicableConformingBylaws copiesSentToRCM : Prop) (daysAfterTrigger : Nat) : Prop :=
  adoptedOrUpdatedApplicableConformingBylaws ∧ copiesSentToRCM ∧ daysAfterTrigger ≤ 180

end QuebecLaw.LandUsePlanning.Provisions271To315
