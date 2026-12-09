namespace QuebecLaw.PenalProcedure.ScopeAndService

inductive PublicInterestAction where
  | interveneFirstInstance
  | interveneAppeal
  | stay (beforeFirstJudgment : Prop)
  | continueAfterStay (withinSixMonths : Prop)

inductive ServiceContext where
  | ordinaryProceeding
  | statementOfOffence
  | applicationForRevocation
  | noticeOfAppeal
  | applicationForLeaveToAppeal

/-- Section 8.1, in whole dollars after any required rounding. -/
def contributionDollars (quebecOffence municipalBylawOffence : Bool)
    (fineCents : Nat) : Option Nat :=
  if !quebecOffence || municipalBylawOffence then none
  else if fineCents ≤ 10000 then some 28
  else if fineCents ≤ 30000 then some 52
  else if fineCents ≤ 50000 then some 75
  else some ((fineCents + 200) / 400)

/-- Section 20.2. The French wording lists three independent triggers
    for the next working day's presumption. -/
def technologyServiceNextWorkingDay (afterFivePM saturday holiday : Prop) : Prop :=
  afterFivePM ∨ saturday ∨ holiday

/-- Section 1. Penal proceedings for offences under an Act, excluding disciplinary bodies. -/
def codeApplies
    (proceedingSeeksPenalSanction offenceUnderAct beforeDisciplinaryBody : Prop) : Prop :=
  proceedingSeeksPenalSanction ∧ offenceUnderAct ∧ ¬ beforeDisciplinaryBody

/-- Section 2. Act normally includes laws and regulations. -/
def defaultActMeaning
    (law regulation contextDisplacesDefault : Prop) : Prop :=
  (law ∨ regulation) ∧ ¬ contextDisplacesDefault

/-- Section 2.1. Legal-person provisions extend to partnerships with adaptations. -/
def legalPersonRulesApplyToPartnership
    (partnership legalPersonRule : Prop) : Prop :=
  partnership ∧ legalPersonRule

/-- Section 2.2. Judicial technology order requires appropriate means, justice interests and chance to comment, subject to article 61. -/
def technologyOrderAvailable
    (article61Allows appropriateAvailableTechnology interestsOfJusticeRequire opportunityForObservations : Prop) : Prop :=
  article61Allows ∧ appropriateAvailableTechnology ∧ interestsOfJusticeRequire ∧ opportunityForObservations

/-- Section 3. Powers exercised within courts’ jurisdiction or justice of peace’s legal and appointment limits. -/
def judicialAuthorityWithinScope
    (courtOfQuebecOrMunicipalCourt jurisdictionUnderLaw justiceOfPeace authorizedByAppointmentInstrument : Prop) : Prop :=
  (courtOfQuebecOrMunicipalCourt ∧ jurisdictionUnderLaw) ∨ (justiceOfPeace ∧ jurisdictionUnderLaw ∧ authorizedByAppointmentInstrument)

/-- Section 4. Judge may maintain courtroom order within jurisdiction. -/
def courtroomOrderPowerAvailable
    (judgeHearsApplicationOrTriesCase withinJurisdiction neededForCourtroomOrder : Prop) : Prop :=
  judgeHearsApplicationOrTriesCase ∧ withinJurisdiction ∧ neededForCourtroomOrder

/-- Section 5. Prosecution barred for offence committed before 14. -/
def prosecutionNotBarredByMinimumAge
    (ageAtOffence : Nat) : Prop :=
  14 ≤ ageAtOffence

/-- Section 6. Youth rules extend to adults for offences committed before 18. -/
def youthRulesApply
    (ageAtOffence : Nat) : Prop :=
  ageAtOffence < 18

/-- Section 7. Specified youth custody facility requirement, with section 6’s age-20 exception. -/
def youthFacilityRuleSatisfied
    (orderedDetention qualifyingFacility : Prop) (ageAtOffence ageAtDetention : Nat) : Prop :=
  (orderedDetention ∧ ageAtOffence < 18 ∧ ageAtDetention < 20) → qualifyingFacility

/-- Section 8. Civil contempt procedure applies with adaptations. -/
def civilContemptProcedureApplies
    (contemptProceedingUnderThisCode : Prop) : Prop :=
  contemptProceedingUnderThisCode

/-- Section 8.1. Calculates monetary brackets and half-up dollar rounding above $500, excluding municipal by-laws. -/
def contributionMatches
    (quebecOffence municipalBylawOffence : Bool) (fineCents : Nat) (chargedDollars : Option Nat) : Prop :=
  chargedDollars = contributionDollars quebecOffence municipalBylawOffence fineCents

/-- Section 8.2. Statutory journalist-material protections apply to covered investigations. -/
def journalistMaterialSafeguardsApply
    (penalInvestigation coveredJudicialAuthorization concernsJournalistMaterial : Prop) : Prop :=
  penalInvestigation ∧ coveredJudicialAuthorization ∧ concernsJournalistMaterial

/-- Section 9. Four prosecutor authority routes. -/
def prosecutorAuthorized
    (attorneyGeneral dcpp designatedUnderOtherAct withinDesignation judgeAuthorized : Prop) : Prop :=
  attorneyGeneral ∨ dcpp ∨ (designatedUnderOtherAct ∧ withinDesignation) ∨ judgeAuthorized

