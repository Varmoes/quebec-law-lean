namespace QuebecLaw.CivilProcedure

inductive QuebecAppealSeat where
  | montreal
  | quebec
  deriving DecidableEq

/-- Article 40. The input is a Québec judicial district using its statutory name. -/
def appealSeatForDistrict (district : String) : QuebecAppealSeat :=
  if ["Beauharnois", "Bedford", "Drummond", "Gatineau", "Iberville", "Joliette", "Labelle",
      "Laval", "Longueuil", "Mégantic", "Montréal", "Pontiac", "Richelieu", "Saint-François",
      "Saint-Hyacinthe", "Terrebonne"].contains district then .montreal else .quebec

structure GeneralVenueFacts where
  defendantDomiciledInQuebec : Bool
  defendantDomicileMatches : Bool
  defendantResidenceMatches : Bool
  legalPersonEstablishmentMatches : Bool
  defendantPropertyMatches : Bool
  publicOrderAllows : Bool
  electedDomicileMatches : Bool
  nonAdhesionAgreementDesignatesVenue : Bool

/-- Article 41. Evaluate against the relevant defendant, including one of several defendants. -/
def GeneralVenueFacts.permitsVenue (facts : GeneralVenueFacts) : Bool :=
  (if facts.defendantDomiciledInQuebec then facts.defendantDomicileMatches
   else facts.defendantResidenceMatches || facts.legalPersonEstablishmentMatches ||
     facts.defendantPropertyMatches) ||
  (facts.publicOrderAllows && (facts.electedDomicileMatches ||
    facts.nonAdhesionAgreementDesignatesVenue))

inductive OptionalVenueGround where
  | contractPerformance (placeOfFormation : Bool)
  | extracontractualLiability (placeOfActOrOmission placeOfInjury : Bool)
  | immovableSubject (situatedWhollyOrPartlyThere : Bool)

/-- Article 42. -/
def OptionalVenueGround.permitsVenue : OptionalVenueGround → Bool
  | .contractPerformance place => place
  | .extracontractualLiability act injury => act || injury
  | .immovableSubject place => place

inductive ProtectedVenueGround where
  | employmentOrConsumer (employeeOrConsumerDomicileOrResidence : Bool)
  | insurance (insuredVenue applicableBeneficiaryVenue propertyInsuranceLossVenue : Bool)
  | hypothecOnPrincipalResidence (immovableVenue : Bool)

/-- Article 43. Contrary agreements are unenforceable against the protected person. -/
def ProtectedVenueGround.permitsVenue : ProtectedVenueGround → Bool
  | .employmentOrConsumer place | .hypothecOnPrincipalResidence place => place
  | .insurance insured beneficiary loss => insured || beneficiary || loss

def contraryVenueAgreementEnforceableAgainstProtectedPerson : Bool := false

/-- Article 44. Ordinary place is the relevant person's or the absentee representative's
    domicile or residence. Institutional alternatives concern a resident adult. -/
def personalStatusCapacityOrIntegrityVenue
    (ordinaryPlace adultLivesInCareInstitution institutionPlace formerDomicileOrResidence
      plaintiffsDomicile : Bool) : Bool :=
  ordinaryPlace || (adultLivesInCareInstitution &&
    (institutionPlace || formerDomicileOrResidence || plaintiffsDomicile))

def venueForReviewOfAdultTutorshipOrProtectionJudgment
    (relevantPersonNoLongerLivesInJudgmentDistrict relevantDomicileOrResidenceMatches : Bool) :
    Bool :=
  relevantPersonNoLongerLivesInJudgmentDistrict && relevantDomicileOrResidenceMatches

/-- Article 45. -/
def familyMatterVenue
    (commonDomicileExists commonDomicileMatches partyDomicileMatches
      oppositionToMarriageOrCivilUnion solemnizationVenue childInvolved childDomicileMatches :
      Bool) : Bool :=
  (if commonDomicileExists then commonDomicileMatches else partyDomicileMatches) ||
    (oppositionToMarriageOrCivilUnion && solemnizationVenue) ||
    (childInvolved && childDomicileMatches)

