namespace QuebecLaw.Interpretation

/-- Section 56(1). The office-holder's powers or jurisdiction must cover the place. -/
def namedOfficialHasLocalAuthority (powersOrJurisdictionExtendToPlace : Bool) : Bool :=
  powersOrJurisdictionExtendToPlace

inductive OfficialAuthorityRecipient where
  | successor
  | deputy (compatibleWithDeputysOffice : Bool)
  | other

/-- Section 56(2). -/
def officialDutyOrPowerTransfers
    (imposedOrConferredInOfficialCapacity : Bool) (recipient : OfficialAuthorityRecipient) :
    Bool :=
  imposedOrConferredInOfficialCapacity && match recipient with
    | .successor => true
    | .deputy compatible => compatible
    | .other => false

/-- Section 57. -/
def authorizationCarriesImpliedPower (actionAuthorized powerNecessaryForAction : Bool) : Bool :=
  actionAuthorized && powerNecessaryForAction

/-- Section 58. The prescribed form is adapted to solemn affirmation. -/
def oathMayBeExpressedBySolemnAffirmation : Bool := true

inductive DefaultOathAdministrator where
  | judgeOrMagistrate (hasLocalJurisdiction : Bool)
  | commissioner (authorizedForOath hasLocalJurisdiction : Bool)
  | notary
  | other

def defaultOathAdministrationAndCertificationAuthorized
    (administrator : DefaultOathAdministrator) (specialRuleApplies : Bool) : Bool :=
  !specialRuleApplies && match administrator with
    | .judgeOrMagistrate localJurisdiction => localJurisdiction
    | .commissioner authorized localJurisdiction => authorized && localJurisdiction
    | .notary => true
    | .other => false

/-- Section 59. The denominator is all persons prescribed to perform the act. -/
def statutoryActMayBePerformedByMajority
    (numberRequired numberActing : Nat) (specialRuleApplies : Bool) : Bool :=
  !specialRuleApplies &&
    decide (2 < numberRequired ∧ numberActing ≤ numberRequired ∧ numberRequired < 2 * numberActing)

/-- Section 60. A vacancy by itself does not dissolve a body with fixed membership. -/
def statutoryBodySurvivesVacancy
    (constitutedUnderActOfParliament fixedNumberOfMembers vacancyOccurred : Bool) : Bool :=
  constitutedUnderActOfParliament && fixedNumberOfMembers && vacancyOccurred

inductive DefaultStatutoryExpression where
  | crownOrSovereign
  | governorGeneral
  | lieutenantGovernor
  | governorGeneralInCouncil
  | lieutenantGovernorInCouncil
  | unitedKingdom
  | unitedStates
  | dominionOrCanada
  | union
  | lowerCanada
  | provinceStandingAlone
  | provincialActStatuteOrLaw
  | federalParliament
  | legislatureOrParliament
  | session
  | federalActsOrStatutes
  | unqualifiedActStatuteOrLaw
  | governmentOrExecutiveGovernment
  | lawOfficerOfCrown
  | departmentOrPublicOfficer (name : String)
  | commonName (name : String)
  | greatSeal
  | lieutenantGovernorsCommissionUnderStatuteOrOrder
  | proclamation
  | month
  | nowOrNext
  | bankruptcy
  | centin

inductive DefaultStatutoryMeaning where
  | sovereignOfUnitedKingdomCanadaOtherRealmsAndTerritoriesAndHeadOfCommonwealth
  | governorGeneralOfCanadaOrAdministrator
  | lieutenantGovernorOfQuebecOrAdministrator
  | federalAdministratorActingWithPrivyCouncilAdvice
  | quebecAdministratorActingWithExecutiveCouncilAdvice
  | unitedKingdomOfGreatBritainAndIreland
  | unitedStatesOfAmerica
  | dominionOfCanada
  | unionUnderBritishNorthAmericaActAndSubsequentActs
  | formerLowerCanadaNowQuebec
  | provinceOfQuebec
  | actStatuteOrLawOfQuebec
  | parliamentOfCanada
  | parliamentOfQuebec
  | parliamentarySessionIncludingOpeningAndProrogationDays
  | legislationPassedByParliamentOfCanada
  | legislationOfParliament
  | lieutenantGovernorAndQuebecExecutiveCouncil
  | quebecMinisterOfJustice
  | quebecDepartmentOrPublicOfficerOfSameName (name : String)
  | entityOrThingCommonlySoNamed (name : String)
  | greatSealOfQuebec
  | commissionUnderGreatSealInQueensName
  | proclamationUnderGreatSeal
  | calendarMonth
  | timeOfActsCommencement
  | conditionOfTraderWhoDiscontinuedPayments
  | centCoin
  deriving DecidableEq

