namespace QuebecLaw.FrenchLanguage

def section165_15OfficeMustReceive (allegesFailureToComplyWithCharter : Bool) : Bool :=
  allegesFailureToComplyWithCharter

def section165_16ReceiptNoticeRequired (complaintReceived : Bool) : Bool :=
  complaintReceived

def section165_16FormulationAssistanceRequired
    (complaintReceived descriptionSufficientlySpecific : Bool) : Bool :=
  complaintReceived && !descriptionSufficientlySpecific

inductive LanguageComplaintSubject where
  | labourSections45_45_1Or46
  | parliamentaryInstitution
  | other
  deriving DecidableEq, Repr

inductive LanguageComplaintRoute where
  | referComplainantAndForwardToLabourCommission
  | referComplainantToRepresentingWorkersAssociation
  | forwardToFrenchLanguageCommissionerAndNotifyComplainant
  | openRecordAndNotifyComplainant
  deriving DecidableEq, Repr

/-- The supplied route election applies to the labour complaint category. -/
def section165_17ComplaintRoute (subject : LanguageComplaintSubject)
    (useRepresentingWorkersAssociation : Bool) : LanguageComplaintRoute :=
  match subject with
  | .labourSections45_45_1Or46 =>
    if useRepresentingWorkersAssociation then .referComplainantToRepresentingWorkersAssociation
    else .referComplainantAndForwardToLabourCommission
  | .parliamentaryInstitution => .forwardToFrenchLanguageCommissionerAndNotifyComplainant
  | .other => .openRecordAndNotifyComplainant

def section165_17LabourCommissionMustForwardToRightsCommission
    (receivedByLabourCommission discriminatoryConductUnderSection45_1
      complainantConsents approvedAgencyAgreement : Bool) : Bool :=
  receivedByLabourCommission && discriminatoryConductUnderSection45_1 &&
    complainantConsents && approvedAgencyAgreement

def section165_17OfficeMustProvideStatus
    (officeHandlingOtherComplaint complainantRequestedStatus : Bool) : Bool :=
  officeHandlingOtherComplaint && complainantRequestedStatus

def section165_18FilingTimeSuspended
    (officeReceivedLabourComplaint officeAlreadyDirectedComplainant : Bool) : Bool :=
  officeReceivedLabourComplaint && !officeAlreadyDirectedComplainant

inductive ComplaintInstitution where
  | governmentDepartment
  | governmentBody
  | municipalBody
  | other
  deriving DecidableEq, Repr

def section165_19MustNotifyAndCollaborateWithMinister
    (allegedActor : ComplaintInstitution) (stateLanguagePolicyApplies : Bool) : Bool :=
  allegedActor != .other && stateLanguagePolicyApplies

end QuebecLaw.FrenchLanguage
