namespace QuebecLaw.Property

inductive AdministrationAuthorization where
  | beneficiary
  | court (beneficiaryPrevented : Bool)
  | none
  deriving Repr, DecidableEq

def AdministrationAuthorization.valid : AdministrationAuthorization → Bool
  | .beneficiary => true
  | .court prevented => prevented
  | .none => false

def article1303MustContinueUseOrOperation (propertyProducesFruitsAndRevenues : Bool) : Bool :=
  propertyProducesFruitsAndRevenues

def article1303ChangeDestinationPermitted (authorization : AdministrationAuthorization) : Bool :=
  authorization.valid

def article1304InvestmentCompliant (administeredMoneyInvested
    presumedSoundInvestmentRulesFollowed : Bool) : Bool :=
  administeredMoneyInvested && presumedSoundInvestmentRulesFollowed

inductive Article1304InvestmentOrigin where
  | madeBeforeTakingOffice
  | madeByAdministrator
  deriving Repr, DecidableEq

def article1304ChangeableInvestments : List Article1304InvestmentOrigin :=
  [.madeBeforeTakingOffice, .madeByAdministrator]

inductive Article1305Transaction where
  | onerousAlienation
  | hypothec
  deriving Repr, DecidableEq

def article1305TransactionPermitted (transaction : Article1305Transaction)
    (necessaryForDebtsOrdinaryUseOrValue propertyPerishableOrLikelyToDepreciateRapidly : Bool)
    (authorization : AdministrationAuthorization) : Bool :=
  (necessaryForDebtsOrdinaryUseOrValue && authorization.valid) ||
    (transaction == .onerousAlienation && propertyPerishableOrLikelyToDepreciateRapidly)

inductive Article1306FullAdministrationObjective where
  | preserveAndMakeProductive
  | increasePatrimony
  | secureAppropriation
  deriving Repr, DecidableEq

def article1306ObjectiveRequired (_objective : Article1306FullAdministrationObjective)
    (beneficiaryInterestOrTrustPurposeRequires : Bool) : Bool :=
  beneficiaryInterestOrTrustPurposeRequires

inductive Article1307FullAdministrationAct where
  | onerousAlienation
  | encumbranceWithRealRight
  | changeOfDestination
  | investment
  | otherNecessaryOrUsefulAct
  deriving Repr, DecidableEq

def article1307ActPermitted (_act : Article1307FullAdministrationAct)
    (servesPerformanceOfFullAdministrationObligations : Bool) : Bool :=
  servesPerformanceOfFullAdministrationObligations

def article1308DutiesAndPowersRespected (lawObligationsMet constitutingActObligationsMet
    stayedWithinPowers : Bool) : Bool :=
  lawObligationsMet && constitutingActObligationsMet && stayedWithinPowers

inductive Article1308LossCause where
  | superiorForce
  | ageOfProperty
  | perishability
  | normalAndAuthorizedUse
  | other
  deriving Repr, DecidableEq

def article1308ExemptFromLiabilityForLoss (cause : Article1308LossCause) : Bool :=
  cause != .other

structure Article1309Conduct where
  prudent : Bool
  diligent : Bool
  honest : Bool
  faithful : Bool
  servesBestInterestOfBeneficiaryOrPurpose : Bool
  deriving Repr

def article1309ConductCompliant (conduct : Article1309Conduct) : Bool :=
  conduct.prudent && conduct.diligent && conduct.honest && conduct.faithful &&
    conduct.servesBestInterestOfBeneficiaryOrPurpose

structure Article1310Conduct where
  actsInOwnInterest : Bool
  actsInThirdPersonsInterest : Bool
  personalInterestConflictsWithDuties : Bool
  administratorIsBeneficiary : Bool
  actsInCommonInterestWithEqualConsideration : Bool
  deriving Repr

def article1310ConductCompliant (facts : Article1310Conduct) : Bool :=
  !facts.actsInThirdPersonsInterest && !facts.personalInterestConflictsWithDuties &&
    if facts.administratorIsBeneficiary then facts.actsInCommonInterestWithEqualConsideration
    else !facts.actsInOwnInterest

inductive Article1311DisclosureSubject where
  | enterpriseInterest (couldCreateConflict : Bool)
  | rightAgainstBeneficiaryOrInProperty
  | other
  deriving Repr, DecidableEq

inductive Article1311DisclosureRecipient where
  | beneficiary
  | legallyDesignatedTrustSupervisor
  deriving Repr, DecidableEq

