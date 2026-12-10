namespace QuebecLaw.Cooperatives.CapitalSharesAndMembership

def thirdPartyInvocationBarred32 (claimsActOutsideObjectsOrPowers : Prop) : Prop :=
  claimsActOutsideObjectsOrPowers

def headOfficeMove33 (headOfficeRemainsInQuebec generalMeetingOrBoardAuthorizedUnderBylaw
    declarationFiledUnderPublicityAct : Prop) : Prop :=
  headOfficeRemainsInQuebec ∧ generalMeetingOrBoardAuthorizedUnderBylaw ∧ declarationFiledUnderPublicityAct

inductive CapitalShare37 where
  | common | preferred
  deriving DecidableEq

def capitalIsVariable37 : Bool := true

def financialBar38 (insolventOrWouldBecomeInsolvent boardShowsPossibleAdverseFinancialEffect
    wouldBreachFinancialAssistanceUndertakings : Prop) : Prop :=
  insolventOrWouldBecomeInsolvent ∨ boardShowsPossibleAdverseFinancialEffect ∨
    wouldBreachFinancialAssistanceUndertakings

def presumedResignation381 (noBusinessOrActivityDuringPeriod noCommunicationDuringPeriod : Prop)
    (elapsedYears : Nat) : Prop :=
  noBusinessOrActivityDuringPeriod ∧ noCommunicationDuringPeriod ∧ 3 ≤ elapsedYears

def commonRepaymentRequired381 (death resignation expulsion financialBar : Prop) : Prop :=
  (death ∨ resignation ∨ expulsion) ∧ ¬ financialBar

def membershipRightFromShares382 (lawfulRepaymentApplication : Prop) : Prop :=
  lawfulRepaymentApplication

def shareholderCapacityShield3821 (solelyInShareholderCapacity exceptionUnder62 : Prop) : Prop :=
  solelyInShareholderCapacity ∧ ¬ exceptionUnder62

def qualifyingShares383 (held requiredUnderBylaw : Nat) (paymentTermsSatisfied : Prop) : Prop :=
  requiredUnderBylaw ≤ held ∧ paymentTermsSatisfied

def commonTransfer39 (boardApproved additionalBylawTermsMet : Prop) : Prop :=
  boardApproved ∧ additionalBylawTermsMet

def commonSharePriceDollars41 : Nat := 10

def commonShareInterestPayable42 : Bool := false

def qualifyingShareConfiscation43 (registeredMailDemand unpaidAtTwoMonths : Prop)
    (arrearsYearsAtDemand : Nat) : Prop :=
  registeredMailDemand ∧ unpaidAtTwoMonths ∧ 2 ≤ arrearsYearsAtDemand

def expulsionFollows43 (qualifyingSharesConfiscatedUnderSection : Prop) : Prop :=
  qualifyingSharesConfiscatedUnderSection

def discretionaryCommonRepayment44 (memberRequests nonQualifyingCommonShares noFinancialBar
    meetsBylawConditions : Prop) : Prop :=
  memberRequests ∧ nonQualifyingCommonShares ∧ noFinancialBar ∧ meetsBylawConditions

def maySetCommonRepaymentOrder45 (byBylaw : Prop) : Prop := byBylaw

def preferredIssue46 (boardIssues bylawAuthorizes compliesWithSecuritiesAct recipientPersonOrPartnership :
    Prop) : Prop :=
  boardIssues ∧ bylawAuthorizes ∧ compliesWithSecuritiesAct ∧ recipientPersonOrPartnership

def preferredTransfer46 (registeredShare boardApproved additionalTermsSatisfied : Prop) : Prop :=
  registeredShare ∧ boardApproved ∧ additionalTermsSatisfied

def defaultClassVote46 (favor cast : Nat) : Prop :=
  0 < cast ∧ favor ≤ cast ∧ 2 * cast ≤ 3 * favor

def preferredCertificate47 (statesAllRequiredCharacteristics
    attachedToCopyOfCharacteristicsResolution : Prop) : Prop :=
  statesAllRequiredCharacteristics ∨ attachedToCopyOfCharacteristicsResolution

def prematurePreferredEntitlement48 (elapsedYearsSinceIssue : Nat) : Prop :=
  elapsedYearsSinceIssue < 3

inductive PreferredMembershipRight49 where
  | meetingNotice | attendance | vote | office
  deriving DecidableEq

def preferredShareConfers49 (_ : PreferredMembershipRight49) : Bool := false

def annualShareholderDisclosure495 (allRequiredInformation annual
    communicatedOrAvailableAtIndicatedLocation : Prop) : Prop :=
  allRequiredInformation ∧ annual ∧ communicatedOrAvailableAtIndicatedLocation

def memberNoticeSatisfiesDelivery495 (informationDocumentAttachedToAnnualMeetingNotice : Prop) :
    Prop := informationDocumentAttachedToAnnualMeetingNotice

def initiationFeeBarred50 (admittedAsMemberOrAuxiliary : Prop) : Prop :=
  admittedAsMemberOrAuxiliary

def membershipConditions51 (canActuallyUseServices applies subscribedAndPaidQualifyingShares
    undertakesBylaws admittedByBoard founder : Prop) : Prop :=
  canActuallyUseServices ∧ subscribedAndPaidQualifyingShares ∧ undertakesBylaws ∧
    (founder ∨ (applies ∧ admittedByBoard))

def minorMembershipAllowed511 (cooperativeObjectConcernsMinor : Prop) : Prop :=
  cooperativeObjectConcernsMinor

def minorDeemedAdultForMembership511 (cooperativeObjectConcernsMinor : Prop) (age : Nat) : Prop :=
  cooperativeObjectConcernsMinor ∧ 14 ≤ age

def maySetRecruitmentScope512 (territoryOrGroup definedByBylaw : Prop) : Prop :=
  territoryOrGroup ∧ definedByBylaw

def founderHasMemberStatus513 (founder : Prop) : Prop := founder

def membershipCountSatisfies513 (actual minimumFounders : Nat) : Prop := minimumFounders ≤ actual

def auxiliaryClassAndAdmission52 (bylawSetsClassConditionsRightsAndObligations bylawSpecifiesReasons
    applicantCanActuallyUseServices : Prop) : Prop :=
  bylawSetsClassConditionsRightsAndObligations ∧ bylawSpecifiesReasons ∧ applicantCanActuallyUseServices

def auxiliaryMayVote52 : Bool := false

def auxiliaryEligibleForOffice52 : Bool := false

def auxiliaryReferenceList521 : List String :=
  ["4(1)", "4(5)", "4(6)", "4(7)", "27(5)", "28(1)(2)", "38.1", "38.2", "43",
   "44", "51.1", "51.2", "55", "56", "57", "58", "59", "60", "90(6)", "90(7)",
   "128", "132(3)", "140", "152", "193.1", "193.3", "219.1", "220", "221.1", "221.6", "224.1"]

def auxiliaryRuleApplies521 (underSection52Bylaw expresslyApplies : Prop) (reference : String) : Prop :=
  underSection52Bylaw ∨ expresslyApplies ∨ reference ∈ auxiliaryReferenceList521

end QuebecLaw.Cooperatives.CapitalSharesAndMembership
