namespace QuebecLaw.FinancialSector.AuthoritySuccessionAndEmployment

/-- The five predecessor entities in sections 707–716. -/
inductive Predecessor where
  | financialServicesBureau | financialServicesIndemnityFund | securitiesCommission
  | depositInsuranceBoard | inspectorGeneral

/-- Sections 707–710. The Inspector General branch is limited to duties and powers
under Schedule 1 enactments as they read on January 31, 2004. -/
def succeedsToRightsAndObligations (predecessor : Predecessor)
    (withinInspectorScheduleOneScope : Prop) : Prop :=
  match predecessor with
  | .inspectorGeneral => withinInspectorScheduleOneScope
  | _ => True

/-- Section 711. Documents of the Inspector General use the separate section 712 route. -/
def documentationTransfersAutomatically : Predecessor → Bool
  | .inspectorGeneral => false
  | _ => true

def discretionaryInspectorTransfer (heldOn20040131 neededForScheduleOneDuties
    withinGovernmentExtentAndConditions : Prop) : Prop :=
  heldOn20040131 ∧ neededForScheduleOneDuties ∧ withinGovernmentExtentAndConditions

/-- Sections 713–714 concern matters commenced by a predecessor. -/
def matterContinuedByAuthority (predecessor : Predecessor)
    (predecessorCommencedMatter withinInspectorScheduleOneScope : Prop) : Prop :=
  predecessorCommencedMatter ∧
    succeedsToRightsAndObligations predecessor withinInspectorScheduleOneScope

/-- Sections 715–716 substitute the Authority without continuance of suit. -/
def authorityBecomesParty (predecessor : Predecessor)
    (predecessorWasParty withinInspectorScheduleOneScope : Prop) : Prop :=
  predecessorWasParty ∧
    succeedsToRightsAndObligations predecessor withinInspectorScheduleOneScope

/-- Sections 717–718 move the May 8, 2002 workforce without other formalities. -/
def automaticMay2002Employment (predecessor : Predecessor) (inOfficeOn20020508 : Prop) :
    Prop :=
  match predecessor with
  | .financialServicesBureau | .financialServicesIndemnityFund | .securitiesCommission =>
      inOfficeOn20020508
  | _ => False

def transitionAssignmentApplies (predecessor : Predecessor)
    (inOfficeOn20020508 assignedByTransitionBureau collectiveAgreementRespected : Prop) : Prop :=
  automaticMay2002Employment predecessor inOfficeOn20020508 ∧ assignedByTransitionBureau ∧
    (match predecessor with
     | .securitiesCommission => collectiveAgreementRespected
     | _ => True)

def treasuryDecisionTimely (decisionDate : Nat) : Prop := decisionDate < 20060201

/-- Section 719 models the route subject to applicable employment conditions. -/
def depositBoardTransfer (inOfficeOn20040131 employmentConditionsMet : Prop)
    (decisionDate : Nat) : Prop :=
  inOfficeOn20040131 ∧ employmentConditionsMet ∧ treasuryDecisionTimely decisionDate

/-- Section 720 first paragraph. The department classification excludes designated
real-estate brokerage staff. -/
def designatedInspectorTransfer (inOfficeOn20040131 withinDesignatedDepartments
    realEstateBrokerageException employmentConditionsMet : Prop) (decisionDate : Nat) : Prop :=
  inOfficeOn20040131 ∧ withinDesignatedDepartments ∧ ¬ realEstateBrokerageException ∧
    employmentConditionsMet ∧ treasuryDecisionTimely decisionDate

def otherInspectorTransferToAuthority (otherInspectorEmployeeInOfficeOn20040131 consent :
    Prop) (decisionDate : Nat) : Prop :=
  otherInspectorEmployeeInOfficeOn20040131 ∧ consent ∧ treasuryDecisionTimely decisionDate

def otherInspectorTransferToRegistrar (otherInspectorEmployeeInOfficeOn20040131 consent
    timelyTreasuryDecision : Prop) : Prop :=
  otherInspectorEmployeeInOfficeOn20040131 ∧ ¬ (consent ∧ timelyTreasuryDecision)

/-- Section 721 leaves Public Service Act requirements classified. -/
def publicServiceRouteAvailable (transferredUnder719Or720 permanentAtTransfer
    assignedToInspectorOrDepositBoard publicServiceActRequirementsMet : Prop) : Prop :=
  transferredUnder719Or720 ∧ permanentAtTransfer ∧ assignedToInspectorOrDepositBoard ∧
    publicServiceActRequirementsMet

/-- Section 722 distinguishes transfer in accordance with the assessment from
promotion that accounts for the statutory criteria. -/
def classificationAssessmentRequestAvailable (section721Employee appliesForTransferOrPromotion :
    Prop) : Prop :=
  section721Employee ∧ appliesForTransferOrPromotion

def classificationAssessmentCompliant (priorClassification authorityExperience
    educationOrTraining : Prop) : Prop :=
  priorClassification ∧ authorityExperience ∧ educationOrTraining

def resultingClassificationCompliant (transfer : Bool)
    (followsAssessment accountsForCriteria : Prop) : Prop :=
  if transfer then followsAssessment else accountsForCriteria

def reserveEntitlement (section721Employee activityDiscontinuedOrShortageOfWork : Prop) :
    Prop :=
  section721Employee ∧ activityDiscontinuedOrShortageOfWork

def temporaryAuthorityAssignmentRequired (refusesUnder719Or720FirstParagraph
    placedOnReserveUnder723 hasSection100Placement : Prop) : Prop :=
  (refusesUnder719Or720FirstParagraph ∨ placedOnReserveUnder723) ∧ ¬ hasSection100Placement

/-- Section 725 preserves the listed historical protections with necessary adaptations. -/
def continuedSecuritiesEmployeeRule (commissionEmployeeTransferred : Bool)
    (sectionNumber : Nat) : Bool :=
  commissionEmployeeTransferred && decide (16 ≤ sectionNumber ∧ sectionNumber ≤ 21)

def soleEstablishmentReasonDismissalBar (qualifyingTransferredEmployee
    establishmentSoleReason : Prop) (dismissalOrLayoffDate : Nat) : Prop :=
  qualifyingTransferredEmployee ∧ establishmentSoleReason ∧ dismissalOrLayoffDate < 20060201

end QuebecLaw.FinancialSector.AuthoritySuccessionAndEmployment
