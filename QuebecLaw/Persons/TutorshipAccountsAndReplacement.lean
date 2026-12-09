namespace QuebecLaw.Persons

inductive MinorTutorshipAccountRecipient where
  | minorOrFormerPupil
  | council
  | publicCurator
  | tutorToPerson
  | replacementTutor
  | successionLiquidator
  deriving Repr, DecidableEq

def article240InitialInventoryTimely (elapsedDaysSinceInstitution : Nat) : Bool :=
  decide (elapsedDaysSinceInstitution ≤ 60)

def article240LaterInventoryRequired (propertyDevolvedAfterInstitution : Bool) : Bool :=
  propertyDevolvedAfterInstitution

/-- The council recipient presupposes a council exists. -/
def article240InventoryCopyRecipients : List MinorTutorshipAccountRecipient :=
  [.publicCurator, .council]

def article241InventoryExempt (continuesAnotherTutorsAdministration accountsRendered : Bool) :
    Bool :=
  continuesAnotherTutorsAdministration && accountsRendered

/-- Values are in Canadian cents. Article 244 exempts a legal person acting as tutor to property. -/
def article242SecurityRequired (propertyValueInCents : Nat)
    (legalPersonActsAsTutorToProperty : Bool) : Bool :=
  decide (4000000 < propertyValueInCents) && !legalPersonActsAsTutorToProperty

def article242CuratorMayDetermineSecurity
    (securityRequired councilDeterminedTermsWithinSixMonths : Bool)
    (completedMonthsSinceInstitution : Nat) : Bool :=
  securityRequired && !councilDeterminedTermsWithinSixMonths &&
    decide (6 ≤ completedMonthsSinceInstitution)

structure MinorTutorshipSecurityProofFacts where
  initiallyProvedWithoutDelayToCouncilAndCurator : Bool
  securityOrSufficientSubstituteMaintained : Bool
  proofProvidedAnnually : Bool
  deriving Repr

def MinorTutorshipSecurityProofFacts.article243DutiesMet
    (facts : MinorTutorshipSecurityProofFacts) : Bool :=
  facts.initiallyProvedWithoutDelayToCouncilAndCurator &&
    facts.securityOrSufficientSubstituteMaintained && facts.proofProvidedAnnually

def article244LegalPersonExempt (legalPersonActsAsTutorToProperty : Bool) : Bool :=
  legalPersonActsAsTutorToProperty

inductive MinorTutorshipSecurityReleaseActor where
  | council
  | formerMinorNowAdult
  | other
  deriving Repr, DecidableEq

def article245MayReleaseSecurity (actor : MinorTutorshipSecurityReleaseActor)
    (releaseAdvisable : Bool) : Bool :=
  releaseAdvisable && actor != .other

def article245CuratorNotificationRequired (registrationCancelled : Bool) : Bool :=
  registrationCancelled

/-- The council recipient presupposes a council exists. -/
def article246AnnualAccountRecipients (minorIsAtLeastFourteen tutorActsAsTutorToProperty : Bool) :
    List MinorTutorshipAccountRecipient :=
  [.council, .publicCurator] ++
    (if minorIsAtLeastFourteen then [.minorOrFormerPupil] else []) ++
    (if tutorActsAsTutorToProperty then [.tutorToPerson] else [])

inductive MinorTutorshipEndOfAdministration where
  | pupilAttainedFullAge
  | tutorReplaced (minorIsAtLeastFourteen : Bool)
  | pupilDied
  | other
  deriving Repr, DecidableEq

def article247FinalAccountRecipients :
    MinorTutorshipEndOfAdministration → Option (List MinorTutorshipAccountRecipient)
  | .pupilAttainedFullAge => some [.minorOrFormerPupil]
  | .tutorReplaced true => some [.replacementTutor, .minorOrFormerPupil]
  | .tutorReplaced false => some [.replacementTutor]
  | .pupilDied => some [.successionLiquidator]
  | .other => none

/-- The council recipient presupposes a council exists. -/
def article247FinalAccountCopyRecipients : List MinorTutorshipAccountRecipient :=
  [.council, .publicCurator]

def article248AgreementNull
    (qualifyingAgreementWithFormerPupil detailedAccountRenderedBeforeAgreement
      vouchersDeliveredBeforeAgreement : Bool) : Bool :=
  qualifyingAgreementWithFormerPupil &&
    !(detailedAccountRenderedBeforeAgreement && vouchersDeliveredBeforeAgreement)

inductive MinorTutorshipCuratorOversight where
  | examineAnnualOrFinalAccount
  | checkSecurityMaintained
  | requireAccountDocumentsOrExplanations
  | audit (lawProvidesForAudit : Bool)
  deriving Repr, DecidableEq

/-- Classifies the scope of oversight, which includes both duties and discretionary demands. -/
def article249OversightWithinScope : MinorTutorshipCuratorOversight → Bool
  | .audit provided => provided
  | _ => true

def article250DativeTutorMaySeekRelief
    (isDativeTutor seriousReason inopportuneMoment noticeGivenToCouncil : Bool) : Bool :=
  isDativeTutor && seriousReason && !inopportuneMoment && noticeGivenToCouncil

inductive MinorTutorshipReplacementApplicant where
  | council
  | councilMember (emergency : Bool)
  | tutorToPerson (targetIsTutorToProperty : Bool)
  | interestedPerson
  | other
  deriving Repr, DecidableEq

inductive MinorTutorshipReplacementDuty where
  | mustApply
  | mayApply
  | noRouteEstablished
  deriving Repr, DecidableEq

def article251ReplacementApplication (applicant : MinorTutorshipReplacementApplicant)
    (tutorUnableOrNeglectful : Bool) : MinorTutorshipReplacementDuty :=
  if !tutorUnableOrNeglectful then .noRouteEstablished
  else
    match applicant with
    | .council | .councilMember true | .tutorToPerson true => .mustApply
    | .interestedPerson => .mayApply
    | _ => .noRouteEstablished

def article252InterestedPersonMayApply
    (tutorIsYouthProtectionDirectorRecommendedPersonOrPublicCurator
      interestedPerson replacementInMinorsInterest : Bool) : Bool :=
  tutorIsYouthProtectionDirectorRecommendedPersonOrPublicCurator && interestedPerson &&
    replacementInMinorsInterest

def article253TutorContinuesDuringProceeding
    (courtOrdersOtherwise provisionalSimpleAdministratorAppointed : Bool) : Bool :=
  !(courtOrdersOtherwise && provisionalSimpleAdministratorAppointed)

def article254ReplacementJudgmentRequirementsMet
    (reasonsStated replacementTutorDesignated : Bool) : Bool :=
  reasonsStated && replacementTutorDesignated

inductive MinorTutorshipEvent where
  | minorAttainedFullAge
  | minorObtainedFullEmancipation
  | minorDied
  | tutorReplaced
  | tutorDied
  | other
  deriving Repr, DecidableEq

def article255TutorshipEnds : MinorTutorshipEvent → Bool
  | .minorAttainedFullAge | .minorObtainedFullEmancipation | .minorDied => true
  | _ => false

def article255TutorOfficeEnds (event : MinorTutorshipEvent) : Bool :=
  article255TutorshipEnds event || event == .tutorReplaced || event == .tutorDied

end QuebecLaw.Persons
