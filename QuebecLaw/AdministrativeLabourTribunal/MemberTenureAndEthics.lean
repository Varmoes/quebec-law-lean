namespace QuebecLaw.AdministrativeLabourTribunal

/-- Section 59 distinguishes the examination procedure, adverse recommendation safeguards
and the committee members' good-faith protection. -/
structure TermRenewal where
  followsRegulatedProcedure : Prop
  informedOfAdverseIntention : Prop
  informedOfReasons : Prop
  opportunityToMakeRepresentations : Prop

def TermRenewal.adverseRecommendationProceduralConditions (r : TermRenewal) : Prop :=
  r.followsRegulatedProcedure ∧ r.informedOfAdverseIntention ∧ r.informedOfReasons ∧
    r.opportunityToMakeRepresentations

def renewalCommitteeCandidateEligible (belongsToAdministration representsAdministration : Prop) :
    Prop :=
  ¬ belongsToAdministration ∧ ¬ representsAdministration

def renewalCommitteeProsecutionBar (goodFaith inExerciseOfFunctions : Prop) : Prop :=
  goodFaith ∧ inExerciseOfFunctions

/-- Section 60. Government conditions are inputs to both rules. -/
def renewalCommitteeRemunerationAllowed (governmentExceptionApplies : Prop) : Prop :=
  governmentExceptionApplies

def renewalCommitteeExpenseReimbursement (incurredInExercise meetsGovernmentConditions : Prop) :
    Prop :=
  incurredInExercise ∧ meetsGovernmentConditions

/-- Section 61. Days are on a common timeline. An earlier specified date cannot advance the
statutory default. -/
def employmentRegulationCommencementDay (publicationDay : Nat) (specifiedDay : Option Nat) :
    Nat :=
  max (publicationDay + 15) (specifiedDay.getD (publicationDay + 15))

/-- Section 62. The government determination must conform to the regulations. -/
def governmentEmploymentDeterminationConforms (conformsToRegulations : Prop) : Prop :=
  conformsToRegulations

/-- Section 63. The exception concerns a paid public-sector retirement pension taken into
account in setting the reduction. The end of an administrative supplement is separate. -/
def fixedRemunerationReductionAllowed (paidPublicSectorPension reductionAccountsForIt : Prop) :
    Prop :=
  paidPublicSectorPension ∧ reductionAccountsForIt

def supplementalAdministrativeRemunerationCeases (administrativeOfficeEnded : Prop) : Prop :=
  administrativeOfficeEnded

/-- Section 64. Applicable pension regime is determined under the referenced enactments. -/
inductive MemberPensionStatute where
  | managementPersonnel
  | civilServiceSuperannuation
  deriving DecidableEq, Repr

/-- Section 65. The appointment rule is confined to matters concerning the member's office. -/
def publicServiceActInapplicableToMemberMatter
    (appointedPublicServant matterConcernsMemberOffice : Prop) : Prop :=
  appointedPublicServant ∧ matterConcernsMemberOffice

def publicServantOnFullUnpaidLeave
    (appointedPublicServant duringTerm forDischargingOfficeDuties : Prop) : Prop :=
  appointedPublicServant ∧ duringTerm ∧ forDischargingOfficeDuties

/-- Section 66. Written evidence of either oath goes to the Minister. -/
inductive OathRecipient where
  | tribunalPresident
  | courtOfQuebecJudge
  deriving DecidableEq, Repr

def memberOathRecipient (isPresident : Bool) : OathRecipient :=
  if isPresident then .courtOfQuebecJudge else .tribunalPresident

def memberOathFormalities (beforeEnteringOffice statutoryOath properRecipient evidenceSent : Prop) :
    Prop :=
  beforeEnteringOffice ∧ statutoryOath ∧ properRecipient ∧ evidenceSent

/-- Sections 67–68. Consultation, publication and required versus optional code topics. -/
def ethicsCodeEstablishmentAndPublication
    (presidentConsulted governmentEstablished tribunalMadePublic : Prop) : Prop :=
  presidentConsulted ∧ governmentEstablished ∧ tribunalMadePublic

structure EthicsCodeContents where
  specifiesRulesOfConduct : Prop
  specifiesDutiesToPublicPartiesWitnessesAndRepresentatives : Prop
  definesDerogatoryConduct : Prop
  determinesIncompatibilities : Prop
  determinesInterestDisclosureObligations : Prop
  determinesFunctionsPermittedWithoutPayment : Prop

def EthicsCodeContents.requiredContent (code : EthicsCodeContents) : Prop :=
  code.specifiesRulesOfConduct ∧
    code.specifiesDutiesToPublicPartiesWitnessesAndRepresentatives ∧ code.definesDerogatoryConduct

