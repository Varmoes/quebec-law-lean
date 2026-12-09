namespace QuebecLaw.Persons

/-- Article 185. A division is classified by the scope assigned to this tutor. -/
inductive MinorTutorshipScope where
  | undivided
  | personOnly
  | propertyOnly

def MinorTutorshipScope.includesPerson : MinorTutorshipScope → Bool
  | .propertyOnly => false
  | _ => true

def MinorTutorshipScope.includesProperty : MinorTutorshipScope → Bool
  | .personOnly => false
  | _ => true

/-- Article 186. -/
def nonParentTutorActsWithParentalAuthority
    (scope : MinorTutorshipScope) (tutorIsParent courtDecidedOtherwise : Bool) : Bool :=
  scope.includesPerson && !tutorIsParent && !courtDecidedOtherwise

/-- Article 187. This is a ceiling on the number of tutors to the person. -/
def numberOfPersonalTutorsWithinLimit (suppletive : Bool) (appointed : Nat) : Bool :=
  decide (appointed ≤ if suppletive then 2 else 1)

def multiplePropertyTutorsPermitted : Bool := true

/-- Article 188. The asset-specific check uses entrustment when appointments are shared. -/
def propertyTutorResponsibleForAsset
    (scope : MinorTutorshipScope) (multiplePropertyTutors assetEntrustedToTutor : Bool) : Bool :=
  scope.includesProperty && (!multiplePropertyTutors || assetEntrustedToTutor)

/-- Article 189. -/
def legalPersonMayServeAsPropertyTutor (authorizedByLaw : Bool) : Bool :=
  authorizedByLaw

/-- Article 190. -/
def minorRequiresAdHocTutor (minorHasInterestToDiscussJudiciallyWithTutor : Bool) : Bool :=
  minorHasInterestToDiscussJudiciallyWithTutor

inductive MinorTutorshipAdministrator where
  | directorOfYouthProtection
  | publicCurator
  | other

inductive MinorTutorshipSeat where
  | minorsDomicile
  | administratorsPlaceOfOffice

/-- Article 191. -/
def MinorTutorshipAdministrator.seat : MinorTutorshipAdministrator → MinorTutorshipSeat
  | .directorOfYouthProtection | .publicCurator => .administratorsPlaceOfOffice
  | .other => .minorsDomicile

structure ProposedTutorCourtReview where
  courtSeizedOfAppointmentOrReplacement : Bool
  judicialRecordApplicable : Bool
  adverseCivilJudgmentsApplicable : Bool
  bankruptcyApplicable : Bool

/-- Article 191.1. The bankruptcy field includes discharged and undischarged bankruptcy. -/
def ProposedTutorCourtReview.mustConsiderJudicialRecord
    (facts : ProposedTutorCourtReview) : Bool :=
  facts.courtSeizedOfAppointmentOrReplacement && facts.judicialRecordApplicable

def ProposedTutorCourtReview.mustConsiderAdverseCivilJudgments
    (facts : ProposedTutorCourtReview) : Bool :=
  facts.courtSeizedOfAppointmentOrReplacement && facts.adverseCivilJudgmentsApplicable

def ProposedTutorCourtReview.mustConsiderBankruptcy (facts : ProposedTutorCourtReview) : Bool :=
  facts.courtSeizedOfAppointmentOrReplacement && facts.bankruptcyApplicable

/-- Article 192. Parent status refers to the particular child. -/
def parentIsLegalTutorOfMinor (isParent parentOfFullAge parentEmancipated childIsMinor : Bool) :
    Bool :=
  isParent && (parentOfFullAge || parentEmancipated) && childIsMinor

def parentIsLegalTutorOfConceivedUnbornChild
    (isParent parentOfFullAge parentEmancipated conceivedButUnborn : Bool) : Bool :=
  isParent && (parentOfFullAge || parentEmancipated) && conceivedButUnborn

def parentMustActForConceivedUnbornChild
    (isLegalTutor patrimonialInterestRequiresAction : Bool) : Bool :=
  isLegalTutor && patrimonialInterestRequiresAction

/-- Article 193. Evaluate the default for two parents exercising tutorship. -/
def parentsExerciseTutorshipTogether
    (oneParentDeceased oneParentPreventedFromExpressingWishes
      oneParentUnableToExpressWishesInTime : Bool) : Bool :=
  !oneParentDeceased && !oneParentPreventedFromExpressingWishes &&
    !oneParentUnableToExpressWishesInTime

/-- Article 194. -/
def parentalTutorshipMandateMayBeGranted
    (betweenParents actPertainsToTutorship : Bool) : Bool :=
  betweenParents && actPertainsToTutorship

def parentalTutorshipMandatePresumed
    (betweenParents actPertainsToTutorship thirdPersonInGoodFaith : Bool) : Bool :=
  parentalTutorshipMandateMayBeGranted betweenParents actPertainsToTutorship &&
    thirdPersonInGoodFaith

/-- Article 195. -/
def parentalTutorshipContinuesAfterCustodyJudgment
    (custodyDecidedByJudgment courtDecidedOtherwiseForGraveReasons : Bool) : Bool :=
  custodyDecidedByJudgment && !courtDecidedOtherwiseForGraveReasons

/-- Article 196. -/
def parentMayReferTutorshipDisagreementToCourt
    (applicantIsParent parentsDisagreeAboutExerciseOfTutorship : Bool) : Bool :=
  applicantIsParent && parentsDisagreeAboutExerciseOfTutorship

def tutorshipDisagreementDecisionMeetsArticle196
    (minorInterestApplied conciliationFostered councilAdviceNeeded councilAdviceObtained : Bool) :
    Bool :=
  minorInterestApplied && conciliationFostered && (!councilAdviceNeeded || councilAdviceObtained)

/-- Article 197. -/
def parentalTutorshipLost
    (parentalAuthorityDeprivation attributesOrExerciseWithdrawn courtOrderedTutorshipLoss : Bool) :
    Bool :=
  parentalAuthorityDeprivation || (attributesOrExerciseWithdrawn && courtOrderedTutorshipLoss)

/-- Article 198. Prior loss must be attributable to a cause specified in this article.
    Institution of dative tutorship does not bar reinstatement. -/
def parentMayBeReinstatedAsTutor
    (lostTutorshipThroughDeprivationOrWithdrawalOfExercise fullParentalAuthorityRestored : Bool) :
    Bool :=
  lostTutorshipThroughDeprivationOrWithdrawalOfExercise && fullParentalAuthorityRestored

/-- Article 199, first paragraph. -/
def youthProtectionDirectorBecomesTutorAfterDeprivation
    (courtDeprivedParents directorHasJurisdictionInPlaceOfResidence
      courtAppointedAnotherTutor childAlreadyHasNonParentTutor : Bool) : Bool :=
  courtDeprivedParents && directorHasJurisdictionInPlaceOfResidence &&
    !courtAppointedAnotherTutor && !childAlreadyHasNonParentTutor

/-- Article 199, second paragraph. Eligibility and general consent are linked to this director. -/
def youthProtectionDirectorIsTutorBeforeAdoptionPlacement
    (directorCausedDeclarationOfEligibility directorReceivedGeneralConsent
      placementOrderMade courtAppointedAnotherTutor : Bool) : Bool :=
  (directorCausedDeclarationOfEligibility || directorReceivedGeneralConsent) &&
    !placementOrderMade && !courtAppointedAnotherTutor

end QuebecLaw.Persons
