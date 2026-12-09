namespace QuebecLaw.Successions

def article707CapacityAssessmentTime (timeWillMade : Nat) : Nat :=
  timeWillMade

def article708MinorMayDisposeByWill (propertyOfLittleValue : Bool) : Bool :=
  propertyOfLittleValue

def article709CourtMayConfirmWill
    (testatorOfFullAge underTutorshipAtMaking protectionMandateHomologatedAtMaking
      dispositionsAndCircumstancesAllowConfirmation : Bool) : Bool :=
  testatorOfFullAge &&
    (underTutorshipAtMaking || protectionMandateHomologatedAtMaking) &&
    dispositionsAndCircumstancesAllowConfirmation

def article711RepresentativeProhibitedFromMakingWill
    (tutorOrMandatary actingOnBehalfOfRepresentedPerson : Bool) : Bool :=
  tutorOrMandatary && actingOnBehalfOfRepresentedPerson

inductive TestamentaryForm where
  | notarial
  | holograph
  | witnessed
  deriving DecidableEq, Repr

def article712FormAllowed (form : Option TestamentaryForm) : Bool :=
  form.isSome

def article713FormValidity
    (originalFormalitiesMet anotherFormValidityRequirementsMet : Bool) : Bool :=
  originalFormalitiesMet || anotherFormValidityRequirementsMet

def article714DefectiveFormMayStand
    (form : TestamentaryForm) (essentialRequirementsMet
      unquestionablyAndUnequivocallyContainsLastWishes : Bool) : Bool :=
  match form with
  | .notarial => false
  | .holograph | .witnessed =>
    essentialRequirementsMet && unquestionablyAndUnequivocallyContainsLastWishes

def article715FormalityMayConditionValidity (requiredByLaw : Bool) : Bool :=
  requiredByLaw

def article716NotarialWillFormalitiesMet
    (executedInMinuteByNotary twoWitnessesRequired : Bool) (witnessCount : Nat)
    (dateNoted placeNoted : Bool) : Bool :=
  executedInMinuteByNotary && witnessCount == (if twoWitnessesRequired then 2 else 1) &&
    dateNoted && placeNoted

end QuebecLaw.Successions
