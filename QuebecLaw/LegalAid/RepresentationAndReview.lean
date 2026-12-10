namespace QuebecLaw.LegalAid.RepresentationAndReview

/-- Section 39. The board elects its officers annually and the chair breaks a tie. -/
def boardElectionConforms (annual generalMeeting electedFromBoard : Prop) : Prop :=
  annual ∧ generalMeeting ∧ electedFromBoard

def chairHasCastingVote (tiedAtBoardMeeting : Prop) : Prop := tiedAtBoardMeeting

/-- Section 40. The administrative committee includes three board appointees besides its
chair and the director general. -/
def administrativeCommitteeComposition (chairedByBoardChair includesDirectorGeneral
    annuallyAppointedByGeneralAssembly : Prop) (appointedBoardMembers : Nat) : Prop :=
  chairedByBoardChair ∧ includesDirectorGeneral ∧ annuallyAppointedByGeneralAssembly ∧
    appointedBoardMembers = 3

/-- Section 41. Attendance allowance is the amount determined by regulation. -/
def memberMayReceiveAttendanceAllowance (committeeMember regulatedAllowance : Prop) : Prop :=
  committeeMember ∧ regulatedAllowance

/-- Section 42. Board membership remains a condition for persons other than the director general. -/
def committeeMemberHoldsOver (termExpired replacedOrReappointed
    isDirectorGeneral remainsBoardMember : Prop) : Prop :=
  termExpired ∧ ¬ replacedOrReappointed ∧ (isDirectorGeneral ∨ remainsBoardMember)

/-- Section 43. An appointee fills only the unexpired part of the term. -/
def vacancyAppointmentConforms (sameAppointmentMode onlyUnexpiredTerm : Prop) : Prop :=
  sameAppointmentMode ∧ onlyUnexpiredTerm

/-- Section 44. Director general ratification and recommendation for full-time legal hires. -/
def directorGeneralAppointmentConforms (boardAppointed commissionRatified : Prop) : Prop :=
  boardAppointed ∧ commissionRatified

def fullTimeLegalAppointmentConforms (boardAppointed directorGeneralRecommended : Prop) : Prop :=
  boardAppointed ∧ directorGeneralRecommended

inductive ProfessionalRole where
  | advocate | notary | other

/-- Section 45. Public Service Act s. 24 applies with adaptations. -/
def publicServiceRuleApplies (fullTimeAtLegalAidCentre : Prop) : ProfessionalRole → Prop
  | .advocate | .notary => fullTimeAtLegalAidCentre
  | .other => False

/-- Sections 46 and 47. Director-general qualifications and principal duties. -/
def directorGeneralRoleConforms (advocate fullTime : Prop) : Prop := advocate ∧ fullTime

structure DirectorGeneralDuties where
  businessManaged : Prop
  staffManagedAndSupervised : Prop
  legalAidGrantingAdministered : Prop
  boardAndCommitteeResolutionsImplemented : Prop

def directorGeneralDutiesPerformed (facts : DirectorGeneralDuties) : Prop :=
  facts.businessManaged ∧ facts.staffManagedAndSupervised ∧
    facts.legalAidGrantingAdministered ∧ facts.boardAndCommitteeResolutionsImplemented

/-- Section 48. Approved minutes and duly certified copies or extracts are authentic. -/
def regionalCentreRecordAuthentic (approvedMinutes certifiedCopyOrExtract : Prop) : Prop :=
  approvedMinutes ∨ certifiedCopyOrExtract

inductive CentreSignatory where
  | chair | directorGeneral | secretary | otherEmployee | employedLegalProfessional | other

/-- Section 49. Professional work for a recipient provides a separate signature basis. -/
def signatureBindsCentre (employeeAuthorizedByBoardRule recipientProfessionalDuties : Prop) :
    CentreSignatory → Prop
  | .chair | .directorGeneral | .secretary => True
  | .otherEmployee => employeeAuthorizedByBoardRule
  | .employedLegalProfessional => employeeAuthorizedByBoardRule ∨ recipientProfessionalDuties
  | .other => False

/-- Section 50. Delegate is a legally classified officeholder or available fallback designee. -/
def certificateDelegateAuthorized (boardResolution withinResolutionLimits delegateIsAdvocate
    qualifyingDelegateOffice : Prop) : Prop :=
  boardResolution ∧ withinResolutionLimits ∧ delegateIsAdvocate ∧ qualifyingDelegateOffice