def adoptionVenue
    (minorChildDomicileMatches applicantDomicileMatches allPartiesConsent
      lastYouthProtectionDirectorTerritoryMatches : Bool) : Bool :=
  minorChildDomicileMatches || applicantDomicileMatches ||
    (allPartiesConsent && lastYouthProtectionDirectorTerritoryMatches)

def familyJudgmentReviewPermitsNewDistrict
    (partyDomicileOrApplicableChildDomicileMatches
      remainingPartiesInOriginalDistrictConsent : Bool) : Bool :=
  partyDomicileOrApplicableChildDomicileMatches && remainingPartiesInOriginalDistrictConsent

/-- Article 46. -/
def successionMatterVenue
    (openedInQuebec openingPlaceMatches propertyPlaceMatches deathPlaceMatches
      defendantDomicileMatches concernsLiquidatorsAppointmentOrFunctions liquidatorDomicileMatches :
      Bool) : Bool :=
  (if openedInQuebec then openingPlaceMatches
   else propertyPlaceMatches || deathPlaceMatches || defendantDomicileMatches) ||
  (concernsLiquidatorsAppointmentOrFunctions && liquidatorDomicileMatches)

/-- Article 47. -/
def incidentalApplicationVenue (principalApplicationBroughtBeforeCourt : Bool) : Bool :=
  principalApplicationBroughtBeforeCourt

/-- Article 48. The chief justice or judge can also act on their own initiative. -/
def chiefMayExceptionallyTransferToOtherDistrict
    (qualifyingCaseTrialOrExecutionApplication
      partiesOrAffectedThirdPersonsInterestOrSeriousGrounds : Bool) : Bool :=
  qualifyingCaseTrialOrExecutionApplication && partiesOrAffectedThirdPersonsInterestOrSeriousGrounds

inductive GeneralJudicialPower where
  | necessaryForJurisdiction
  | injunction
  | protectionOrder
  | safeguardOrder
  | appropriateOrderWhereLawProvidesNoSolution

/-- Article 49. This identifies statutory powers. Availability of relief in a particular
    case also depends on other applicable rules. -/
def courtHasEnumeratedGeneralPower (_power : GeneralJudicialPower) : Bool := true

inductive FirstInstanceInformalProcedure where
  | requireAttendance
  | requireEvidence
  | hearPersonWhoMayEnlightenCourt
  | hearPersonWhoseInterestsMayBeAffected (calledToAttend : Bool)

/-- Article 50. -/
def courtMayUseFirstInstanceInformalProcedure
    (firstInstance nonContentiousOrChildInterestOrPersonalStatusMatter : Bool)
    (step : FirstInstanceInformalProcedure) : Bool :=
  firstInstance && nonContentiousOrChildInterestOrPersonalStatusMatter && match step with
    | .hearPersonWhoseInterestsMayBeAffected called => called
    | _ => true

inductive AbuseOfProcedureGround where
  | clearlyUnfoundedFrivolousOrDilatory
  | vexatiousOrQuarrelsomeConduct
  | excessiveUnreasonableOrPrejudicialProcedure
  | defeatsEndsOfJustice
  | other

/-- Article 51. Intent is not required as an additional element. -/
def courtMayDeclareAbuseOnGround : AbuseOfProcedureGround → Bool
  | .other => false
  | _ => true

structure FamilyProcedureAbuseReview where
  historyConsidered : Bool
  repetitiveAndDisputedProceedingsImpactConsidered : Bool
  applicableChildImpactConsidered : Bool
  balanceOfPowerIncludingFamilyViolenceConsidered : Bool

/-- Article 51.1. The enumerated factors are non-exhaustive. -/
def FamilyProcedureAbuseReview.considersEnumeratedFactors (facts : FamilyProcedureAbuseReview) :
    Bool :=
  facts.historyConsidered && facts.repetitiveAndDisputedProceedingsImpactConsidered &&
    facts.applicableChildImpactConsidered && facts.balanceOfPowerIncludingFamilyViolenceConsidered

