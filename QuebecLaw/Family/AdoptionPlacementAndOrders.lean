namespace QuebecLaw.Family

def article557WithdrawalAndPromptReturnRequired (consentGiven withdrawalMade : Bool)
    (elapsedDays : Nat) : Bool :=
  consentGiven && withdrawalMade && decide (elapsedDays ≤ 30)

def article558MayApplyForReturn (consentGiven noWithdrawalWithinPeriod placementOrderIssued :
    Bool) (elapsedDays : Nat) : Bool :=
  consentGiven && noWithdrawalWithinPeriod && !placementOrderIssued && decide (30 < elapsedDays)

inductive JudicialAdoptionEligibilityGround where
  | overThreeMonthsWithNeitherFiliation
  | careMaintenanceOrEducationNotAssumedForAtLeastSixMonths
  | parentsDeprivedOfAuthorityAndNoTutor
  | orphanedChildWithoutTutor
  | other
  deriving Repr, DecidableEq

def article559ListedGround (ground : JudicialAdoptionEligibilityGround) : Bool :=
  ground != .other

inductive AdoptionEligibilityApplicant where
  | ascendant
  | collateralRelative (degree : Nat)
  | spouseOfQualifyingAscendantOrCollateralRelative
  | child (yearsOfAge : Nat)
  | directorOfYouthProtection
  | other
  deriving Repr, DecidableEq

def article560ApplicantEligible : AdoptionEligibilityApplicant → Bool
  | .ascendant | .spouseOfQualifyingAscendantOrCollateralRelative | .directorOfYouthProtection => true
  | .collateralRelative degree => decide (0 < degree ∧ degree ≤ 3)
  | .child age => decide (14 ≤ age)
  | .other => false

/-- A necessary condition for judicial eligibility, in addition to a qualifying article 559 ground. -/
def article561UnlikelihoodOfResumingCustodyAndCarePresumed (presumptionRebutted : Bool) : Bool :=
  !presumptionRebutted

def article562CourtMustDesignateParentalAuthority (declaresChildEligible : Bool) : Bool :=
  declaresChildEligible

def article562_1OutsideQuebecAdoptionRulesApply
    (adopterDomiciledInQuebec childDomiciledOutsideQuebec : Bool) : Bool :=
  adopterDomiciledInQuebec && childDomiciledOutsideQuebec

def article562_2PermanentStayRequirementMet
    (adopterDomiciledInQuebec childInQuebec authorizedToStayPermanentlyInCanada : Bool) : Bool :=
  !(adopterDomiciledInQuebec && childInQuebec) || authorizedToStayPermanentlyInCanada

def article563PriorAssessmentRequired
    (adopterDomiciledInQuebec minorDomiciledOutsideQuebec : Bool) : Bool :=
  adopterDomiciledInQuebec && minorDomiciledOutsideQuebec

def article564CertifiedBodyRequired (withinScopeOfIntercountryMinorAdoption
    ministerialRegulationProvidesOtherwise : Bool) : Bool :=
  withinScopeOfIntercountryMinorAdoption && !ministerialRegulationProvidesOtherwise

inductive OutsideQuebecAdoptionDecision where
  | grantedJudiciallyInQuebec (precededByPlacementOrder : Bool)
  | grantedAbroad (certifiedByCompetentAuthorityUnderConvention recognizedByQuebecCourt : Bool)
  deriving Repr, DecidableEq

def article565DecisionRouteRequirementsMet : OutsideQuebecAdoptionDecision → Bool
  | .grantedJudiciallyInQuebec placed => placed
  | .grantedAbroad certified recognized => certified || recognized

def article565_1OriginalFiliationDissolved
    (childDomiciledOutsideQuebec adoptionGrantedOrRecognizedInQuebec : Bool) : Bool :=
  childDomiciledOutsideQuebec && adoptionGrantedOrRecognizedInQuebec

def article565_1NecessaryConsentsVerified (consentsApplicable consentsGivenToDissolution : Bool) :
    Bool :=
  !consentsApplicable || consentsGivenToDissolution

/-- Recognition can be by a court or by the customary certificate authority for the adopter’s community or nation. -/
def article565_2CustomaryAdoptionRecognitionAvailable
    (childDomiciledInCanadaOutsideQuebec createsFiliationWithQuebecDomiciledAdopter
      confirmedByActUnderLawOfChildDomicile : Bool) : Bool :=
  childDomiciledInCanadaOutsideQuebec && createsFiliationWithQuebecDomiciledAdopter &&
    confirmedByActUnderLawOfChildDomicile

