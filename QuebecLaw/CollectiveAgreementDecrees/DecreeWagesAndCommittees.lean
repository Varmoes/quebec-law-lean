namespace QuebecLaw.CollectiveAgreementDecrees.DecreeWagesAndCommittees

/-- Section 12: a decree wage floor operates independently of annulment of contrary terms. -/
def meetsDecreeWageFloor (decreeWage stipulatedOrPaidWage : Nat) : Prop :=
  decreeWage ≤ stipulatedOrPaidWage

def decreeWageRecoverable (decreeWage wagePaid : Nat) : Nat := decreeWage - wagePaid

/-- Section 13: more favorable terms are lawful unless explicitly barred by the decree. -/
def favorableEmploymentTermValid
    (expresslyForbidden higherCurrencyPay extendedCompensationOrBenefits : Prop) : Prop :=
  ¬expresslyForbidden ∧ (higherCurrencyPay ∨ extendedCompensationOrBenefits)

structure SubcontractLiability where
  professionalEmployerOrContractor : Prop
  contractedWithSubcontractorDirectlyOrThroughIntermediary : Prop
  statutoryPecuniaryObligationOrCommitteeLevy : Prop
  sixMonthPeriodUnexpired : Prop
  timelyWageComplaintToCommittee : Prop
  timelyCivilAction : Prop
  timelyCommitteeNoticeUnder28_1 : Prop

/-- Section 14: timing is measured from completion of the subcontracted work. -/
def subcontractSolidarity (f : SubcontractLiability) : Prop :=
  f.professionalEmployerOrContractor ∧
    f.contractedWithSubcontractorDirectlyOrThroughIntermediary ∧
    f.statutoryPecuniaryObligationOrCommitteeLevy ∧
    (f.sixMonthPeriodUnexpired ∨ f.timelyWageComplaintToCommittee ∨ f.timelyCivilAction ∨
      f.timelyCommitteeNoticeUnder28_1)

inductive EnterpriseTransition where
  | alienationOrConcession (saleUnderJudicialAuthority : Bool)
  | restructuring

/-- Section 14.1: preservation of prior qualifying debts and former employer/successor solidarity. -/
def legacyDebtPreservedAndSolidary (transition : EnterpriseTransition)
    (priorDebtArisingUnderActRegulationOrDecree : Prop) : Prop :=
  priorDebtArisingUnderActRegulationOrDecree ∧ match transition with
  | .alienationOrConcession judicialSale => judicialSale = false
  | .restructuring => True

/-- Section 14.2: decree conditions continue through a classified enterprise transition. -/
def decreeConditionsContinue (_transition : EnterpriseTransition)
    (decreeConditionsPreviouslyApplicable : Prop) : Prop := decreeConditionsPreviouslyApplicable

inductive PublicationChallenge where
  | partiesIncapacity | agreementInvalidity | insufficientNotice

/-- Section 15: publication forecloses listed challenges and supports the adoption presumption. -/
def listedDecreeChallengeBarred (_challenge : PublicationChallenge)
    (gazettePublication : Prop) : Prop := gazettePublication

def decreeAdoptionLegalityPresumed (gazettePublication : Prop) : Prop := gazettePublication

inductive DecreeSupervisor where
  | partiesCommittee | existingCommittee | cnesst

/-- Section 16: the parties' committee is the default, subject to Government allocation. -/
def authorizedSupervision (supervisor : DecreeSupervisor)
    (agreementMadeObligatory governmentOrder existingCommitteeConsents : Prop) : Prop :=
  agreementMadeObligatory ∧ match supervisor with
  | .partiesCommittee => ¬governmentOrder
  | .existingCommittee => governmentOrder ∧ existingCommitteeConsents
  | .cnesst => governmentOrder

def committeeDutiesSatisfied (overseesAndEnsuresCompliance informsEmployeesAndProfessionalEmployers :
    Prop) : Prop := overseesAndEnsuresCompliance ∧ informsEmployeesAndProfessionalEmployers

/-- Section 17: additions are submitted equally by nonparty employers and employees, up to four. -/
def ministerMayAddMembers (nonpartyNominations : Prop) (employerNominees employeeNominees : Nat) :
    Prop :=
  nonpartyNominations ∧ employerNominees = employeeNominees ∧
    employerNominees + employeeNominees ≤ 4

structure CommitteeRules where
  formationAndMemberCount : Prop
  admissionReplacementAndSubstitutes : Prop
  fundAdministration : Prop
  headOfficeFixed : Prop
  nameDetermined : Prop
  internalGovernanceAndExerciseOfRights : Prop

/-- Section 18: governance rules and appointing party replacement rights. -/
def requiredCommitteeRules (f : CommitteeRules) : Prop :=
  f.formationAndMemberCount ∧ f.admissionReplacementAndSubstitutes ∧
    f.fundAdministration ∧ f.headOfficeFixed ∧ f.nameDetermined ∧
    f.internalGovernanceAndExerciseOfRights

def appointingPartyMayReplaceMember (appointedByThatParty oneYearElapsed : Prop) : Prop :=
  appointedByThatParty ∧ oneYearElapsed

/-- Section 19: transmit and obtain approval; publish identifying particulars. -/
def compliantInitialRuleApproval (transmittedToMinister approvedByGovernment
    noticePublished noticeContainsNameAndOffice : Prop) : Prop :=
  transmittedToMinister ∧ approvedByGovernment ∧ noticePublished ∧ noticeContainsNameAndOffice

def committeeFormationEvidenceAndLegalityPresumption (section19NoticePublished : Prop) : Prop :=
  section19NoticePublished

def committeeRuleAmendmentEffective (transmittedToMinister governmentApproved : Prop) :
    Prop := transmittedToMinister ∧ governmentApproved

/-- Section 20: consultation precedes general rules, and publication displaces conflicting rules. -/
def mayMakeGeneralRules (advisoryCommitteeConsulted : Prop) : Prop := advisoryCommitteeConsulted

def generalRuleOperative (gazettePublished : Prop) : Prop := gazettePublished

def inconsistentCommitteeRuleInoperative (generalRulePublished inconsistent : Prop) : Prop :=
  generalRulePublished ∧ inconsistent

/-- Section 21: consultation authorizes repeal and published notice gives it effect. -/
def mayRepealCommitteeRule (advisoryCommitteeConsulted ruleInForce : Prop) : Prop :=
  advisoryCommitteeConsulted ∧ ruleInForce

def repealEffective (governmentRepealed repealNoticePublished : Prop) : Prop :=
  governmentRepealed ∧ repealNoticePublished

end QuebecLaw.CollectiveAgreementDecrees.DecreeWagesAndCommittees