/-- Article 52. -/
def burdenShiftsToInitiatorOfPotentiallyAbusiveProcedure (primaFacieAbuseShown : Bool) : Bool :=
  primaFacieAbuseShown

def initiatorDischargesShiftedAbuseBurden (neitherExcessiveNorUnreasonable justifiedInLaw : Bool) :
    Bool :=
  neitherExcessiveNorUnreasonable && justifiedInLaw

def beforeTrialAbuseApplicationMeetsNoticeAndFilingDeadline
    (notifiedOtherParties filedWithCourtOffice : Bool) (noticeDays filingDays : Nat) : Bool :=
  notifiedOtherParties && filedWithCourtOffice && decide (10 ≤ noticeDays ∧ 10 ≤ filingDays)

def courtMayDenyAbuseApplicationOnRecord
    (noReasonableChanceOfSuccess applicationItselfAbusive : Bool) : Bool :=
  noReasonableChanceOfSuccess || applicationItselfAbusive

def abuseApplicationDefendedOrally : Bool := true
def duringTrialAbuseApplicationPresentedOrally : Bool := true

def additionalEvidenceAllowedInOralAbuseApplication (courtConsidersItNecessary : Bool) : Bool :=
  courtConsidersItNecessary

def abuseApplicationHasFirstInstancePriority
    (firstInstance familyPleadingOrRestrictsPublicDebateExpression : Bool) : Bool :=
  firstInstance && familyPleadingOrRestrictsPublicDebateExpression

inductive AbuseProcedureMeasure where
  | dismissalOrRejection
  | strikeOrAmendConclusion
  | terminateOrRefuseExamination
  | cancelSubpoena
  | imposeConditions
  | requireUndertakings
  | stay
  | recommendSpecialCaseManagement
  | provisionForCosts (circumstancesWarrant effectiveConductLikelyImpossibleWithoutAid : Bool)

/-- Article 53. Measures differ between established and apparent abuse. -/
def abuseProcedureMeasureAvailable (measure : AbuseProcedureMeasure)
    (abuseEstablished abuseAppears courtConsidersMeasureAppropriate : Bool) : Bool :=
  match measure with
  | .dismissalOrRejection | .strikeOrAmendConclusion | .terminateOrRefuseExamination
  | .cancelSubpoena => abuseEstablished
  | .provisionForCosts warrants needsAid =>
    (abuseEstablished || abuseAppears) && courtConsidersMeasureAppropriate && warrants && needsAid
  | _ => (abuseEstablished || abuseAppears) && courtConsidersMeasureAppropriate

/-- Article 54. -/
def courtMayOrderAbuseCostsReimbursement (rulingOnAbuse eligibleProvisionPreviouslyPaid : Bool) :
    Bool :=
  rulingOnAbuse && eligibleProvisionPreviouslyPaid

def courtMayAwardCompensatoryDamagesForAbuse
    (rulingOnAbuse causedInjuryToOtherParty : Bool) : Bool :=
  rulingOnAbuse && causedInjuryToOtherParty

def courtMayAwardPunitiveDamagesForAbuse (rulingOnAbuse circumstancesWarrant : Bool) : Bool :=
  rulingOnAbuse && circumstancesWarrant

def courtMustAwardOtherPartysProfessionalFeesAndDisbursements
    (familyMatter abuseDeclared : Bool) : Bool :=
  familyMatter && abuseDeclared

def courtMayAddressDamagesAmountLater
    (abuseDeclared amountNotAdmitted amountNotEasilyCalculated : Bool) : Bool :=
  abuseDeclared && (amountNotAdmitted || amountNotEasilyCalculated)

def appellateCourtMayRemitAbuseDamagesAssessment
    (courtOfAppeal amountEligibleForLaterDetermination : Bool) : Bool :=
  courtOfAppeal && amountEligibleForLaterDetermination

/-- Article 55. Other measures can coexist with the preauthorization requirement. -/
def courtMayRequireChiefsPriorAuthorizationForFurtherProcedure
    (abuseResultsFromPartysQuarrelsomeness : Bool) : Bool :=
  abuseResultsFromPartysQuarrelsomeness

end QuebecLaw.CivilProcedure
