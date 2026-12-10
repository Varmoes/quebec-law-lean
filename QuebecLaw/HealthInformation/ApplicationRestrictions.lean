/-! Partial original-text model of D. 947-2024, sections 1–9. -/
namespace QuebecLaw.HealthInformation.ApplicationRestrictions

/-- Section 1. Status is limited to activities related to providing health or social services. -/
def consideredScheduleIIBody
    (collegeLevel universityUnderE141Section1Paragraphs1Through11 relatedProvision : Prop) :
    Prop :=
  (collegeLevel ∨ universityUnderE141Section1Paragraphs1Through11) ∧ relatedProvision

inductive ExpressionMedium where
  | verbal | written | other

/-- Section 2. Either medium is available for consent or withdrawal, subject to
the Act's substantive consent rules. -/
def consentOrWithdrawalMediumAllowed : ExpressionMedium → Prop
  | .verbal | .written => True
  | .other => False

structure NoticeForm where
  writtenToApplicableBody : Prop
  subjectNameAndContact : Prop
  under14 : Prop
  givenByParentalAuthorityOrTutor : Prop
  otherRepresentative : Prop
  senderNameAndContact : Prop
  senderSigned : Prop

def NoticeForm.compliant (form : NoticeForm) : Prop :=
  form.writtenToApplicableBody ∧ form.subjectNameAndContact ∧ form.senderSigned ∧
    (form.under14 → form.givenByParentalAuthorityOrTutor) ∧
    ((form.under14 ∨ form.otherRepresentative) → form.senderNameAndContact)

/-- Section 3. The applicable recipient is the body holding the information. -/
def restrictionNoticeCompliant (form : NoticeForm)
    (providerIdentityOrCategory informationDescribed : Prop) : Prop :=
  form.compliant ∧ providerIdentityOrCategory ∧ informationDescribed

inductive NoticeChange where
  | withdrawal | amendment (revisedFieldsGiven : Prop)

def NoticeChange.requiredDetailsGiven : NoticeChange → Prop
  | .withdrawal => True
  | .amendment details => details

/-- Section 4. Amendment concerns the relevant fields under section 3(2) or (3). -/
def restrictionChangeCompliant (form : NoticeForm) (change : NoticeChange) : Prop :=
  form.compliant ∧ change.requiredDetailsGiven

/-- Section 5. The applicable recipient is the body concerned. -/
def refusalNoticeCompliant (form : NoticeForm)
    (coveredPersonsIdentified coversSection8Paragraph1Subparagraph4
      informationThemesOrResearchCategoriesIdentified : Prop) : Prop :=
  form.compliant ∧ coveredPersonsIdentified ∧
    (coversSection8Paragraph1Subparagraph4 → informationThemesOrResearchCategoriesIdentified)

/-- Section 6. Amendment concerns the relevant fields under section 5(2) or (3). -/
def refusalChangeCompliant (form : NoticeForm) (change : NoticeChange) : Prop :=
  form.compliant ∧ change.requiredDetailsGiven

/-- Section 7. The route still needs a case under section 39 of the Act. -/
def nonprofessionalProviderAccessAllowed
    (nonprofessional caseUnderSection39 accessAuthorizationGrantedAndEffective : Prop) : Prop :=
  nonprofessional ∧ caseUnderSection39 ∧ accessAuthorizationGrantedAndEffective

inductive AuthorizationBasis where
  | bodyPersonnel
  | supervisedStudentOrTraineeAtSection1Institution
  | volunteerUnderProfessionalCode39Point7And39Point8
  | suppliedEmployeeFromAgencySubjectToLicenceRequirement
  | independentLabourUnderSection338Point2
  | independentLabourUnderSection668
  | other

/-- Section 18 omits the section 668 alternative before 2024-12-01. Dates use
YYYYMMDD. The regulation generally commenced on 2024-07-01 under section 19. -/
def AuthorizationBasis.qualifies (date : Nat) : AuthorizationBasis → Prop
  | .independentLabourUnderSection668 => 20241201 ≤ date
  | .other => False
  | _ => True

/-- Section 8. Both language editions permit authorization on these conditions. -/
def accessAuthorizationMayBeGranted
    (date : Nat) (basis : AuthorizationBasis)
    (highestAuthorityOrDesignatedProfessional initialTraining refresherTraining
      writtenConfidentialityUndertaking : Prop) : Prop :=
  20240701 ≤ date ∧ basis.qualifies date ∧ highestAuthorityOrDesignatedProfessional ∧
    initialTraining ∧ refresherTraining ∧ writtenConfidentialityUndertaking

inductive GazetteEdition
  | fr | en

/-- First paragraph of section 8. The French original uses mandatory wording
for personnel only. The English original uses permissive wording. -/
def editionExpressesGrantDuty (edition : GazetteEdition) (basis : AuthorizationBasis)
    (allConditionsMet : Prop) : Prop :=
  edition = .fr ∧ basis = .bodyPersonnel ∧ allConditionsMet

/-- Section 9. The qualified authority determines the duration of a suspension. -/
def authorizationSuspensionAllowed (highestAuthorityOrDesignatedProfessional
    failedRefresherTrainingOrBreachedUndertaking : Prop) : Prop :=
  highestAuthorityOrDesignatedProfessional ∧ failedRefresherTrainingOrBreachedUndertaking

def authorizationRevokedOnLeavingPersonnel (ceasedBeingPersonnel : Prop) : Prop :=
  ceasedBeingPersonnel

end QuebecLaw.HealthInformation.ApplicationRestrictions
