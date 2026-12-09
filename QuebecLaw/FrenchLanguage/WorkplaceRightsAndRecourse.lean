namespace QuebecLaw.FrenchLanguage

def section41OfferComplies (publishedInFrench : Bool) : Bool :=
  publishedInFrench

def section41WrittenContractComplies
    (adhesion draftedInFrench exclusivelyBoundByOtherLanguage examinedFrench expressWish : Bool) :
    Bool :=
  if adhesion then
    draftedInFrench && (!exclusivelyBoundByOtherLanguage || (examinedFrench && expressWish))
  else
    draftedInFrench || expressWish

def section41WrittenCommunicationComplies
    (inFrench individualWorkerRequestedOtherLanguage : Bool) : Bool :=
  inFrench || individualWorkerRequestedOtherLanguage

def section41EmploymentDocumentComplies
    (drawnUpInFrench alsoAvailableInOtherLanguage frenchTermsAtLeastAsFavourable : Bool) : Bool :=
  drawnUpInFrench && (!alsoAvailableInOtherLanguage || frenchTermsAtLeastAsFavourable)

def section42ParallelOffersComply
    (offerAlsoPublishedInOtherLanguage simultaneous sameNatureOfMeans proportionallyComparableAudience :
      Bool) : Bool :=
  !offerAlsoPublishedInOtherLanguage ||
    (simultaneous && sameNatureOfMeans && proportionallyComparableAudience)

def section43CollectiveAgreementComplies (agreementAndSchedulesDraftedInFrench : Bool) : Bool :=
  agreementAndSchedulesDraftedInFrench

def section43GroupAgreementComplies (draftedInFrench frenchAvailableAtConclusion : Bool) : Bool :=
  draftedInFrench || frenchAvailableAtConclusion

inductive ArbitrationAwardTranslation where
  | certifiedFrenchImmediatelyAttachedAtPartiesCostIfApplicable
  | certifiedEnglishAtRequestingPartyCost
  | noneRequired
  deriving DecidableEq

def section44AwardTranslation (coveredAward renderedInEnglish renderedInFrench partyRequestedEnglish :
    Bool) : ArbitrationAwardTranslation :=
  if coveredAward && renderedInEnglish then
    .certifiedFrenchImmediatelyAttachedAtPartiesCostIfApplicable
  else if coveredAward && renderedInFrench && partyRequestedEnglish then
    .certifiedEnglishAtRequestingPartyCost
  else
    .noneRequired

inductive WorkplaceSanctionGround where
  | frenchOnlyOrInsufficientOtherLanguage (soleReason : Bool)
  | demandedChapterRight
  | deterExerciseOfChapterRight
  | lacksOtherLanguageLevelUnnecessaryForDuties
  | francizationCommitteeOrSubcommitteeParticipation
  | influenceEndorsementOfSection138_1Document
  | goodFaithOfficeCommunicationOrRelatedInvestigationCooperation
  | other

def section45SanctionProhibited (sanctionAgainstStaffMember : Bool) (ground : WorkplaceSanctionGround) :
    Bool :=
  sanctionAgainstStaffMember &&
    match ground with
    | .frenchOnlyOrInsufficientOtherLanguage soleReason => soleReason
    | .other => false
    | _ => true

def section46_1DeemedInsufficientSteps
    (assessedActualNeeds checkedInsufficiencyOfExistingStaffSkills minimizedPositions : Bool) : Bool :=
  !(assessedActualNeeds && checkedInsufficiencyOfExistingStaffSkills && minimizedPositions)

def section46_1InterpretationPermitted (imposesUnreasonableReorganization : Bool) : Bool :=
  !imposesUnreasonableReorganization

def section46PositionRequirementProhibited
    (nonFrenchLanguageRequiredToKeepOrObtainPosition dutiesRequireKnowledge
      allReasonableAvoidanceMeasuresTaken : Bool) : Bool :=
  nonFrenchLanguageRequiredToKeepOrObtainPosition &&
    !(dutiesRequireKnowledge && allReasonableAvoidanceMeasuresTaken)

def section45PositionRequirementProhibitedPractice
    (nonFrenchLanguageRequiredToKeepOrObtainPosition demonstratedDutiesRequireKnowledge
      demonstratedAllReasonableAvoidanceMeasuresTaken : Bool) : Bool :=
  section46PositionRequirementProhibited nonFrenchLanguageRequiredToKeepOrObtainPosition
    demonstratedDutiesRequireKnowledge demonstratedAllReasonableAvoidanceMeasuresTaken

def section46OfferJustificationComplies
    (publishedOfferForPositionRequiringNonFrenchKnowledge explainsReasons : Bool) : Bool :=
  !publishedOfferForPositionRequiringNonFrenchKnowledge || explainsReasons

inductive WorkplaceDiscriminationGround where
  | noOrLittleCommandOfOtherLanguage
  | claimedAbilityToUseFrench
  | demandedChapterRight
  | other
  deriving DecidableEq

def section45_1DiscriminationOrHarassmentProhibited (employee discriminationOrHarassment : Bool)
    (ground : WorkplaceDiscriminationGround) : Bool :=
  employee && discriminationOrHarassment && decide (ground ≠ .other)

def section45_1EmployerMeasuresComply
    (reasonablePrevention coveredConductBroughtToAttention reasonableCessationSteps : Bool) : Bool :=
  reasonablePrevention && (!coveredConductBroughtToAttention || reasonableCessationSteps)

