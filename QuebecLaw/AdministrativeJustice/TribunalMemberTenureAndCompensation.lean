namespace QuebecLaw.AdministrativeJustice.TribunalMemberTenureAndCompensation

/-- Section 43: aptitude decisions trigger entry in the Executive Council department's register. -/
def registerEntryRequired (personDeclaredApt : Prop) : Prop := personDeclaredApt

/-- Section 44: a Government regulation may replace the 18-month aptitude period. -/
def aptitudeValidityMonths (regulatoryMonths : Option Nat) : Nat := regulatoryMonths.getD 18

/-- Section 45: committee remuneration and duty expenses have distinct Government conditions. -/
def selectionCommitteeRemunerationPermitted (governmentCaseConditionsAndExtent : Prop) : Prop :=
  governmentCaseConditionsAndExtent

def selectionCommitteeReimbursementEntitled (expenseIncurredInDuties
    governmentConditionsAndExtent : Prop) : Prop :=
  expenseIncurredInDuties ∧ governmentConditionsAndExtent

inductive TerminationGround where
  | retirement | resignation | dismissal | otherRemoval | unlisted

/-- Section 51: termination is limited to the four statutory grounds. -/
def terminationPermitted (ground : TerminationGround) (divisionRequirementsMet : Prop) : Prop :=
  match ground with
  | .retirement => True
  | .unlisted => False
  | _ => divisionRequirementsMet

/-- Section 52: give reasonable written notice to the Minister and send a copy to the President. -/
def resignationNoticeCompliant (ministerGivenWrittenNotice reasonablePeriod
    copySentToTribunalPresident : Prop) : Prop :=
  ministerGivenWrittenNotice ∧ reasonablePeriod ∧ copySentToTribunalPresident

/-- Section 53: disciplinary dismissal requires a recommendation after the statutory inquiry. -/
def disciplinaryDismissalPermitted (councilRecommended inquiryFollowingSection182Complaint : Prop) :
    Prop :=
  councilRecommended ∧ inquiryFollowingSection182Complaint

inductive SuspensionPay where
  | withRemuneration | withoutRemuneration

def disciplinarySuspensionPermitted (_pay : SuspensionPay) (councilRecommendedSuspension
    inquiryFollowingSection182Complaint periodMatchesRecommendation : Prop) : Prop :=
  councilRecommendedSuspension ∧ inquiryFollowingSection182Complaint ∧ periodMatchesRecommendation

/-- Section 54: qualification loss or established permanent disability supports removal. -/
def permanentDisabilityGroundEstablished (governmentFindsPreventsSatisfactoryDuties
    councilAscertainedPermanentDisability inquiryRequestedByMinisterOrPresident : Prop) : Prop :=
  governmentFindsPreventsSatisfactoryDuties ∧ councilAscertainedPermanentDisability ∧
    inquiryRequestedByMinisterOrPresident

def nonDisciplinaryRemovalPermitted (requiredQualificationLost permanentDisabilityGround : Prop) :
    Prop := requiredQualificationLost ∨ permanentDisabilityGround

/-- Section 55: supernumerary work is limited to previously heard, undecided cases and authorized time. -/
def mayConcludeCaseAsSupernumerary (retiredOrResigned presidentAuthorized
    withinTimeSetByPresident beganHearingCase caseUndecided : Prop) : Prop :=
  retiredOrResigned ∧ presidentAuthorized ∧ withinTimeSetByPresident ∧
    beganHearingCase ∧ caseUndecided

structure RequiredRemunerationRegulation where
  remunerationModeStandardsAndScales : Prop
  annualSalaryAdvancementCalculation : Prop
  calculationAtScaleMaximum : Prop
  expenseReimbursementConditionsAndExtent : Prop

/-- Section 56: required regulation subjects and permitted variation. -/
def includesRequiredRemunerationRules (r : RequiredRemunerationRegulation) : Prop :=
  r.remunerationModeStandardsAndScales ∧ r.annualSalaryAdvancementCalculation ∧
    r.calculationAtScaleMaximum ∧ r.expenseReimbursementConditionsAndExtent

def mayRegulateOtherTerms (conditionOfOffice isPensionPlan : Prop) : Prop :=
  conditionOfOffice ∧ ¬isPensionPlan

inductive RuleVariationBasis where
  | fullTimeOrPartTime | administrativeOffice

def permittedVariationBasis (_basis : RuleVariationBasis) : Prop := True

/-- Relative day with Gazette publication as day zero; only a later indicated day postpones it. -/
def regulationEffectiveDayAfterPublication (indicatedDay : Option Nat) : Nat :=
  max 15 (indicatedDay.getD 15)

/-- Section 57: the Government fixes remuneration, benefits and conditions in accordance with regulation. -/
def fixedTermsComplyWithSection57 (governmentFixedTerms followsRegulations : Prop) : Prop :=
  governmentFixedTerms ∧ followsRegulations

/-- Section 58: fixed ordinary remuneration may decrease only for the stated pension offset. -/
def fixedOrdinaryRemunerationReductionPermitted (paidQuebecPublicSectorRetirementPension
    reductionAccountsForPension : Prop) : Prop :=
  paidQuebecPublicSectorRetirementPension ∧ reductionAccountsForPension

def administrativeSupplementCeases (administrativeOfficeEnded : Prop) : Prop :=
  administrativeOfficeEnded

inductive ApplicablePensionStatute where
  | managementPersonnelR12_1 | civilServiceR12

/-- Section 59: applicable listed scheme governs the pension for a full-time member. -/
def fullTimeMemberPensionGovernedBy (_scheme : ApplicablePensionStatute)
    (memberFullTime schemeApplicable : Prop) : Prop := memberFullTime ∧ schemeApplicable

/-- Section 60: a public servant ceases to be one upon appointment to the Tribunal. -/
def publicServiceStatusCeases (wasPublicServant appointedTribunalMember : Prop) : Prop :=
  wasPublicServant ∧ appointedTribunalMember

inductive TribunalLeaderRole where
  | president | vicePresident

/-- Section 61: Government designation from members who are advocates or notaries. -/
def leadershipDesignationPermitted (_role : TribunalLeaderRole)
    (designatedByGovernment tribunalMember advocate notary : Prop) : Prop :=
  designatedByGovernment ∧ tribunalMember ∧ (advocate ∨ notary)

def vicePresidentAssignmentCompliant (divisionsSpecifiedInDesignation : Prop) : Prop :=
  divisionsSpecifiedInDesignation

end QuebecLaw.AdministrativeJustice.TribunalMemberTenureAndCompensation
