namespace QuebecLaw.LandSurvey.Provisions001To022

/-- Verify the statutory edition, commencement and case-specific applicability. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. Accepted official lines control even if differing from instructions. -/
def originalTownshipLineControls (c : Context) (originalLineEstablishedUnderInstructions
    acceptedByCompetentAuthority : Prop) : Prop :=
  c.sectionApplies "1" ∧ originalLineEstablishedUnderInstructions ∧ acceptedByCompetentAuthority

/-- Section 2. Power to swear and examine witnesses to determine lost boundary. -/
def surveyorMayExamineBoundaryWitness (c : Context) (markedLotOrRangeBoundaryLostRemovedOrEffaced
    testimonyForFindingFormerBoundary : Prop) : Prop :=
  c.sectionApplies "2" ∧ markedLotOrRangeBoundaryLostRemovedOrEffaced ∧
    testimonyForFindingFormerBoundary

/-- Section 3. Fallback to formal reestablishment when former boundary cannot be found. -/
def fallbackLotReestablishmentRequired (c : Context) (formerBoundaryUnascertainable : Prop) : Prop
    :=
  c.sectionApplies "3" ∧ formerBoundaryUnascertainable

/-- Section 4. Legal effect of reestablished boundaries for lost original straight lines. -/
def lostStraightLineReestablished (c : Context) (coveredOriginalStraightLineLost
    statutoryReestablishmentVerified : Prop) : Prop :=
  c.sectionApplies "4" ∧ coveredOriginalStraightLineLost ∧ statutoryReestablishmentVerified

/-- Section 5. Surveyor-General authorization and instructions for outer or central line restoration. -/
def outerOrCentralLineMayBeReestablished (c : Context) (outsideOrCentralLine
    surveyorGeneralAuthorized instructionsFollowed : Prop) : Prop :=
  c.sectionApplies "5" ∧ outsideOrCentralLine ∧ surveyorGeneralAuthorized ∧ instructionsFollowed

/-- Section 6. Authority to direct survey assignments for statutory purpose. -/
def governmentMayDirectSurveyForMagneticVariation (c : Context) (statutoryLineOrBearingAssignment
    : Prop) : Prop :=
  c.sectionApplies "6" ∧ statutoryLineOrBearingAssignment

/-- Section 7. Required statutory side-line treatment for post-April 25, 1908 surveys. -/
def post1908TownshipSideLineRequirementMet (c : Context) (townshipSurveyAfterApril25_1908
    prescribedMethodVerified : Prop) : Prop :=
  c.sectionApplies "7" ∧ townshipSurveyAfterApril25_1908 ∧ prescribedMethodVerified

/-- Section 1. A lawful survey marker can be removed only by competent authority. -/
def surveyMarkerRemovalAuthorized (c : Context)
    (plantedByQualifiedSurveyorUnderInstructions removedByCompetentAuthority : Prop) : Prop :=
  c.sectionApplies "1" ∧ plantedByQualifiedSurveyorUnderInstructions ∧
    removedByCompetentAuthority

/-- Section 8. Preserves qualifying earlier lines and selected established local method. -/
def pre1908SideLineValidityPreserved (c : Context) (beforeApril25_1908 validUnderThenApplicableLaw
    : Prop) : Prop :=
  c.sectionApplies "8" ∧ beforeApril25_1908 ∧ validUnderThenApplicableLaw

/-- Section 9. Subdivision rule using verified front-line survey markers. -/
def townshipSubdivisionRequirementMet (c : Context) (verifiedStatutorySurveyAndFrontMarkers :
    Prop) : Prop :=
  c.sectionApplies "9" ∧ verifiedStatutorySurveyAndFrontMarkers

/-- Section 10. Front of range is the lowest applicable numbered line. -/
def rangeFrontIdentified (c : Context) (verifiedLowestApplicableRangeLine : Prop) : Prop :=
  c.sectionApplies "10" ∧ verifiedLowestApplicableRangeLine

/-- Section 11. Special common front for the first and second ranges when first front lacks posts. -/
def commonFrontExceptionApplies (c : Context) (firstRangeFrontLacksDivisionPosts : Prop) : Prop :=
  c.sectionApplies "11" ∧ firstRangeFrontLacksDivisionPosts

