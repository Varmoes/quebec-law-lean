namespace QuebecLaw.ProfessionalCode.DefinitionsAndScope

/-- Professional Code, s. 1(a)–(b). The caller supplies the statutory
constitution and the establishment of the board. -/
def isProfessionalOrder (listedInScheduleI constitutedUnderCode : Prop) : Prop :=
  listedInScheduleI ∨ constitutedUnderCode

def isOrderBoard (establishedWithinProfessionalOrder : Prop) : Prop :=
  establishedWithinProfessionalOrder

/-- Section 1(c). The permit and the roll entry must concern the same order. -/
def isMemberOfOrder (holdsPermitFromOrder enteredOnThatOrderRoll : Prop) : Prop :=
  holdsPermitFromOrder ∧ enteredOnThatOrderRoll

inductive PermissionScope where
  | exclusivePracticeAndReservedTitle
  | reservedTitleOnly
  deriving DecidableEq, Repr

/-- Section 1(f). The scope of the permit depends on its category. The
permit's use is subject to roll entry. -/
def permitMayBeUsed (issuedUnderCodeAndLanguageCharter enteredOnIssuingOrderRoll : Prop) : Prop :=
  issuedUnderCodeAndLanguageCharter ∧ enteredOnIssuingOrderRoll

def permitsExclusivePractice : PermissionScope → Bool
  | .exclusivePracticeAndReservedTitle => true
  | .reservedTitleOnly => false

/-- Section 1(g). Special authorization is time-limited and applies to a
person who lacks the permit. Its permitted scope is determined separately. -/
def specialAuthorizationMayBeUsed (grantedUnderCode lacksPermit withinAuthorizedTerm : Prop) :
    Prop :=
  grantedUnderCode ∧ lacksPermit ∧ withinAuthorizedTerm

/-- Section 2. Scope of a particular Code provision given its verified
version and any inconsistent provision governing the facts. -/
def codeProvisionApplies (governingVersionVerified concernsProfessionalOrderOrMember
    inconsistentSpecialAct inconsistentSection27LettersPatent
    inconsistentSection272IntegrationOrAmalgamationOrder : Prop) : Prop :=
  governingVersionVerified ∧ concernsProfessionalOrderOrMember ∧
    ¬ inconsistentSpecialAct ∧ ¬ inconsistentSection27LettersPatent ∧
    ¬ inconsistentSection272IntegrationOrAmalgamationOrder

end QuebecLaw.ProfessionalCode.DefinitionsAndScope
