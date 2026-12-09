namespace QuebecLaw.PrivateInternationalLaw

def article3164GeneralForeignJurisdiction
    (correspondingQuebecJurisdictionRuleSatisfied substantialConnectionWithForeignState : Bool) :
    Bool :=
  correspondingQuebecJurisdictionRuleSatisfied && substantialConnectionWithForeignState

def article3165ForeignJurisdictionExcluded
    (quebecLawGrantsQuebecExclusiveJurisdiction
      quebecLawRecognizesOtherForeignAuthorityExclusiveJurisdiction
      quebecLawRecognizesExclusiveArbitrationAgreement : Bool) : Bool :=
  quebecLawGrantsQuebecExclusiveJurisdiction ||
    quebecLawRecognizesOtherForeignAuthorityExclusiveJurisdiction ||
    quebecLawRecognizesExclusiveArbitrationAgreement

def article3166FiliationForeignJurisdiction
    (childOrEitherParentDomiciledInState childOrEitherParentNationalOfState : Bool) : Bool :=
  childOrEitherParentDomiciledInState || childOrEitherParentNationalOfState

inductive ForeignUnionDissolutionKind where
  | divorce
  | civilUnionDissolution (renderingStateProvidesCivilUnion : Bool)
  deriving Repr, DecidableEq

structure ForeignUnionDissolutionJurisdictionFacts where
  eitherSpouseDomiciledInRenderingState : Bool
  eitherSpouseResidentThereAtLeastOneYearBeforeProceedings : Bool
  bothSpousesNationalsOfRenderingState : Bool
  /-- The other State must satisfy one of the connecting criteria in article 3167. -/
  decisionWouldBeRecognizedInAQualifyingState : Bool
  deriving Repr

def ForeignUnionDissolutionJurisdictionFacts.article3167ForeignJurisdiction
    (facts : ForeignUnionDissolutionJurisdictionFacts) (kind : ForeignUnionDissolutionKind) :
    Bool :=
  let institutionRecognized := match kind with
    | .divorce => true
    | .civilUnionDissolution provides => provides
  institutionRecognized &&
    (facts.eitherSpouseDomiciledInRenderingState ||
      facts.eitherSpouseResidentThereAtLeastOneYearBeforeProceedings ||
      facts.bothSpousesNationalsOfRenderingState ||
      facts.decisionWouldBeRecognizedInAQualifyingState)

structure ForeignPatrimonialJurisdictionFacts where
  defendantDomiciledInRenderingState : Bool
  defendantEstablishedInRenderingState : Bool
  disputeRelatesToActivitiesThere : Bool
  injurySufferedInRenderingState : Bool
  causalFaultActOrOmissionOccurredThere : Bool
  contractualObligationsToBePerformedThere : Bool
  partiesSubmittedSpecificLegalRelationshipDisputes : Bool
  wouldInvokeProtectedConsumerOrWorkerWaiverOfHomeJurisdiction : Bool
  /-- Submission independently established, without relying on the inopposable waiver. -/
  defendantSubmittedToForeignAuthority : Bool
  deriving Repr

/-- Tests the listed article 3168 grounds, leaving other recognition conditions separate. -/
def ForeignPatrimonialJurisdictionFacts.article3168ForeignJurisdiction
    (facts : ForeignPatrimonialJurisdictionFacts) : Bool :=
  facts.defendantDomiciledInRenderingState ||
    (facts.defendantEstablishedInRenderingState && facts.disputeRelatesToActivitiesThere) ||
    (facts.injurySufferedInRenderingState && facts.causalFaultActOrOmissionOccurredThere) ||
    facts.contractualObligationsToBePerformedThere ||
    (facts.partiesSubmittedSpecificLegalRelationshipDisputes &&
      !facts.wouldInvokeProtectedConsumerOrWorkerWaiverOfHomeJurisdiction) ||
    facts.defendantSubmittedToForeignAuthority

end QuebecLaw.PrivateInternationalLaw