/-- Section 12. Subdivision redone where both sets of posts have been destroyed. -/
def subdivisionMustBeReestablished (c : Context) (allMarkersOnBothFrontAndRearDestroyed : Prop) :
    Prop :=
  c.sectionApplies "12" ∧ allMarkersOnBothFrontAndRearDestroyed

/-- Section 13. Legal lot boundaries determined by verified statutory lines. -/
def lotBoundaryLegallyIdentified (c : Context) (sideFrontAndRearLinesVerifiedUnderAct : Prop) :
    Prop :=
  c.sectionApplies "13" ∧ sideFrontAndRearLinesVerifiedUnderAct

/-- Section 14. Removal from professional roll may follow wilfully misleading State-land report. -/
def falseStateLandReportMayLeadToRemoval (c : Context) (surveyor
    stateLandInspectionOrValuationReport wilfullyMisleadsByFalseInformation : Prop) : Prop :=
  c.sectionApplies "14" ∧ surveyor ∧ stateLandInspectionOrValuationReport ∧
    wilfullyMisleadsByFalseInformation

/-- Section 15. Local council may petition for a concession survey even without owners’ petition. -/
def municipalityMayPetitionForConcessionSurvey (c : Context) (localCouncilForAffectedConcession
    qualifyingMissingOrObliteratedLine petitionToGovernment : Prop) : Prop :=
  c.sectionApplies "15" ∧ localCouncilForAffectedConcession ∧ qualifyingMissingOrObliteratedLine ∧
    petitionToGovernment

/-- Section 16. Official proportionate line establishes permanent boundary. -/
def reestablishedConcessionBoundaryPermanent (c : Context) (officialSurveyAndMarking
    verifiedProportionateConcessionDepths : Prop) : Prop :=
  c.sectionApplies "16" ∧ officialSurveyAndMarking ∧ verifiedProportionateConcessionDepths

/-- Section 17. Council estimate and levy in proportion to land held. -/
def municipalSurveyLevyProcedureMet (c : Context) (councilReceivesCostEstimate
    sharesProportionalToLandArea ordinaryLevyMethod : Prop) : Prop :=
  c.sectionApplies "17" ∧ councilReceivesCostEstimate ∧ sharesProportionalToLandArea ∧
    ordinaryLevyMethod

/-- Section 18. Surveyor-General certificate, municipal payer and service provider. -/
def surveyExpensePaymentAuthorized (c : Context) (surveyorGeneralCertificateAndOrder
    paidByLocalClerkTreasurerOrTreasurer recipientRenderedServices : Prop) : Prop :=
  c.sectionApplies "18" ∧ surveyorGeneralCertificateAndOrder ∧
    paidByLocalClerkTreasurerOrTreasurer ∧ recipientRenderedServices

/-- Section 19. Council application under resolution of at least half affected resident property owners. -/
def boundaryMarkerSurveyApplicationAvailable (c : Context) (municipalResolution
    qualifyingSurveyLocation : Prop) (applicantOwners affectedResidentOwners : Nat) : Prop :=
  c.sectionApplies "19" ∧ municipalResolution ∧ qualifyingSurveyLocation ∧ 0 <
    affectedResidentOwners ∧ affectedResidentOwners ≤ 2 * applicantOwners

/-- Section 20. Markers placed in conformity with Order standards establish limits. -/
def statutorilyMarkedLotLimitsControl (c : Context) (verifiedMarkerStandards
    applicablePlacementBySurveyTeam : Prop) : Prop :=
  c.sectionApplies "20" ∧ verifiedMarkerStandards ∧ applicablePlacementBySurveyTeam

/-- Section 21. Section 18 payment procedure governs survey costs. -/
def markerSurveyCostsFollowSection18 (c : Context) (coveredMarkerSurvey
    section18PaymentProcedureMet : Prop) : Prop :=
  c.sectionApplies "21" ∧ coveredMarkerSurvey ∧ section18PaymentProcedureMet

/-- Section 8. Preserve the prior customary method only in the verified statutory case. -/
def customaryDelimitationContinues (c : Context)
    (priorLinesBeforeApril25_1908 establishedBeforeOtherLines qualifiedCustomaryMethod
     judiciallyRevoked : Prop) : Prop :=
  c.sectionApplies "8" ∧ priorLinesBeforeApril25_1908 ∧ establishedBeforeOtherLines ∧
    qualifiedCustomaryMethod ∧ ¬ judiciallyRevoked

end QuebecLaw.LandSurvey.Provisions001To022