/-- Section 61. Paragraphs 16 and 23 are handled by their separate classification predicates. -/
def defaultStatutoryMeaning (expression : DefaultStatutoryExpression)
    (specialProvisionToContrary : Bool) : Option DefaultStatutoryMeaning :=
  if specialProvisionToContrary then none else some (match expression with
    | .crownOrSovereign => .sovereignOfUnitedKingdomCanadaOtherRealmsAndTerritoriesAndHeadOfCommonwealth
    | .governorGeneral => .governorGeneralOfCanadaOrAdministrator
    | .lieutenantGovernor => .lieutenantGovernorOfQuebecOrAdministrator
    | .governorGeneralInCouncil => .federalAdministratorActingWithPrivyCouncilAdvice
    | .lieutenantGovernorInCouncil => .quebecAdministratorActingWithExecutiveCouncilAdvice
    | .unitedKingdom => .unitedKingdomOfGreatBritainAndIreland
    | .unitedStates => .unitedStatesOfAmerica
    | .dominionOrCanada => .dominionOfCanada
    | .union => .unionUnderBritishNorthAmericaActAndSubsequentActs
    | .lowerCanada => .formerLowerCanadaNowQuebec
    | .provinceStandingAlone => .provinceOfQuebec
    | .provincialActStatuteOrLaw => .actStatuteOrLawOfQuebec
    | .federalParliament => .parliamentOfCanada
    | .legislatureOrParliament => .parliamentOfQuebec
    | .session => .parliamentarySessionIncludingOpeningAndProrogationDays
    | .federalActsOrStatutes => .legislationPassedByParliamentOfCanada
    | .unqualifiedActStatuteOrLaw => .legislationOfParliament
    | .governmentOrExecutiveGovernment => .lieutenantGovernorAndQuebecExecutiveCouncil
    | .lawOfficerOfCrown => .quebecMinisterOfJustice
    | .departmentOrPublicOfficer name => .quebecDepartmentOrPublicOfficerOfSameName name
    | .commonName name => .entityOrThingCommonlySoNamed name
    | .greatSeal => .greatSealOfQuebec
    | .lieutenantGovernorsCommissionUnderStatuteOrOrder => .commissionUnderGreatSealInQueensName
    | .proclamation => .proclamationUnderGreatSeal
    | .month => .calendarMonth
    | .nowOrNext => .timeOfActsCommencement
    | .bankruptcy => .conditionOfTraderWhoDiscontinuedPayments
    | .centin => .centCoin)

inductive PersonTermCategory where
  | naturalPerson
  | legalPerson
  | heir
  | legalRepresentative
  | other

/-- Section 61(16). -/
def includedInDefaultStatutoryPerson
    (category : PersonTermCategory) (inconsistentWithStatuteOrSpecialCircumstances : Bool) :
    Bool :=
  !inconsistentWithStatuteOrSpecialCircumstances && match category with
    | .other => false
    | _ => true

structure StatutoryHolidayFacts where
  month : Nat
  day : Nat
  sunday : Bool
  monday : Bool
  goodFriday : Bool
  easterMonday : Bool
  julyFirstFallsOnSunday : Bool
  proclaimedSovereignsBirthday : Bool
  proclaimedOrOrderedPublicHolidayOrThanksgiving : Bool

/-- Section 61(23). Calendar facts must be supplied consistently. -/
def StatutoryHolidayFacts.isDefaultHoliday
    (date : StatutoryHolidayFacts) (specialProvisionToContrary : Bool) : Bool :=
  !specialProvisionToContrary &&
    (date.sunday || date.goodFriday || date.easterMonday || date.proclaimedSovereignsBirthday ||
      date.proclaimedOrOrderedPublicHolidayOrThanksgiving ||
      decide ((date.month = 1 ∧ date.day = 1) ∨ (date.month = 6 ∧ date.day = 24) ∨
        (date.month = 7 ∧ date.day = if date.julyFirstFallsOnSunday then 2 else 1) ∨
        (date.month = 9 ∧ date.monday = true ∧ 1 ≤ date.day ∧ date.day ≤ 7) ∨
        (date.month = 10 ∧ date.monday = true ∧ 8 ≤ date.day ∧ date.day ≤ 14) ∨
        (date.month = 12 ∧ date.day = 25)))

/-- Section 61.1. Public representation as a couple is separate from shared life,
    and a contrary legal duration requirement is supplied as a condition. -/
def personsAreDeFactoSpousesUnderInterpretationAct
    (shareCommunityOfLife publiclyRepresentAsCouple contraryDurationRuleSatisfiedIfApplicable :
      Bool) : Bool :=
  shareCommunityOfLife && publiclyRepresentAsCouple && contraryDurationRuleSatisfiedIfApplicable

def defaultStatutorySpouse
    (married civilUnion deFacto contextualExclusionOfDeFactoSpouse : Bool) : Bool :=
  married || civilUnion || (deFacto && !contextualExclusionOfDeFactoSpouse)

def communityOfLifePresumedUnderSection61_1
    (communityOfLifeDisputed legalRecognitionCriterionAbsent
      cohabitedAtLeastOneYear becameParentsOfSameChild : Bool) : Bool :=
  communityOfLifeDisputed && legalRecognitionCriterionAbsent &&
    (cohabitedAtLeastOneYear || becameParentsOfSameChild)

/-- Section 61.2. Applies to the listed and similar expressions. -/
def parentIncludedUnderSection61_2
    (qualifyingExpression specialContraryProvision filiationEstablishedUnderCivilCode : Bool) :
    Bool :=
  qualifyingExpression && !specialContraryProvision && filiationEstablishedUnderCivilCode

end QuebecLaw.Interpretation
