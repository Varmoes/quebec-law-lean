namespace QuebecLaw.Obligations

inductive SimulationContract where
  | apparent
  | counterLetter
  deriving Repr, DecidableEq

/-- Which contract prevails between parties who agree to express their true intent in secret. -/
def article1451PrevailingContract (agreedToExpressTrueIntentInCounterLetter : Bool) :
    Option SimulationContract :=
  if agreedToExpressTrueIntentInCounterLetter then some .counterLetter else none

/-- Under art. 1452, a good-faith third person may rely on either contract according to their interest. -/
def article1452MayRelyOn (_contract : SimulationContract)
    (thirdPersonInGoodFaith relianceServesTheirInterest : Bool) : Bool :=
  thirdPersonInGoodFaith && relianceServesTheirInterest

/-- This comparison applies to conflicting interests of two good-faith third persons. -/
def article1452Preference (first second : SimulationContract)
    (firstInGoodFaith secondInGoodFaith interestsConflict : Bool) : Option SimulationContract :=
  if firstInGoodFaith && secondInGoodFaith && interestsConflict then
    match first, second with
    | .apparent, .counterLetter | .counterLetter, .apparent => some .apparent
    | _, _ => none
  else
    none

inductive Article1453PropertySpecification where
  | certainAndDeterminate
  | universality
  | determinedOnlyAsToKind
  deriving Repr, DecidableEq

/--
Under an otherwise valid transfer of a real right, notification of
individualization is required for property determined only as to kind.
-/
def article1453RightVested (property : Article1453PropertySpecification)
    (contractFormed acquirerNotifiedOfIndividualization : Bool) : Bool :=
  contractFormed && match property with
    | .certainAndDeterminate | .universality => true
    | .determinedOnlyAsToKind => acquirerNotifiedOfIndividualization

theorem article1453_rightInGenericPropertyVested_iff (formed notified : Bool) :
    article1453RightVested .determinedOnlyAsToKind formed notified = true ↔
      formed = true ∧ notified = true := by
  simp [article1453RightVested]

/-- The test for a candidate in successive transfers of the same real right in the same movable. -/
def article1454AcquirerVested (acquirerInGoodFaith acquirerFirstGivenPossession : Bool) :
    Bool :=
  acquirerInGoodFaith && acquirerFirstGivenPossession

/-- Whether the publication rules have been met for the immovable real right at issue. -/
def article1455PublicationRequirementMet (publicationRulesSatisfied : Bool) : Bool :=
  publicationRulesSatisfied

inductive Article1456RiskRule where
  | deliveryDebtorBearsRisk
  | propertyBookRules
  deriving Repr, DecidableEq

/-- Fruits and revenues are principally governed by the Book on Property. -/
def article1456RiskRule (propertyDelivered : Bool) : Article1456RiskRule :=
  if propertyDelivered then .propertyBookRules else .deliveryDebtorBearsRisk

inductive CivilInjuryKind where
  | bodily
  | moral
  | material
  deriving Repr, DecidableEq

structure Article1457PersonalFaultFacts where
  personEndowedWithReason : Bool
  breachedApplicableRuleOfConduct : Bool
  injuryCausedToAnotherByFault : Option CivilInjuryKind
  deriving Repr

def Article1457PersonalFaultFacts.mustMakeReparation (facts : Article1457PersonalFaultFacts) :
    Bool :=
  facts.personEndowedWithReason && facts.breachedApplicableRuleOfConduct &&
    facts.injuryCausedToAnotherByFault.isSome

theorem Article1457PersonalFaultFacts.mustMakeReparation_iff
    (facts : Article1457PersonalFaultFacts) :
    facts.mustMakeReparation = true ↔
      facts.personEndowedWithReason = true ∧ facts.breachedApplicableRuleOfConduct = true ∧
        facts.injuryCausedToAnotherByFault.isSome = true := by
  simp [mustMakeReparation, and_assoc]

inductive Article1457OtherSource where
  | actOmissionOrFaultOfAnotherPerson
  | actOfThingInCustody
  deriving Repr, DecidableEq

/-- Art. 1457 also refers to specific regimes for other persons and things in custody. -/
def article1457OtherSourceReparation (_source : Article1457OtherSource)
    (injuryCausedToAnother : Option CivilInjuryKind) (specialRegimeRequirementsMet : Bool) :
    Bool :=
  injuryCausedToAnother.isSome && specialRegimeRequirementsMet

inductive Article1458Effect where
  | reparationUnderContractualRegime
  | elementsNotEstablished
  deriving Repr, DecidableEq

/-- Neither party can opt into more favourable noncontractual rules in this case. -/
def article1458Effect (breachedContractualUndertaking : Bool)
    (injuryCausedToOtherPartyByBreach : Option CivilInjuryKind) : Article1458Effect :=
  if breachedContractualUndertaking && injuryCausedToOtherPartyByBreach.isSome then
    .reparationUnderContractualRegime
  else
    .elementsNotEstablished

inductive Article1459ParentalAuthority where
  | currentOverMinor
  | deprivedOfAuthority (minorsConductRelatedToEducationGiven : Bool)
  | outsideParentalAuthorityRule
  deriving Repr, DecidableEq

/--
The injury is classified as caused by a minor's act, omission or fault.
The defence is proof of no personal fault in custody, supervision or education.
-/
def article1459MustMakeReparation (authority : Article1459ParentalAuthority)
    (injuryCausedByMinorToAnother : Option CivilInjuryKind)
    (provedNoOwnFault : Bool) : Bool :=
  let covered := match authority with
    | .currentOverMinor => true
    | .deprivedOfAuthority related => related
    | .outsideParentalAuthorityRule => false
  covered && injuryCausedByMinorToAnother.isSome && !provedNoOwnFault

inductive Article1460Entrustment where
  | ordinary (provedNoOwnFault : Bool)
  | gratuitousOrForReward (ownFaultProved : Bool)
  | outsideEntrustmentRule
  deriving Repr, DecidableEq

/--
For a person without parental authority entrusted with custody, supervision
or education, the exceptional gratuitous or reward case requires proof of fault.
-/
def article1460MustMakeReparation (entrustment : Article1460Entrustment)
    (injuryCausedByMinorToAnother : Option CivilInjuryKind) : Bool :=
  let reparationGround := match entrustment with
    | .ordinary provedNoOwnFault => !provedNoOwnFault
    | .gratuitousOrForReward ownFaultProved => ownFaultProved
    | .outsideEntrustmentRule => false
  reparationGround && injuryCausedByMinorToAnother.isSome

theorem article1460_gratuitousOrRewardReparation_iff (faultProved : Bool)
    (injury : Option CivilInjuryKind) :
    article1460MustMakeReparation (.gratuitousOrForReward faultProved) injury = true ↔
      faultProved = true ∧ injury.isSome = true := by
  simp [article1460MustMakeReparation]

end QuebecLaw.Obligations