/-- Section 10. Judicial authorization in competent district on oral or written application with reasonable offence grounds. -/
def judicialProsecutionAuthorizationRequired
    (properDistrict validOralOrWrittenApplication reasonableGroundsOffence : Prop) : Prop :=
  properDistrict ∧ validOralOrWrittenApplication ∧ reasonableGroundsOffence

/-- Section 11. Intervention, pre-judgment stay and six-month continuation take effect on informing clerk. -/
def publicInterestActionAvailable
    (attorneyGeneralOrDcpp publicInterest clerkInformed : Prop) (action : PublicInterestAction) : Prop :=
  attorneyGeneralOrDcpp ∧ publicInterest ∧ clerkInformed ∧ (match action with | .interveneFirstInstance | .interveneAppeal => True | .stay beforeFirstJudgment => beforeFirstJudgment | .continueAfterStay withinSixMonths => withinSixMonths)

/-- Section 11.1. Judge may order prosecutor invitation to Attorney General or DCPP in public-interest matter. -/
def interventionInvitationOrderAvailable
    (publicInterestIssue : Prop) : Prop :=
  publicInterestIssue

/-- Section 12. Withdrawal before trial or during trial with leave. -/
def countWithdrawalAllowed
    (beforeTrial duringTrial judgeLeave : Prop) : Prop :=
  beforeTrial ∨ (duringTrial ∧ judgeLeave)

/-- Section 13. Bar on repeat prosecution after withdrawal or failure to continue within six months of stay. -/
def repeatProsecutionBarApplies
    (sameOffence countWithdrawn stayedNotContinuedWithinSixMonths : Prop) : Prop :=
  sameOffence ∧ (countWithdrawn ∨ stayedNotContinuedWithinSixMonths)

/-- Section 14. General one-year prescription from offence date. -/
def defaultPrescriptionPeriodMonths
    (specialRuleApplies : Bool) (periodMonths : Nat) : Prop :=
  specialRuleApplies = false ∧ periodMonths = 12

/-- Section 15. Interrupts on service or on application date with proof of failed attempt and judicial declaration. -/
def prescriptionInterruptionRoute
    (statementServed unsuccessfulAttemptEstablished applicationMade judicialDeclaration : Prop) : Prop :=
  statementServed ∨ (unsuccessfulAttemptEstablished ∧ applicationMade ∧ judicialDeclaration)

/-- Section 16. Lack of prosecutor or issuer authority defeats interruption. -/
def prosecutorAuthorityPreservesInterruption
    (prosecutorAuthorized issuerAuthorized : Prop) : Prop :=
  prosecutorAuthorized ∧ issuerAuthorized

/-- Section 17. Terminal day counts except for clear days, and Saturday or holiday endpoint extends. -/
def terminalDateRule
    (clearDays terminalSaturdayOrHoliday : Prop) (countTerminalDay extendToNextWorkingDay : Prop) : Prop :=
  (countTerminalDay ↔ ¬ clearDays) ∧ (extendToNextWorkingDay ↔ terminalSaturdayOrHoliday)

/-- Section 18. Holiday list includes recurring entries and Government additions. -/
def statutoryHoliday
    (listedRecurringHoliday governmentFixedHoliday : Prop) : Prop :=
  listedRecurringHoliday ∨ governmentFixedHoliday

/-- Section 19. Appropriate proof-bearing service or deemed service by acknowledgement or admission. -/
def writtenServiceEstablished
    (appropriateMethod proofOfTransmissionOrDeliveryOrPublication acknowledgedOrAdmittedReceipt : Prop) : Prop :=
  (appropriateMethod ∧ proofOfTransmissionOrDeliveryOrPublication) ∨ acknowledgedOrAdmittedReceipt

/-- Section 19.1. Allows attorney-only service for represented accused in non-excluded proceedings. -/
def serviceOnlyOnAttorneyAvailable
    (represented : Prop) (kind : ServiceContext) : Prop :=
  represented ∧ kind = .ordinaryProceeding

/-- Section 20. Delivery attestation supports deemed service date unless imprisonment requested. -/
def carrierDeliveryDateDeemedService
    (attestationOfDelivery imprisonmentRequested : Prop) : Prop :=
  attestationOfDelivery ∧ ¬ imprisonmentRequested

/-- Section 20.1. Ordinary mail available for summons. -/
def summonsOrdinaryMailAvailable
    (isSummons : Prop) : Prop :=
  isSummons

/-- Section 20.2. Active accepting address, with consent or judicial authorization for unrepresented party. -/
def technologyServiceAvailable
    (activeAddress designatedOrPubliclyAccepted represented consent judgeAuthorization : Prop) : Prop :=
  activeAddress ∧ designatedOrPubliclyAccepted ∧ (represented ∨ consent ∨ judgeAuthorization)

/-- Section 21. Confidential documented fallback delivery is deemed service unless imprisonment requested. -/
def unsuccessfulDeliveryDeemedService
    (unableToDeliver placeDateTimeRecorded confidentialityProtected imprisonmentRequested : Prop) : Prop :=
  unableToDeliver ∧ placeDateTimeRecorded ∧ confidentialityProtected ∧ ¬ imprisonmentRequested

/-- Section 22. Detained person receives personal delivery by peace officer or bailiff. -/
def detaineeServiceSatisfied
    (inCoveredDetention peaceOfficerOrBailiff deliveredToDetainee : Prop) : Prop :=
  inCoveredDetention ∧ peaceOfficerOrBailiff ∧ deliveredToDetainee

end QuebecLaw.PenalProcedure.ScopeAndService
