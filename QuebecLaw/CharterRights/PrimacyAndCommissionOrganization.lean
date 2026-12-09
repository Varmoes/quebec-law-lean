namespace QuebecLaw.CharterRights

/-- The express-override input refers to a statement in the Act covering the
derogating provision. The numbered range is sections 1 to 38 inclusive. -/
def section52DerogationBarred (derogatesFromProtectedProvision
    protectedProvisionAllowsDerogation expressOverrideCoversProvision : Bool) : Bool :=
  derogatesFromProtectedProvision && !protectedProvisionAllowsDerogation &&
    !expressOverrideCoversProvision

def section53ResolveInterpretiveDoubtInKeepingWithCharter (interpretationDoubtful : Bool) : Bool :=
  interpretationDoubtful

def section54CharterBindsState : Bool := true

def section55MatterCoveredByLegislativeScope (underQuebecLegislativeAuthority : Bool) : Bool :=
  underQuebecLegislativeAuthority

inductive CharterTribunalMeaningScope where
  | numberedSection (number : Nat)
  | partTwoChapterThree
  | partFour
  | other
  deriving Repr, DecidableEq

def section56ExtendedTribunalMeaningApplies : CharterTribunalMeaningScope → Bool
  | .numberedSection n => [9, 23, 30, 31, 34, 38].contains n
  | .partTwoChapterThree | .partFour => true
  | .other => false

inductive CharterExtendedTribunalActor where
  | coroner
  | fireInvestigationCommissioner
  | inquiryCommission
  | personOrAgencyExercisingQuasiJudicialFunctions
  | other
  deriving Repr, DecidableEq

def section56ActorIncludedInExtendedMeaning (scope : CharterTribunalMeaningScope)
    (actor : CharterExtendedTribunalActor) : Bool :=
  section56ExtendedTribunalMeaningApplies scope && actor != .other

def section56WagesIncludePecuniaryCompensationOrBenefits
    (inSection19 pecuniaryCompensationOrBenefitConnectedWithEmployment : Bool) : Bool :=
  inSection19 && pecuniaryCompensationOrBenefitConnectedWithEmployment

inductive CharterExtendedActInstrument where
  | regulation
  | decree
  | ordinance
  | orderInCouncil
  | other
  deriving Repr, DecidableEq

def section56InstrumentIncludedInActMeaning (instrument : CharterExtendedActInstrument)
    (madeUnderAuthorityOfAct : Bool) : Bool :=
  instrument != .other && madeUnderAuthorityOfAct

inductive QuebecRightsCommissionMission where
  | upholdCharterPrinciples
  | protectChildrensInterestsAndYouthProtectionRights
  | administerPublicBodyEqualEmploymentAccessAct
  deriving Repr, DecidableEq

def section57CommissionMissions : List QuebecRightsCommissionMission :=
  [.upholdCharterPrinciples, .protectChildrensInterestsAndYouthProtectionRights,
    .administerPublicBodyEqualEmploymentAccessAct]

def section58CompositionMet (members presidents vicePresidents : Nat) : Bool :=
  members == 13 && presidents == 1 && vicePresidents == 2

def section58AppointmentRequirementsMet (primeMinisterMoved nationalAssemblyAppointed : Bool)
    (approvingMembers assemblyMembers : Nat) : Bool :=
  primeMinisterMoved && nationalAssemblyAppointed &&
    decide (0 < assemblyMembers ∧ approvingMembers ≤ assemblyMembers ∧
      2 * assemblyMembers ≤ 3 * approvingMembers)

def section58_1RequiredQualificationsMet (fiveChosenForCapacityToContributeOnHumanRightsAndFreedoms
    fiveOtherChosenForCapacityToContributeOnYouthRights : Bool) : Bool :=
  fiveChosenForCapacityToContributeOnHumanRightsAndFreedoms && fiveOtherChosenForCapacityToContributeOnYouthRights

/-- The maximum is ten years, and a term once fixed cannot be reduced. -/
def section58_3TermRequirementsMet (termAtMostTenYears fixedTermReduced : Bool) : Bool :=
  termAtMostTenYears && !fixedTermReduced

def section59GovernmentSetsTermsAndCompensation (governmentSetApplicableTerms : Bool) : Bool :=
  governmentSetApplicableTerms

def section59MayReduceFixedCompensation : Bool := false

def section60MemberRemainsInOffice (replaced resigned : Bool) : Bool :=
  !replaced && !resigned

def section61ComplaintsCommitteeRequirementsMet (commissionDesignatedMembersInWriting : Bool)
    (memberCount : Nat) : Bool :=
  commissionDesignatedMembersInWriting && memberCount == 3

def section61ResponsibilitiesDelegatedByRegulation (delegationByRegulation : Bool) : Bool :=
  delegationByRegulation

def section62PersonnelAppointmentsComply (appointedUnderPublicServiceAct : Bool) : Bool :=
  appointedUnderPublicServiceAct

def section62OutsideMandateRequirementsMet (notCommissionPersonnel writtenMandate
    withinSection71InvestigationOrSettlementGrounds mustReportWithinSpecifiedTime : Bool) :
    Bool :=
  notCommissionPersonnel && writtenMandate && withinSection71InvestigationOrSettlementGrounds &&
    mustReportWithinSpecifiedTime