def article1311DisclosureRequired (subject : Article1311DisclosureSubject)
    (derivesFromActCreatingAdministration concernsPropertyOfSupervisedTrust : Bool) :
    Option Article1311DisclosureRecipient :=
  let covered := match subject with
    | .enterpriseInterest conflict => conflict
    | .rightAgainstBeneficiaryOrInProperty => true
    | .other => false
  if derivesFromActCreatingAdministration || !covered then none
  else if concernsPropertyOfSupervisedTrust then some .legallyDesignatedTrustSupervisor
  else some .beneficiary

def article1311DisclosureCompliant (withoutDelay indicatedNatureAndValueWhereApplicable : Bool) :
    Bool :=
  withoutDelay && indicatedNatureAndValueWhereApplicable

inductive Article1312Transaction where
  | contractAffectingAdministeredProperty
  | acquireRightInPropertyOrAgainstBeneficiary (bySuccession : Bool)
  deriving Repr, DecidableEq

def article1312TransactionPermitted (transaction : Article1312Transaction)
    (expressBeneficiaryAuthorization expressCourtAuthorization
      beneficiaryPreventedOrIndeterminate : Bool) : Bool :=
  transaction == .acquireRightInPropertyOrAgainstBeneficiary true ||
    expressBeneficiaryAuthorization ||
    (expressCourtAuthorization && beneficiaryPreventedOrIndeterminate)

def article1313PropertySeparationCompliant (mingledOwnAndAdministeredProperty : Bool) : Bool :=
  !mingledOwnAndAdministeredProperty

inductive Article1314PersonalUse where
  | administeredProperty
  | informationObtainedThroughAdministration
  deriving Repr, DecidableEq

def article1314UseForOwnBenefitPermitted (_use : Article1314PersonalUse)
    (beneficiaryConsents lawfulOrAuthorizedByConstitutingAct : Bool) : Bool :=
  beneficiaryConsents || lawfulOrAuthorizedByConstitutingAct

def article1315GratuitousDispositionPermitted (inherentInAdministration ofLittleValue
    servesBeneficiaryOrPurpose : Bool) : Bool :=
  inherentInAdministration || (ofLittleValue && servesBeneficiaryOrPurpose)

def article1315MayRenounceBeneficiaryOrPatrimonyRight (valuableConsideration : Bool) : Bool :=
  valuableConsideration

inductive Article1316ProceedingRole where
  | sue
  | beSued
  | intervene
  deriving Repr, DecidableEq

def article1316ProceedingAvailable (role : Article1316ProceedingRole)
    (connectedWithAdministration respectingAdministeredProperty : Bool) : Bool :=
  match role with
  | .sue | .beSued => connectedWithAdministration
  | .intervene => respectingAdministeredProperty

def article1317ImpartialityDutyDischarged (severalConcurrentOrSuccessiveBeneficiaries
    impartial takingRespectiveRightsIntoAccount : Bool) : Bool :=
  !severalConcurrentOrSuccessiveBeneficiaries || (impartial && takingRespectiveRightsIntoAccount)

inductive Article1318ReductionGround where
  | circumstancesOfAssumingAdministration
  | actsGratuitously
  | minor
  | adultUnderTutorshipOrProtectionMandate
  | none
  deriving Repr, DecidableEq

def article1318CourtMayReduce (ground : Article1318ReductionGround) : Bool :=
  ground != .none

inductive Article1319ContractName where
  | beneficiary
  | trustPatrimony
  | own
  deriving Repr, DecidableEq

inductive Article1319PersonalLiability where
  | excludedToContractingThirdPersons
  | remainsSubjectToThirdPersonsOtherRights
  | outsideWithinPowersRule
  deriving Repr, DecidableEq

def article1319PersonalLiability (name : Article1319ContractName) (withinPowers : Bool) :
    Article1319PersonalLiability :=
  match name with
  | .own => .remainsSubjectToThirdPersonsOtherRights
  | .beneficiary | .trustPatrimony =>
      if withinPowers then .excludedToContractingThirdPersons else .outsideWithinPowersRule

def article1320ExcessPowersLiability (powersExceeded contractingThirdPersonSufficientlyAware
    beneficiaryExpresslyOrTacitlyRatified : Bool) : Bool :=
  powersExceeded && !contractingThirdPersonSufficientlyAware &&
    !beneficiaryExpresslyOrTacitlyRatified

end QuebecLaw.Property
