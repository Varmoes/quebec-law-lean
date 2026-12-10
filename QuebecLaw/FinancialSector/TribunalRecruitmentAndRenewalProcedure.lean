namespace QuebecLaw.FinancialSector.TribunalRecruitmentAndRenewalProcedure

/-- Sections 16 and 28. Tie and majority are supplied from the committee's valid vote. -/
def motionPasses (majorityFor tie chairCastingVoteFor : Bool) : Bool :=
  majorityFor || (tie && chairCastingVoteFor)

structure SelectionReport where
  daysSinceAssociateSecretaryGeneralRequest : Nat
  diligent : Bool
  namesEligibleUnselectedCandidates : Bool
  identifiesQualifiedCandidatesProfessionsAndContacts : Bool
  includesInformationCommitteeConsidersAppropriate : Bool
  sentToMinister : Bool
  sentToAssociateSecretaryGeneral : Bool
  presidentSitsOnCommittee : Bool
  sentToPresident : Bool

def selectionReportSufficient17 (f : SelectionReport) : Bool :=
  f.daysSinceAssociateSecretaryGeneralRequest <= 30 && f.diligent &&
    f.namesEligibleUnselectedCandidates &&
    f.identifiesQualifiedCandidatesProfessionsAndContacts &&
    f.includesInformationCommitteeConsidersAppropriate && f.sentToMinister &&
    f.sentToAssociateSecretaryGeneral && (f.presidentSitsOnCommittee || f.sentToPresident)

def selectionTargetMet18 (qualified vacancies : Nat) (targetNotAchievable : Bool) : Bool :=
  2 * vacancies <= qualified || targetNotAchievable

def reportDissentAvailable19 (committeeMember wholeOrPartOfReport : Bool) : Bool :=
  committeeMember && wholeOrPartOfReport

def candidateNoticeSufficient20 (sentByAssociateSecretaryGeneral written
    statesQualificationOutcome : Bool) : Bool :=
  sentByAssociateSecretaryGeneral && written && statesQualificationOutcome

def qualificationValidityYears21 : Nat := 3

def removalRequired21 (qualificationExpired appointed died requestedRemoval : Bool) : Bool :=
  qualificationExpired || appointed || died || requestedRemoval

def vacancyListTransmissionRequired22 (associateSecretaryGeneralNotifiedOfVacancy : Bool) :
    Bool :=
  associateSecretaryGeneralNotifiedOfVacancy

def recommendationCandidateEligible23 (declaredQualifiedForTribunalAppointment : Bool) : Bool :=
  declaredQualifiedForTribunalAppointment

def renewedRecruitmentRequired24 (ministerConsidersNoRecommendationPossibleInTribunalInterest
    qualifiedCandidateListConsidered : Bool) : Bool :=
  ministerConsidersNoRecommendationPossibleInTribunalInterest && qualifiedCandidateListConsidered

def renewalRequestSufficient25 (withinTwelveMonthsBeforeExpiry requestsSection4Items7And8
    requestsWrittenVerificationAndApplicableConsultationConsent : Bool) : Bool :=
  withinTwelveMonthsBeforeExpiry && requestsSection4Items7And8 &&
    requestsWrittenVerificationAndApplicableConsultationConsent

def renewalCommitteeSufficient26 (establishedAndChairDesignatedByAssociateSecretaryGeneral
    legalCommunityRepresentative retiredAdministrativeAdjudicator
    universityRepresentativeFromProfessionalOrder noExcludedAffiliationOrRepresentation
    sections6To9Observed : Bool) : Bool :=
  establishedAndChairDesignatedByAssociateSecretaryGeneral && legalCommunityRepresentative &&
    retiredAdministrativeAdjudicator && universityRepresentativeFromProfessionalOrder &&
    noExcludedAffiliationOrRepresentation && sections6To9Observed

def renewalExaminationSufficient27 (section15CriteriaChecked annualEvaluationsConsidered
    tribunalNeedsConsidered : Bool) : Bool :=
  section15CriteriaChecked && annualEvaluationsConsidered && tribunalNeedsConsidered

def renewalRecommendationTransmitted28 (sentToAssociateSecretaryGeneral sentToMinister : Bool) :
    Bool :=
  sentToAssociateSecretaryGeneral && sentToMinister

def nonRenewalNoticeAuthority29 (associateSecretaryGeneral : Bool) : Bool :=
  associateSecretaryGeneral

inductive ConfidentialItem30 where
  | candidateName
  | selectionReport
  | renewalRecommendation
  | qualificationRegister
  | qualifiedCandidateList
  | committeeConsultationOrDecisionMaterial
  | other
  deriving DecidableEq

def confidentialUnder30 (item : ConfidentialItem30) : Bool :=
  item != .other

inductive GazetteEdition where
  | french
  | english

/-- The original English Gazette prints an express exception for a non-renewed member. -/
def expressConsultationException30 (edition : GazetteEdition) (memberNotRenewed
    theirOwnRenewalRecommendation : Bool) : Bool :=
  match edition with
  | .english => memberNotRenewed && theirOwnRenewalRecommendation
  | .french => false

def originalCommencementDate31 : Nat := 20221215

end QuebecLaw.FinancialSector.TribunalRecruitmentAndRenewalProcedure
