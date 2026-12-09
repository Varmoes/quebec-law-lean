namespace QuebecLaw.Family

inductive Article541_20InitialFiliationRoute where
  | acknowledgmentOrBlood
  | spousalPresumptionRegardingPersonWhoGaveBirth
  | thirdPersonContributorForParentalProject
  deriving Repr, DecidableEq

/-- The result concerns whether a route is available under article 541.20
when a prior condition for legal establishment was unmet. -/
def article541_20InitialFiliationRouteAvailable
    (priorConditionForLegalEstablishmentUnmet : Bool)
    (route : Article541_20InitialFiliationRoute) : Bool :=
  priorConditionForLegalEstablishmentUnmet && route == .acknowledgmentOrBlood

def article541_20OnlyCourtMayChangeFiliation
    (priorConditionForLegalEstablishmentUnmet : Bool) : Bool :=
  priorConditionForLegalEstablishmentUnmet

/-- The elapsed days are supplied using the applicable court time-computation rules. -/
def article541_20ApplicationWithinAllowedTime (daysSinceBirth : Nat)
    (exceptionalCircumstances : Bool) : Bool :=
  decide (daysSinceBirth ≤ 60) || exceptionalCircumstances

inductive JudicialSurrogacyProjectParties where
  | personAlone
  | bothSpouses
  deriving Repr, DecidableEq

inductive JudicialSurrogacyConsentFinding where
  | consentEstablished
  | deemedUnderArticle541_23
  | presumedUnderArticle541_24
  | consentNotEstablished
  deriving Repr, DecidableEq

inductive Article541_21JudicialDisposition where
  | confirmsProjectAndEstablishesExclusiveFiliationFromBirth (parties : JudicialSurrogacyProjectParties)
  | declaresProjectNullAndDismissesApplication
  deriving Repr, DecidableEq

/-- The consent finding concerns both extinguishing the prior filiation as
though it never existed and establishing the intended filiation. The court
assesses the other general conditions separately. -/
def article541_21JudicialDisposition
    (otherGeneralConditionsMet : Bool) (consent : JudicialSurrogacyConsentFinding)
    (parties : JudicialSurrogacyProjectParties) : Article541_21JudicialDisposition :=
  if otherGeneralConditionsMet && consent != .consentNotEstablished then
    .confirmsProjectAndEstablishesExclusiveFiliationFromBirth parties
  else .declaresProjectNullAndDismissesApplication

inductive Article541_22IntendedPartyCircumstance where
  | death
  | inabilityToAct
  | disappearance
  deriving Repr, DecidableEq

def article541_22FiliationChangeProceedsDespiteCircumstance
    (changeOtherwiseOrderedInFavourOfParentalProjectParties : Bool)
    (_circumstance : Article541_22IntendedPartyCircumstance) : Bool :=
  changeOtherwiseOrderedInFavourOfParentalProjectParties

inductive Article541_23BirthPersonsCircumstance where
  | died
  | becameIncapableOfGivingConsent
  deriving Repr, DecidableEq

def article541_23ConsentDeemed
    (_circumstance : Article541_23BirthPersonsCircumstance)
    (occurredBeforeWillRegardingFiliationExpressed : Bool) (elapsedDaysSinceBirth : Nat) :
    Bool :=
  occurredBeforeWillRegardingFiliationExpressed && decide (30 ≤ elapsedDaysSinceBirth)

def article541_24ConsentPresumed
    (personWhoGaveBirthDisappearedWithoutChild
      disappearedBeforeWillRegardingFiliationExpressed : Bool) (elapsedDaysSinceBirth : Nat) :
    Bool :=
  personWhoGaveBirthDisappearedWithoutChild && disappearedBeforeWillRegardingFiliationExpressed &&
    decide (30 ≤ elapsedDaysSinceBirth)

inductive Article541_25BirthPersonsRepresentative where
  | advocate
  | notary
  deriving Repr, DecidableEq

inductive Article541_25FeeResponsibility where
  | personAlone
  | bothSpousesSolidarily
  deriving Repr, DecidableEq

/-- For a court hearing a filiation application related to the project, where
an assessment of the birth person's representative's fees is needed. -/
def article541_25CourtRulesOnFees
    (courtSeizedOfRelatedFiliationApplication feeRulingNeeded : Bool)
    (_representative : Article541_25BirthPersonsRepresentative)
    (parties : JudicialSurrogacyProjectParties) : Option Article541_25FeeResponsibility :=
  if courtSeizedOfRelatedFiliationApplication && feeRulingNeeded then
    some (match parties with
      | .personAlone => .personAlone
      | .bothSpouses => .bothSpousesSolidarily)
  else none

end QuebecLaw.Family