/-- Section 51. Ordinary supply of a staff professional, subject to applicable exceptions. -/
def staffRepresentationRequired (recipient ordinaryStaffRuleApplies : Prop) : Prop :=
  recipient ∧ ordinaryStaffRuleApplies

/-- Section 52. Recipient selects the external professional and that person agrees. -/
def externalChoiceMandateRequired (recipientChooses externalProfessional agreesUnderRegulations :
    Prop) : Prop :=
  recipientChooses ∧ externalProfessional ∧ agreesUnderRegulations

/-- Section 52.1. Exclusivity regulation may never disable sections 53–55. -/
def exclusivityRegulationConforms (servicesOrFieldSpecified temporaryExclusivity periodFixed
    preservesSections53To55 : Prop) : Prop :=
  servicesOrFieldSpecified ∧ (temporaryExclusivity → periodFixed) ∧ preservesSections53To55

/-- Sections 53 and 54. Staffing shortfall permits a mandate; competence shortfall requires one. -/
def externalMandatePermittedForShortage (insufficientFullTimeCentreStaff : Prop) : Prop :=
  insufficientFullTimeCentreStaff

def externalAdvocateRequiredForExpertise (specificCompetenceNeeded employedAdvocateCanProvide :
    Prop) : Prop :=
  specificCompetenceNeeded ∧ ¬ employedAdvocateCanProvide

/-- Section 55. Conflict route for an applicant and a party represented by permanent staff. -/
def conflictReferralOrExternalMandateRequired (applicantIsParty otherPartyIsRecipient
    permanentCentreAdvocateRepresentsRecipient : Prop) : Prop :=
  applicantIsParty ∧ otherPartyIsRecipient ∧ permanentCentreAdvocateRepresentsRecipient

/-- Sections 56–58. External roster, equitable distribution factors, regulated mandates. -/
def onExternalProfessionalRoster (notEmployedByCentre agreesToServeRecipients : Prop) : Prop :=
  notEmployedByCentre ∧ agreesToServeRecipients

def distributionFactorsConsidered (matterNature priorMandateCounts : Prop) : Prop :=
  matterNature ∧ priorMandateCounts

def externalMandateConditionsConform (fixedByDirectorGeneral withinRegulations : Prop) : Prop :=
  fixedByDirectorGeneral ∧ withinRegulations

/-- Section 59. Exceptional outside functions require approval and regulatory compliance. -/
def fullTimeAdvocateMayActOutsideEmployer (exceptionalCase employerApproved
    regulationsCompliedWith : Prop) : Prop :=
  exceptionalCase ∧ employerApproved ∧ regulationsCompliedWith

/-- Section 60. External counsel or notary may receive only regulated legal-aid fees or expenses. -/
def externalFeeProhibited (coveredServices externalProfessional providedByActOrRegulations :
    Prop) : Prop :=
  coveredServices ∧ externalProfessional ∧ ¬ providedByActOrRegulations

def unauthorizedAdvantageRecoverable (moneyPaidOrOtherAdvantageProcured providedByAct :
    Prop) : Prop :=
  moneyPaidOrOtherAdvantageProcured ∧ ¬ providedByAct

/-- Section 61. Judgment or settlement fees go to the employer; personal extras are barred. -/
def employedProfessionalMustRemit (employedProfessional collectedUnderJudgmentOrSettlement :
    Prop) : Prop :=
  employedProfessional ∧ collectedUnderJudgmentOrSettlement

def employedProfessionalBenefitProhibited (forPerformingDuties salaryOrStatutoryBenefit :
    Prop) : Prop :=
  forPerformingDuties ∧ ¬ salaryOrStatutoryBenefit

/-- Section 61.1. Exclusive Commission decision on the specified long and complex matters. -/
def commissionDecidesSpecialRepresentation (penalOrCriminal expectedLongAndComplex : Prop) :
    Prop :=
  penalOrCriminal ∧ expectedLongAndComplex

/-- Section 62. Each party applies for the designated agreement services. -/
def agreementApplicantsComplete (parties applicants : Nat) : Prop := parties = applicants