/-- Sections 69–70. The prompt disposal or renunciation exception applies to interests
received by succession or gift. -/
def prohibitedEnterpriseInterest
    (directOrIndirectInterest potentialConflict successionOrGift promptlyRenouncedOrDisposed :
      Prop) : Prop :=
  directOrIndirectInterest ∧ potentialConflict ∧
    ¬ (successionOrGift ∧ promptlyRenouncedOrDisposed)

def memberEthicsCompliance (conflictRules conductAndDuties avoidsCodeIncompatibilities : Prop) :
    Prop :=
  conflictRules ∧ conductAndDuties ∧ avoidsCodeIncompatibilities

/-- Section 71. Teaching and government mandates have different authorization requirements. -/
inductive FullTimeMemberOutsideActivity where
  | teaching
  | governmentMandate
  | other

def fullTimeMemberOutsideActivityAllowed (activity : FullTimeMemberOutsideActivity)
    (writtenPresidentialConsent presidentConsulted : Prop) : Prop :=
  match activity with
  | .teaching => writtenPresidentialConsent
  | .governmentMandate => presidentConsulted
  | .other => False

/-- Sections 72–73. Statutory removal conditions and reasonable notice are supplied facts. -/
def prematureTermEnd (retired resigned dismissedUnderRules otherwiseRemovedUnderRules : Prop) :
    Prop :=
  retired ∨ resigned ∨ dismissedUnderRules ∨ otherwiseRemovedUnderRules

def memberResignationNotice (written reasonable givenToMinister copiedToPresident : Prop) :
    Prop :=
  written ∧ reasonable ∧ givenToMinister ∧ copiedToPresident

/-- Section 74. The disciplinary authority and the complaint formalities are separate. -/
def memberDisciplinaryAuthority (qualifyingBreachComplaint inquiry recommendation : Prop) : Prop :=
  qualifyingBreachComplaint ∧ inquiry ∧ recommendation

def disciplinaryComplaintFormalities (written brieflyStatesGrounds sentToCouncilSeat : Prop) :
    Prop :=
  written ∧ brieflyStatesGrounds ∧ sentToCouncilSeat

structure MemberInquiryCommittee where
  firstEligibleCouncilMember : Prop
  secondEligibleCouncilMember : Prop
  firstMeetsIndependenceCondition : Prop
  secondMeetsIndependenceCondition : Prop
  thirdSection167Paragraph4Member : Prop
  thirdOnPresidentListAfterConsultationWithAllMembers : Prop

def MemberInquiryCommittee.qualifies (c : MemberInquiryCommittee) : Prop :=
  c.firstEligibleCouncilMember ∧ c.secondEligibleCouncilMember ∧
    (c.firstMeetsIndependenceCondition ∨ c.secondMeetsIndependenceCondition) ∧
    (c.thirdSection167Paragraph4Member ∨ c.thirdOnPresidentListAfterConsultationWithAllMembers)

def listedCommitteeMemberParticipatesInPenaltyDeliberation
    (selectedFromPresidentList committeeFoundComplaintJustified : Prop) : Prop :=
  selectedFromPresidentList ∧ committeeFoundComplaintJustified

/-- Section 75. Loss of qualification and permanent disability are distinct grounds. -/
def disabilityEstablished (requestedByMinisterOrPresident councilInquiry councilAscertainment :
    Prop) : Prop :=
  requestedByMinisterOrPresident ∧ councilInquiry ∧ councilAscertainment

def removalFromMemberOffice (lossOfLegalQualification disabilityEstablishedByCouncil
    governmentOpinionPreventsSatisfactoryPerformance : Prop) : Prop :=
  lossOfLegalQualification ∨
    (disabilityEstablishedByCouncil ∧ governmentOpinionPreventsSatisfactoryPerformance)

/-- Section 76. The continuation is limited to unresolved matters already begun. -/
def supernumeraryContinuation (termExpired presidentAuthorized withinDeterminedPeriod
    startedHearing matterUndetermined dismissedOrRemoved : Prop) : Prop :=
  termExpired ∧ presidentAuthorized ∧ withinDeterminedPeriod ∧ startedHearing ∧
    matterUndetermined ∧ ¬ dismissedOrRemoved

/-- Sections 77–78. Administrative office starts on appointment. Replacement designations
come from the Minister and use vice-presidents. -/
def administrativeOfficeAppointment (byGovernment requirementsOfSection52Met
    advisoryCommitteeConsulted : Prop) : Prop :=
  byGovernment ∧ requirementsOfSection52Met ∧ advisoryCommitteeConsulted

def temporaryReplacementDesignation (required byMinister replacementIsVicePresident : Prop) :
    Prop :=
  required ∧ byMinister ∧ replacementIsVicePresident

def anotherTemporaryReplacement (originalReplacementAbsentOrUnable byMinister
    anotherVicePresident : Prop) : Prop :=
  originalReplacementAbsentOrUnable ∧ byMinister ∧ anotherVicePresident

end QuebecLaw.AdministrativeLabourTribunal
