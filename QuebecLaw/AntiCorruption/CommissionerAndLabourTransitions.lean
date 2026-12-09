namespace QuebecLaw.AntiCorruption.CommissionerAndLabourTransitions

/-- Section 66: the incumbent continues under the same conditions and for the remaining term. -/
def commissionerTermContinues (incumbentOn20110612 : Prop) : Prop :=
  incumbentOn20110612

def continuationMatchesExistingAppointment (sameConditions unexpiredDurationOnly : Prop) : Prop :=
  sameConditions ∧ unexpiredDurationOnly

inductive DesignatedGroup where
  | auditTeam | investigationUnit

/-- Section 67: the Order in Council designation is recognized for either listed group. -/
def deemedGovernmentDesignation (_group : DesignatedGroup) (designatedByOrder114_2011 : Prop) :
    Prop := designatedByOrder114_2011

inductive CCQEmployeeGroup where
  | referredToInHistoricalSection85 | outsideHistoricalSection85
  deriving DecidableEq

/-- Section 68: historical section 85 is read as of 1 September 2011. -/
def section68ContinuedRepresentation (group : CCQEmployeeGroup)
    (associationRepresentedAllOn20110831 permittedByLabourCodeRights : Prop) : Prop :=
  group = .outsideHistoricalSection85 ∧ associationRepresentedAllOn20110831 ∧
    permittedByLabourCodeRights

def section68AgreementContinues (group : CCQEmployeeGroup)
    (agreementApplicableOn20110831 agreementReplaced : Prop) : Prop :=
  group = .outsideHistoricalSection85 ∧ agreementApplicableOn20110831 ∧ ¬agreementReplaced

inductive RepresentationPurpose where
  | concludeCollectiveAgreement | other
  deriving DecidableEq

/-- Section 69(1): temporary representation of section 85 staff excludes concluding an agreement. -/
def section69RepresentationGranted (group : CCQEmployeeGroup) (purpose : RepresentationPurpose)
    (associationRepresentedAllOn20110831 : Prop) : Prop :=
  group = .referredToInHistoricalSection85 ∧ purpose = .other ∧ associationRepresentedAllOn20110831

inductive Section69CessationReading where
  | french | english

/-- Section 69(2): preserve the different employee groups named by the two archived versions. -/
def section69CessationGroup : Section69CessationReading → CCQEmployeeGroup
  | .french => .referredToInHistoricalSection85
  | .english => .outsideHistoricalSection85

def section69RepresentationCeases (reading : Section69CessationReading) (group : CCQEmployeeGroup)
    (successorCertifiedForGroup march2012CutoffReachedWithoutSuccessor : Prop) : Prop :=
  group = section69CessationGroup reading ∧
    (successorCertifiedForGroup ∨ march2012CutoffReachedWithoutSuccessor)

def section69RepresentationContinues (reading : Section69CessationReading) (group : CCQEmployeeGroup)
    (purpose : RepresentationPurpose) (associationRepresentedAllOn20110831 successorCertifiedForGroup
    march2012CutoffReachedWithoutSuccessor : Prop) : Prop :=
  section69RepresentationGranted group purpose associationRepresentedAllOn20110831 ∧
    ¬section69RepresentationCeases reading group successorCertifiedForGroup
      march2012CutoffReachedWithoutSuccessor

/-- Section 70: for section 85 staff, replacement and absence of certification at the cutoff are separate. -/
def section70AgreementContinues (group : CCQEmployeeGroup)
    (agreementApplicableOn20110831 replacedByAgreementWithNewCertifiedAssociation
    march2012CutoffReachedWithoutCertification : Prop) : Prop :=
  group = .referredToInHistoricalSection85 ∧ agreementApplicableOn20110831 ∧
    ¬replacedByAgreementWithNewCertifiedAssociation ∧ ¬march2012CutoffReachedWithoutCertification

/-- Section 71: transfer excludes rights and obligations toward the predecessor's affiliate organization. -/
def successorAcquiresRightsAndObligations (certifiedForHistoricalSection85Group
    predecessorRepresentedThatGroupOn20110831 appliesToRelevantRightOrObligation
    towardOrganizationWithWhichPredecessorAffiliated : Prop) : Prop :=
  certifiedForHistoricalSection85Group ∧ predecessorRepresentedThatGroupOn20110831 ∧
    appliesToRelevantRightOrObligation ∧ ¬towardOrganizationWithWhichPredecessorAffiliated

/-- Exact proportion without imposing a currency unit or rounding rule. -/
def proportionateAssetTransfer (totalAssets employeesPreviouslyRepresented employeesNoLongerRepresented
    transferredAssets : Nat) : Prop :=
  0 < employeesPreviouslyRepresented ∧
    employeesNoLongerRepresented ≤ employeesPreviouslyRepresented ∧
    transferredAssets * employeesPreviouslyRepresented = totalAssets * employeesNoLongerRepresented

/-- Section 72: the Tribunal resolves transition difficulties and may warrant extension. -/
def mayResolveTransitionDifficulty (applicationToTribunal : Prop) (sectionNumber : Nat) : Prop :=
  applicationToTribunal ∧ 68 ≤ sectionNumber ∧ sectionNumber ≤ 71

def mayExtendTransitionTimeLimit (applicationToTribunal circumstancesWarrant : Prop)
    (sectionNumber : Nat) : Prop :=
  applicationToTribunal ∧ circumstancesWarrant ∧ (sectionNumber = 69 ∨ sectionNumber = 70)

inductive TribunalRuleSubject where
  | tribunal | members | decisions | jurisdiction

def adaptedTribunalRulesApply (_subject : TribunalRuleSubject) (section72Proceeding : Prop) : Prop :=
  section72Proceeding

/-- Section 73: the Public Security Minister administers the Act. -/
def ministerResponsibleForAntiCorruptionAct (ministerOfPublicSecurity : Prop) : Prop :=
  ministerOfPublicSecurity

end QuebecLaw.AntiCorruption.CommissionerAndLabourTransitions
