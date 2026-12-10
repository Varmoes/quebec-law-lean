namespace QuebecLaw.FinancialDistribution.AuthorityMissionAndComplaintIntake

inductive SupervisedActor where
  | certificateHolder | firm | independentRepresentative | independentPartnership | distributor

def publicProtectionWithinMission (activityGovernedByAct : Prop) : Prop :=
  activityGovernedByAct

def missionIncludesComplianceOversight : SupervisedActor → Bool
  | .distributor => false
  | _ => true

def authorityMayRecommend (concernsFinancialProductsAndServicesDistribution : Prop) :
    Prop :=
  concernsFinancialProductsAndServicesDistribution

def ministerialAdviceRequired (ministerSubmittedQuestion questionWithinAuthorityJurisdiction :
    Prop) : Prop :=
  ministerSubmittedQuestion ∧ questionWithinAuthorityJurisdiction

def section186ComplaintIntakeRequired : SupervisedActor → Bool
  | .distributor => false
  | _ => true

def certificateComplaintNoticeCompliant (certificateHolderNotified
    attachedFirmOrIndependentPartnershipExists
    attachmentNotifiedOfFilingAndNature : Prop) : Prop :=
  certificateHolderNotified ∧
    (attachedFirmOrIndependentPartnershipExists → attachmentNotifiedOfFilingAndNature)

inductive DistributorComplaintKind where
  | penal | civil

def distributorComplaintIntakeRequired (complaintAgainstDistributor : Prop) : Prop :=
  complaintAgainstDistributor

inductive DistributorComplaintAction where
  | investigate | examine
  deriving DecidableEq

def requiredDistributorComplaintAction : DistributorComplaintKind → DistributorComplaintAction
  | .penal => .investigate
  | .civil => .examine

def distributorComplaintProceedingsRequired (penalComplaint
    authorityConsidersEvidenceOfOffenceSufficient : Prop) : Prop :=
  penalComplaint ∧ authorityConsidersEvidenceOfOffenceSufficient

def civilComplaintMayBeForwarded (civilComplaint : Prop) : Prop := civilComplaint

def distributorComplaintPeriodicReportCompliant (typesOfCivilComplaintsStated
    publishedInAuthorityBulletin : Prop) : Prop :=
  typesOfCivilComplaintsStated ∧ publishedInAuthorityBulletin

end QuebecLaw.FinancialDistribution.AuthorityMissionAndComplaintIntake