def contributoryApplicationFeeRequired (financiallyEligibleOnContributoryBasis
    grantedSection4_7Paragraph1_1Services : Prop) : Prop :=
  financiallyEligibleOnContributoryBasis ∧ ¬ grantedSection4_7Paragraph1_1Services

/-- Section 63. Director-general authority and special class proceeding eligibility. -/
def directorGeneralDecides (exceptionUnder4_3_4_13Or50 : Prop) : Prop :=
  ¬ exceptionUnder4_3_4_13Or50

def classProceedingCertificateRequired (institutingOrIntending claimantEligible
    substantialPartOfGroupEligible : Prop) : Prop :=
  institutingOrIntending ∧ claimantEligible ∧ substantialPartOfGroupEligible

/-- Section 64. Qualified declaration can relieve the financial disclosure requirement. -/
def financialDisclosureRequired (eligibleUnderSection4SecondParagraph
    prescribedDeclarationOfFinancialIneligibility : Prop) : Prop :=
  ¬ (eligibleUnderSection4SecondParagraph ∧ prescribedDeclarationOfFinancialIneligibility)

def thirdPartyMustComplyWithVerificationRequest (authorizedRequester
    relatesToApplicantFinancialEligibility : Prop) : Prop :=
  authorizedRequester ∧ relatesToApplicantFinancialEligibility

/-- Section 65. Director general studies eligibility in the shortest possible time. -/
def applicationStudyMeetsTiming (studiedInShortestPossibleTime : Prop) : Prop :=
  studiedInShortestPossibleTime

/-- Section 66. Eligible agreement parties use one certificate; ordinary cases use one each. -/
def eligibilityCertificateCount (grantedRecipientCount : Nat)
    (specialAgreementServicesForParties : Bool) : Nat :=
  if specialAgreementServicesForParties && grantedRecipientCount > 0 then 1
  else grantedRecipientCount

def separateRemedyApplicationRequired (exercisesAnotherRemedyBeforeAuthority : Prop) :
    Prop :=
  exercisesAnotherRemedyBeforeAuthority

def furtherContributionBarred (financiallyEligibleOnContributoryBasis sameMatter : Prop) :
    Prop :=
  financiallyEligibleOnContributoryBasis ∧ sameMatter

/-- Section 67. Urgent conservatory actions can be covered conditionally. -/
def urgentConditionalCertificateAuthorized (urgent beforeFullExamination
    necessaryConservatoryActs : Prop) : Prop :=
  urgent ∧ beforeFullExamination ∧ necessaryConservatoryActs

inductive UrgentCostRoute where
  | externalProfessionalRecovers
  | applicantRepaysUnderDivisionSixOne
  deriving DecidableEq

def urgentCostRoute (retroactiveDefinitiveCertificate employedByCentreOrCommission : Bool) :
    Option UrgentCostRoute :=
  if retroactiveDefinitiveCertificate then none
  else if employedByCentreOrCommission then some .applicantRepaysUnderDivisionSixOne
  else some .externalProfessionalRecovers

/-- Section 68. Applicant or recipient must report an eligibility-affecting change without delay. -/
def eligibilityChangeMustBeDisclosed (applicantOrRecipient conditionChanged affectsEligibility :
    Prop) : Prop :=
  applicantOrRecipient ∧ conditionChanged ∧ affectsEligibility

/-- Section 69. Ordinary refusal, discretionary retroactivity and subrogation are distinct. -/
def certificateRefusalRequired (otherwiseEligible feeAgreementAvailableOnStatutoryConditions :
    Prop) : Prop :=
  otherwiseEligible ∧ feeAgreementAvailableOnStatutoryConditions

def retroactiveLegalAidPermitted (initialRefusal collectedLessThanLegalAidEquivalent
    directorGeneralFindsWarranted : Prop) : Prop :=
  initialRefusal ∧ collectedLessThanLegalAidEquivalent ∧ directorGeneralFindsWarranted

def retroactiveAidNetAmount (grossAid amountCollected : Nat) : Nat := grossAid - amountCollected

def centreSubrogationAndPriorityApply (aidGrantedUnder69 judgmentCannotBeExecuted : Prop) :
    Prop :=
  aidGrantedUnder69 ∧ judgmentCannotBeExecuted

end QuebecLaw.LegalAid.RepresentationAndReview