structure RightsCommissionArbitratorDesignationFacts where
  commissionDesignatesOneArbitrator : Bool
  notableHumanRightsExperienceExpertiseSensitivityAndInterest : Bool
  onGovernmentPanelEstablishedUnderRegulations : Bool
  participatedInInvestigation : Bool
  partiesConsented : Bool
  deriving Repr

def RightsCommissionArbitratorDesignationFacts.section62RequirementsMet
    (facts : RightsCommissionArbitratorDesignationFacts) : Bool :=
  facts.commissionDesignatesOneArbitrator && facts.notableHumanRightsExperienceExpertiseSensitivityAndInterest &&
    facts.onGovernmentPanelEstablishedUnderRegulations &&
    (!facts.participatedInInvestigation || facts.partiesConsented)

def section62InvestigationParticipantMaySeekSettlement (participatedInInvestigation
    partiesConsented : Bool) : Bool :=
  !participatedInInvestigation || partiesConsented

/-- Applicable rules are those of Title II of Book VII of the Code of Civil Procedure,
adapted as required, with Chapter II excluded. -/
def section62ArbitrationChapterApplies (withinTitleTwoBookSeven isChapterTwo : Bool) : Bool :=
  withinTitleTwoBookSeven && !isChapterTwo

def section63GovernmentMustSetStandards (commissionMandataryOrDesignatedArbitrator : Bool) :
    Bool :=
  commissionMandataryOrDesignatedArbitrator

inductive RightsCommissionOathTaker where
  | commissionMember
  | commissionMandatary
  | designatedArbitrator
  deriving Repr, DecidableEq

inductive RightsCommissionOathRecipient where
  | presidentOfNationalAssembly
  | presidentOfCommission
  deriving Repr, DecidableEq

def section64OathRecipient : RightsCommissionOathTaker → RightsCommissionOathRecipient
  | .commissionMember => .presidentOfNationalAssembly
  | .commissionMandatary | .designatedArbitrator => .presidentOfCommission

def section64OathRequirementMet (taker : RightsCommissionOathTaker)
    (recipient : RightsCommissionOathRecipient) (scheduleOneOathsTakenBeforeOffice : Bool) :
    Bool :=
  scheduleOneOathsTakenBeforeOffice && section64OathRecipient taker == recipient

structure RightsCommissionLeadershipFacts where
  presidentAndVicePresidentsServeExclusively : Bool
  charterAndYouthMandatesOverseen : Bool
  presidentDesignatesDifferentVicePresidentsForEachMandate : Bool
  presidentInformsAssemblyPresidentAndAssemblyPresidentInformsAssembly : Bool
  deriving Repr

def RightsCommissionLeadershipFacts.section65RequirementsMet (facts : RightsCommissionLeadershipFacts) :
    Bool :=
  facts.presidentAndVicePresidentsServeExclusively && facts.charterAndYouthMandatesOverseen &&
    facts.presidentDesignatesDifferentVicePresidentsForEachMandate &&
    facts.presidentInformsAssemblyPresidentAndAssemblyPresidentInformsAssembly

inductive RightsCommissionPresidentDelegationSubject where
  | section61
  | section62SecondOrThirdParagraph
  | section77FirstParagraph
  | other
  deriving Repr, DecidableEq

/-- The president manages the commission subject to regulations and presides at its sittings. -/
def section66PresidentMayExerciseDelegatedPower (subject : RightsCommissionPresidentDelegationSubject)
    (commissionDelegated : Bool) : Bool :=
  subject != .other && commissionDelegated

inductive RightsCommissionTemporaryPresident where
  | vicePresidentDesignatedByGovernment
  | otherVicePresident
  | anotherMemberDesignatedByGovernment
  | noTemporaryAppointmentRequired
  deriving Repr, DecidableEq

def section67TemporaryReplacement
    (presidentAbsentUnableOrVacant designatedVicePresidentAvailable otherVicePresidentAvailable :
      Bool) : RightsCommissionTemporaryPresident :=
  if !presidentAbsentUnableOrVacant then .noTemporaryAppointmentRequired
  else if designatedVicePresidentAvailable then .vicePresidentDesignatedByGovernment
  else if otherVicePresidentAvailable then .otherVicePresident
  else .anotherMemberDesignatedByGovernment

inductive RightsCommissionImmunityActor where
  | commission
  | member
  | mandatary
  | staff
  | other
  deriving Repr, DecidableEq

def section68ProtectedAgainstProceedings (actor : RightsCommissionImmunityActor)
    (actOrOmissionInGoodFaithAndPerformanceOfDuties : Bool) : Bool :=
  actor != .other && actOrOmissionInGoodFaithAndPerformanceOfDuties

/-- The inquiry regime also confers commissioners' immunity. -/
def section68InquiryCommissionersPowersApply (actor : RightsCommissionImmunityActor)
    (forInvestigation exercisingPowerToOrderImprisonment : Bool) : Bool :=
  actor != .other && forInvestigation && !exercisingPowerToOrderImprisonment

inductive RightsCommissionSeatCity where
  | quebecCity
  | montreal
  deriving Repr, DecidableEq

def section69SeatOrderEffective (publishedInGazetteOfficielleDuQuebec : Bool) : Bool :=
  publishedInGazetteOfficielleDuQuebec

def section69AdditionalOfficeRequiredIn : RightsCommissionSeatCity → RightsCommissionSeatCity
  | .quebecCity => .montreal
  | .montreal => .quebecCity

def section69MayEstablishOfficeOrHoldSitting (locationInQuebec : Bool) : Bool :=
  locationInQuebec

end QuebecLaw.CharterRights
