import Std.Time

namespace QuebecLaw.Obligations

structure Article2186PartnershipFacts where
  agreedToCarryOnActivityCooperatively : Bool
  agreedToCombinePropertyKnowledgeOrActivities : Bool
  agreedToShareResultingPecuniaryProfits : Bool
  deriving Repr

def Article2186PartnershipFacts.meetsPartnershipDefinition
    (facts : Article2186PartnershipFacts) : Bool :=
  facts.agreedToCarryOnActivityCooperatively && facts.agreedToCombinePropertyKnowledgeOrActivities &&
    facts.agreedToShareResultingPecuniaryProfits

def article2186MeetsAssociationDefinition (agreedToPursueCommonGoal
    goalIsMakingPecuniaryProfitsToShareAmongMembers : Bool) : Bool :=
  agreedToPursueCommonGoal && !goalIsMakingPecuniaryProfitsToShareAmongMembers

def article2187FormationDate (contractFormationDate : Std.Time.PlainDate)
    (otherDateIndicatedInContract : Option Std.Time.PlainDate) : Std.Time.PlainDate :=
  otherDateIndicatedInContract.getD contractFormationDate

inductive PartnershipLegalForm where
  | general
  | limited
  | undeclared
  | jointStock
  deriving Repr, DecidableEq

def PartnershipLegalForm.recognizedAsLegalPersonUnderArticle2188 (form : PartnershipLegalForm) :
    Bool :=
  form == .jointStock

structure Article2189RegistrationEffect where
  commonNameRequirementMet : Bool
  deemedUndeclaredSubjectToGoodFaithThirdPersonRights : Bool
  deriving Repr, DecidableEq

/-- Failure to file is the trigger for the deemed undeclared status. -/
def article2189RegistrationEffect (form : PartnershipLegalForm) (formedUnderNameCommonToPartners
    registrationDeclarationFiledUnderPublicityAct : Bool) : Option Article2189RegistrationEffect :=
  match form with
  | .general | .limited =>
    some ⟨formedUnderNameCommonToPartners, !registrationDeclarationFiledUnderPublicityAct⟩
  | .undeclared | .jointStock => none

inductive PartnershipRegistrationDefect where
  | incomplete
  | inaccurate
  | irregular
  | noneEstablished
  deriving Repr, DecidableEq

def article2191MayCorrectByUpdatingDeclaration (defect : PartnershipRegistrationDefect)
    (partnershipDiscoveredOrWasInformed updatingDeclarationConformsToPublicityAct : Bool) :
    Bool :=
  (defect != .noneEstablished) && partnershipDiscoveredOrWasInformed &&
    updatingDeclarationConformsToPublicityAct

structure Article2192CorrectionFacts where
  correctionWouldInfringePersonsRights : Bool
  affectedPersonConsented : Bool
  courtOrderedFiling : Bool
  courtHeardPersonsConcerned : Bool
  courtMadeAllNecessaryAmendments : Bool
  deriving Repr

/-- Checks the article 2192 restriction as to a particular partner or third person. -/
def Article2192CorrectionFacts.noBarAsToPerson (facts : Article2192CorrectionFacts) : Bool :=
  !facts.correctionWouldInfringePersonsRights || facts.affectedPersonConsented ||
    (facts.courtOrderedFiling && facts.courtHeardPersonsConcerned &&
      facts.courtMadeAllNecessaryAmendments)

/--
Applies to a correction already effective as to this person. The later date
in the update or judgment, if any, has been established by the caller.
-/
def article2193CorrectionEffectiveDate (originalDeclarationDate : Std.Time.PlainDate)
    (establishedLaterDateInUpdateOrJudgment : Option Std.Time.PlainDate) : Std.Time.PlainDate :=
  establishedLaterDateInUpdateOrJudgment.getD originalDeclarationDate

def article2194UpdateDutyMet (contentOfRegistrationDeclarationChanged
    changeSetForthInUpdatingDeclarationConformingToPublicityAct : Bool) : Bool :=
  !contentOfRegistrationDeclarationChanged ||
    changeSetForthInUpdatingDeclarationConformingToPublicityAct

structure Article2195DeclarationEffect where
  opposableToThirdPersons : Bool
  provesContentInFavorOfThirdPerson : Bool
  thirdPersonMayRefuteByAnyMeans : Bool
  deriving Repr, DecidableEq

def article2195DeclarationEffect (informationRecordedInEnterpriseRegister
    thirdPersonInGoodFaith : Bool) : Article2195DeclarationEffect :=
  ⟨informationRecordedInEnterpriseRegister,
    informationRecordedInEnterpriseRegister && thirdPersonInGoodFaith, true⟩

inductive Article2196Partner where
  | partnerOutsideSpecialException
  | specialPartnerOtherwiseNotLiable
  deriving Repr, DecidableEq

/-- Concerns liability to third persons for an obligation resulting from the classified defect. -/
def article2196PartnerLiable (partner : Article2196Partner)
    (registrationDefect : PartnershipRegistrationDefect)
    (partnershipChangedWithoutUpdatingDeclaration obligationResultedFromDefectOrMissingUpdate :
      Bool) : Bool :=
  (partner != .specialPartnerOtherwiseNotLiable) &&
    ((registrationDefect != .noneEstablished) || partnershipChangedWithoutUpdatingDeclaration) &&
    obligationResultedFromDefectOrMissingUpdate

def PartnershipLegalForm.mustIndicateFormUnderArticle2197 (form : PartnershipLegalForm) : Bool :=
  match form with
  | .general | .limited => true
  | .undeclared | .jointStock => false

/--
The court may apply the undeclared partnership liability regime for the act
at issue where the required legal form was omitted.
-/
def article2197CourtMayApplyUndeclaredRegime (form : PartnershipLegalForm)
    (omittedJuridicalFormInActConcludedByPartnership actionByThirdPersonInGoodFaith : Bool) :
    Bool :=
  form.mustIndicateFormUnderArticle2197 && omittedJuridicalFormInActConcludedByPartnership &&
    actionByThirdPersonInGoodFaith

theorem article2197_noDiscretionWithoutGoodFaithAction (form : PartnershipLegalForm)
    (omitted : Bool) :
    article2197CourtMayApplyUndeclaredRegime form omitted false = false := by
  simp [article2197CourtMayApplyUndeclaredRegime]

end QuebecLaw.Obligations