def section47CommissionComplaintAvailable
    (believesVictimOfSection45Or46Practice wishesToAssertRights contraryProvision : Bool)
    (daysAfterPractice : Nat) : Bool :=
  believesVictimOfSection45Or46Practice && wishesToAssertRights && !contraryProvision &&
    decide (daysAfterPractice ≤ 45)

def section47_1SettlementAppointmentPermitted
    (section47Complaint partiesAgree previouslyActedInMatterInAnotherCapacity : Bool) : Bool :=
  section47Complaint && partiesAgree && !previouslyActedInMatterInAnotherCapacity

def section47_1InformationConfidential (informationGatheredInSettlementRole : Bool) : Bool :=
  informationGatheredInSettlementRole

def section47_1CompulsionBarApplies
    (informationOrDocumentFromSettlementRole penalMatter courtFindsNecessaryForFullDefence : Bool) :
    Bool :=
  informationOrDocumentFromSettlementRole && !(penalMatter && courtFindsNecessaryForFullDefence)

def section47_1PublicAccessRightBarApplies (documentMadeOrObtainedInSettlementRole : Bool) : Bool :=
  documentMadeOrObtainedInSettlementRole

def section47_2ImmediateReferralRequired
    (commissionReceivedSection47Complaint settlementReached : Bool) : Bool :=
  commissionReceivedSection47Complaint && !settlementReached

def section47_2AdaptedLabourRemedyRulesApply
    (section47ComplaintReferredToTribunal : Bool) : Bool :=
  section47ComplaintReferredToTribunal

def section47_2ReinstatementBarApplies
    (section47ComplaintReferredToTribunal domesticWorker exclusiveCareDutiesInEmployersHome : Bool) :
    Bool :=
  section47ComplaintReferredToTribunal && (domesticWorker || exclusiveCareDutiesInEmployersHome)

def section47_3CommissionRepresentationPermitted
    (proceedingUnderSection45_46Or47Through47_5 workerMemberOfAssociation : Bool) : Bool :=
  proceedingUnderSection45_46Or47Through47_5 && !workerMemberOfAssociation

def section47_4CommissionComplaintAvailable
    (employeeBelievesVictimOfSection45_1Conduct wishesToAssertRights contraryProvision : Bool) :
    Bool :=
  employeeBelievesVictimOfSection45_1Conduct && wishesToAssertRights && !contraryProvision

def section47_4LabourStandardsProcedureApplies (section47_4Complaint : Bool) : Bool :=
  section47_4Complaint

def section47_5CommissionOmissionMayNotBeInvoked
    (complaintUnder47Or47_4 filedAtTribunalWithinApplicableTime : Bool) : Bool :=
  complaintUnder47Or47_4 && filedAtTribunalWithinApplicableTime

def section48FrenchDocumentAvailabilityComplies
    (coveredArticlesOrStatementsAvailableInOtherLanguage frenchVersionAtLeastAsAccessible : Bool) :
    Bool :=
  !coveredArticlesOrStatementsAvailableInOtherLanguage || frenchVersionAtLeastAsAccessible

def section49CommunicationsComply
    (coveredWrittenOrOralCommunication inFrench individualRequestedTheirLanguage
      inRequestingIndividualsLanguage : Bool) : Bool :=
  !coveredWrittenOrOralCommunication || inFrench ||
    (individualRequestedTheirLanguage && inRequestingIndividualsLanguage)

def section50Provisions41Through49DeemedIntegral (collectiveOrGroupAgreement : Bool) : Bool :=
  collectiveOrGroupAgreement

def section50AgreementRemedyRequired (workerCovered lawfulRemedyExistsForWorker : Bool) : Bool :=
  workerCovered && lawfulRemedyExistsForWorker

def section50PersonalArbitrationSubmissionPermitted
    (workerCovered lawfulArbitrationRouteExists associationRepresentsWorker
      associationFailedToSubmitGrievance : Bool) : Bool :=
  workerCovered && lawfulArbitrationRouteExists && associationRepresentsWorker &&
    associationFailedToSubmitGrievance

def section50_1FrenchPolicyAndCertificatesRequired
    (coveredGroupInsuranceOrAnnuity allParticipantsWorkersInEmploymentRelationship : Bool) : Bool :=
  coveredGroupInsuranceOrAnnuity && allParticipantsWorkersInEmploymentRelationship

def section50_1BothVersionsAvailableForExamAndCopy
    (coveredGroupContract allParticipantsWorkersInEmploymentRelationship
      policyAlsoDrawnUpInOtherLanguage : Bool) : Bool :=
  section50_1FrenchPolicyAndCertificatesRequired coveredGroupContract
    allParticipantsWorkersInEmploymentRelationship && policyAlsoDrawnUpInOtherLanguage

def section50_1WorkerMayInvokeEitherVersion
    (coveredGroupContract allParticipantsWorkersInEmploymentRelationship versionsDisagree : Bool) :
    Bool :=
  section50_1FrenchPolicyAndCertificatesRequired coveredGroupContract
    allParticipantsWorkersInEmploymentRelationship && versionsDisagree

def section50_2FrenchInformationAndServiceRequired
    (enterpriseOffersGoodsOrServicesToConsumersOrOtherPublic : Bool) : Bool :=
  enterpriseOffersGoodsOrServicesToConsumersOrOtherPublic

end QuebecLaw.FrenchLanguage
