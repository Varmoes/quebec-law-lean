namespace QuebecLaw.Police.SureteEmploymentAndPensions

inductive SureteRole where
  | directorGeneral | deputyDirector | otherSeniorOfficer | otherMember | cadet
  deriving DecidableEq

/-- Section 57. The ordinary pay route excludes the Director General and deputies. -/
def ordinaryPayRoute : SureteRole → Bool
  | .directorGeneral | .deputyDirector => false
  | _ => true

inductive OathRecipient where
  | courtOfQuebecJudge | directorGeneral | deputyDirector
  deriving DecidableEq

/-- Section 60. The member takes the two prescribed oaths before an authorized recipient. -/
def membersOathRecipients : SureteRole → List OathRecipient
  | .directorGeneral => [.courtOfQuebecJudge]
  | .deputyDirector => [.directorGeneral]
  | .otherSeniorOfficer | .otherMember => [.directorGeneral, .deputyDirector]
  | .cadet => []

def memberAdministersOaths (role : SureteRole) (actingInFunctions : Bool) : Bool :=
  actingInFunctions && (role == .directorGeneral || role == .deputyDirector)

/-- Section 61. Notice and surrender obligations both apply when leaving employment. -/
def departureRequirementsMet (daysNotice : Nat) (returnedSuretePropertyBeforeLeaving : Bool) :
    Bool :=
  daysNotice ≥ 30 && returnedSuretePropertyBeforeLeaving

/-- Section 62. The optional hiring terms require justification by the job. -/
def applyAdditionalHiringConditions (isNonMemberEmployee dutiesJustifyRequirements
    directorGeneralAppliesRequirements : Bool) : Bool :=
  isNonMemberEmployee && dutiesJustifyRequirements && directorGeneralAppliesRequirements

inductive GovernmentRegulationSubject where
  | operations | trainingForCadetsAndMembers | medicalCosts
  deriving DecidableEq

/-- Section 63. Regulations under this section require the Director General's recommendation. -/
def permittedRegulationSubjects (directorGeneralRecommended : Bool) :
    List GovernmentRegulationSubject :=
  if directorGeneralRecommended then [.operations, .trainingForCadetsAndMembers, .medicalCosts]
  else []

/-- Section 64. The investigation duty rests on reasonable grounds about the member's duties. -/
def investigationRequired (memberOfSurete reasonableGroundsConductCouldCompromiseDuties : Bool) :
    Bool :=
  memberOfSurete && reasonableGroundsConductCouldCompromiseDuties

def suspensionPermitted (memberUnderInvestigation isDeputyDirector cause : Bool) : Bool :=
  memberUnderInvestigation && !isDeputyDirector && cause

def dismissalPermittedForSeriousCause (memberUnderInvestigation seriousCause : Bool) : Bool :=
  memberUnderInvestigation && seriousCause

def investigationDelegationPermitted (anotherSeniorOfficer : Bool) : Bool :=
  anotherSeniorOfficer

def suspensionDelegationPermitted (delegateIsDeputyDirector : Bool) : Bool :=
  delegateIsDeputyDirector

def ministerNotificationStillRequired (caseUnderSection286 : Bool) : Bool :=
  caseUnderSection286

/-- Section 65. Government extension of the R-14 plan is modeled as a supplied decision. -/
def syndicalPensionPlanApplies (role : SureteRole) (governmentExtendedPlan : Bool) : Bool :=
  match role with
  | .otherMember => true
  | .cadet => false
  | _ => governmentExtendedPlan

def priorPublicPensionParticipationMayContinue (role : SureteRole)
    (coveredPlanAppliedAtAppointment governmentAuthorized : Bool) : Bool :=
  (role == .directorGeneral || role == .deputyDirector) &&
    coveredPlanAppliedAtAppointment && governmentAuthorized

/-- Section 66. Mandatory retirement applies from age 65. -/
def retirementRequired (isSureteMember : Bool) (age : Nat) : Bool :=
  isSureteMember && age ≥ 65

inductive PensionFund where
  | consolidatedRevenue | memberContribution | employerContribution | ancillaryPlanRules
  deriving DecidableEq

inductive CaisseFundAdministrationRule where
  | financeMinisterInvestmentPolicy | pensionPlanProvisions
  deriving DecidableEq

/-- Sections 67 and 67.4. The Caisse administers the two established funds
under the distinct directions set out in section 67.4. -/
def establishedCaisseFunds : List PensionFund := [.memberContribution, .employerContribution]

def caisseAdministrationRule : PensionFund → Option CaisseFundAdministrationRule
  | .employerContribution => some .financeMinisterInvestmentPolicy
  | .memberContribution => some .pensionPlanProvisions
  | _ => none

/-- Section 67.1. The notice is timely only before January 31, 2007. -/
def officerElectionApplies (officerMemberOnDecember31_2006 sentWrittenNotice : Bool)
    (noticeDate : Nat) : Bool :=
  officerMemberOnDecember31_2006 && sentWrittenNotice && noticeDate < 20070131

def contributionDestination (ancillaryBenefits before2007 officerElected employerPays : Bool) :
    PensionFund :=
  if ancillaryBenefits then .ancillaryPlanRules
  else if before2007 || officerElected then .consolidatedRevenue
  else if employerPays then .employerContribution else .memberContribution

/-- Sections 67.2–67.3 and 67.5. The Fund fallback applies to amounts which
would otherwise come from the employers' fund. Administration costs take
false for the pre-2007 service flag. -/
def paymentSource (ancillaryBenefits before2007 officerElected debitEmployerFund
    employerFundExhausted : Bool) : PensionFund :=
  if ancillaryBenefits then .ancillaryPlanRules
  else if before2007 || officerElected || (debitEmployerFund && employerFundExhausted) then
    .consolidatedRevenue
  else if debitEmployerFund then .employerContribution else .memberContribution

/-- Section 67.6. Benefits and reimbursements under the designated plan are protected. -/
def pensionPaymentProtectedFromTransferAndSeizure (designatedPlanBenefitOrReimbursement :
    Bool) : Bool :=
  designatedPlanBenefitOrReimbursement

/-- Section 67.7. At most three years may pass between capitalization determinations. -/
def actuarialCapitalizationMaximumIntervalYears : Nat := 3

def capitalizedAmountFunding : PensionFund := .consolidatedRevenue

end QuebecLaw.Police.SureteEmploymentAndPensions
