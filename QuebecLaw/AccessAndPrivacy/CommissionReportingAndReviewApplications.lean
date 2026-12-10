namespace QuebecLaw.AccessAndPrivacy.CommissionReportingAndReviewApplications

inductive RecommendationResponse133 where
  | notifyGovernment
  | specialReportToNationalAssembly
  | includeInAnnualReport
  | informPublic

def recommendationResponseAvailable133 (recommendationMadeToPublicBody
    reasonableTimeElapsed commissionFindsAppropriateMeasuresMissing commissionDeemsExpedient :
    Bool) : RecommendationResponse133 → Bool
  | .notifyGovernment =>
    recommendationMadeToPublicBody && reasonableTimeElapsed &&
      commissionFindsAppropriateMeasuresMissing
  | _ =>
    recommendationMadeToPublicBody && reasonableTimeElapsed &&
      commissionFindsAppropriateMeasuresMissing && commissionDeemsExpedient

def designatedCommitteeStudyTimely134 (daysSinceTabling : Nat) : Bool :=
  daysSinceTabling <= 60

inductive CommissionRole134_1 where
  | chair
  | viceChairResponsibleForAdjudicativeDivision
  | memberAssignedToAdjudicativeDivision
  | other
  deriving DecidableEq

def adjudicativeAuthority134_1 (role : CommissionRole134_1) : Bool :=
  role != .other

inductive ApplicationKind134_2 where
  | accessActReview
  | healthAndSocialServicesInformationReview
  | privateSectorPrivacyDisagreement
  | other
  deriving DecidableEq

def exclusiveCommissionJurisdiction134_2 (application : ApplicationKind134_2) : Bool :=
  application != .other

inductive InquiryAuthority134_3 where
  | commissionerPowerOtherThanImprisonment
  | commissionerImmunity
  | powerToOrderImprisonment
  deriving DecidableEq

def adjudicativeInquiryAuthority134_3 (commissionOrMember exercisingDivisionFunctions : Bool)
    (requested : InquiryAuthority134_3) : Bool :=
  commissionOrMember && exercisingDivisionFunctions && requested != .powerToOrderImprisonment

def partyProcedureSufficient134_4 (actionsProportionate pleadingsProportionate
    proofProportionate : Bool) : Bool :=
  actionsProportionate && pleadingsProportionate && proofProportionate

def commissionProcedureSufficient134_4 (managementProportionate orderedOrAuthorizedActsProportionate
    properAdministrationOfJusticeConsidered : Bool) : Bool :=
  managementProportionate && orderedOrAuthorizedActsProportionate &&
    properAdministrationOfJusticeConsidered

inductive RequesterReviewGround135 where
  | denialWholeOrPart (underlyingRequestWritten : Bool)
  | processingTime
  | modeOfAccess
  | applicationOfSection9
  | fee
  | other

inductive ArchiveText135 where
  | french
  | english

/-- The French first paragraph specifies a written request. The English first paragraph does
not explicitly qualify the request as written. These are separate readings of this paragraph. -/
def listedRequesterReviewGround135 (edition : ArchiveText135) (ground : RequesterReviewGround135) :
    Bool :=
  match ground with
  | .denialWholeOrPart written =>
    match edition with
    | .french => written
    | .english => true
  | .other => false
  | _ => true

def reviewDeadlineSatisfied135 (daysSinceDecisionOrApplicableResponseDeadline : Nat)
    (commissionRelievedDefault : Bool) : Bool :=
  daysSinceDecisionOrApplicableResponseDeadline <= 30 || commissionRelievedDefault

def thirdPartyReviewAvailable136 (observationsUnder49 decisionGrantsAccessWholeOrPart : Bool)
    (daysSinceNoticeTransmitted : Nat) : Bool :=
  observationsUnder49 && decisionGrantsAccessWholeOrPart && daysSinceNoticeTransmitted <= 15

def accessDecisionSuspended136 (thirdPartyReviewAppliedFor firstParagraph41_1Exception
    commissionDecisionExecutory : Bool) : Bool :=
  thirdPartyReviewAppliedFor && !firstParagraph41_1Exception && !commissionDecisionExecutory

def reviewApplicationFormSufficient137 (written : Bool) : Bool :=
  written

def reviewNoticesSufficient137 (publicBodyNotified concernsRefusalOfThirdPartyInformation
    thirdPartyNotified : Bool) : Bool :=
  publicBodyNotified && (!concernsRefusalOfThirdPartyInformation || thirdPartyNotified)

def alternativeThirdPartyReviewNoticeAvailable137 (reasonableMeansUsed
    sendingWrittenNoticeDidNotSucceed : Bool) : Bool :=
  reasonableMeansUsed && sendingWrittenNoticeDidNotSucceed

def collectiveReviewNoticeComplete137 (requiredPublicationStatuses : List Bool) : Bool :=
  !requiredPublicationStatuses.isEmpty && requiredPublicationStatuses.all id

end QuebecLaw.AccessAndPrivacy.CommissionReportingAndReviewApplications