def article566PlacementDurationMet (courtPlacementOrderIssued : Bool)
    (monthsLivedWithAdopterSinceOrder authorizedReductionInMonths : Nat) : Bool :=
  courtPlacementOrderIssued && decide (authorizedReductionInMonths ≤ 3) &&
    decide (6 ≤ monthsLivedWithAdopterSinceOrder + authorizedReductionInMonths)

def article567PlacementWaitingPeriodMet (completedDaysSinceConsent : Nat) : Bool :=
  decide (30 ≤ completedDaysSinceConsent)

structure AdoptionPlacementConditions where
  otherAdoptionConditionsMet : Bool
  applicableYouthProtectionAgreementProcedureMet : Bool
  applicableConventionConditionsMet : Bool
  articles563And564CompliedWith : Bool
  seriousReasonsEstablished : Bool
  childsInterestDemandsPlacement : Bool
  directorOfYouthProtectionAssessmentAccompaniesApplication : Bool
  deriving Repr

/-- The exception concerns articles 563 and 564 alone. Agreement and Convention
inputs are satisfied when the corresponding framework is inapplicable. -/
def AdoptionPlacementConditions.article568RequirementsMet (facts : AdoptionPlacementConditions) :
    Bool :=
  facts.otherAdoptionConditionsMet && facts.applicableYouthProtectionAgreementProcedureMet &&
    facts.applicableConventionConditionsMet &&
    (facts.articles563And564CompliedWith ||
      (facts.seriousReasonsEstablished && facts.childsInterestDemandsPlacement &&
        facts.directorOfYouthProtectionAssessmentAccompaniesApplication))

def article568_1PlacementMatchesApplicationAndConsents
    (matchesApplicationAndRequiredConsents recognizesPreexistingFiliation
      recognitionInChildsInterestToProtectMeaningfulIdentification : Bool) : Bool :=
  matchesApplicationAndRequiredConsents &&
    (!recognizesPreexistingFiliation || recognitionInChildsInterestToProtectMeaningfulIdentification)

inductive AdoptionPlacementEffect where
  | adopterExercisesParentalAuthority
  | barsReturnAndEstablishmentOfFiliationByBirth
  | childUsesCourtAssignedNamesForCivilRightsDuringPlacement
  deriving Repr, DecidableEq

def article569OrderEffects (courtAssignedNamesRecordedInOrder : Bool) :
    List AdoptionPlacementEffect :=
  [.adopterExercisesParentalAuthority, .barsReturnAndEstablishmentOfFiliationByBirth] ++
    (if courtAssignedNamesRecordedInOrder then
      [.childUsesCourtAssignedNamesForCivilRightsDuringPlacement] else [])

def article570OrderEffectsEnd (placementTerminated courtRefusedAdoption : Bool) : Bool :=
  placementTerminated || courtRefusedAdoption

def article571CourtMayRevokeOrder (failedToApplyWithinReasonableTimeAfterMinimumPeriod
    childAtLeastFourteenAppliedOrInterestedPersonApplied : Bool) : Bool :=
  failedToApplyWithinReasonableTimeAfterMinimumPeriod &&
    childAtLeastFourteenAppliedOrInterestedPersonApplied

def article572CourtDesignatesParentalAuthority (effectsCeased noAdoptionOccurred : Bool) : Bool :=
  effectsCeased && noAdoptionOccurred

def article572YouthProtectionDirectorResumesTutorship
    (effectsCeased noAdoptionOccurred directorWasLegalTutorBeforePlacement : Bool) : Bool :=
  effectsCeased && noAdoptionOccurred && directorWasLegalTutorBeforePlacement

def article573OrdinaryGrantRoute (adoptersApplied reportIndicatesFailureToAdapt : Bool) : Bool :=
  adoptersApplied && !reportIndicatesFailureToAdapt

def article573AdditionalProofMayBeRequired
    (reportIndicatesFailureToAdapt childsInterestDemandsIt : Bool) : Bool :=
  reportIndicatesFailureToAdapt || childsInterestDemandsIt

def article573GrantTermsMustMatch (adopteeIsAdult matchesAdultConsentAndApplication
    matchesOrderOnPreexistingFiliation : Bool) : Bool :=
  if adopteeIsAdult then matchesAdultConsentAndApplication else matchesOrderOnPreexistingFiliation

def article573_1ConventionCertificateDue (quebecConventionAdoptionOfChildHabituallyResidentOutsideQuebec
    judgmentFinal : Bool) : Bool :=
  quebecConventionAdoptionOfChildHabituallyResidentOutsideQuebec && judgmentFinal

end QuebecLaw.Family
