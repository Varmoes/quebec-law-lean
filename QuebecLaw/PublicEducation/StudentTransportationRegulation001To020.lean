namespace QuebecLaw.PublicEducation.StudentTransportationRegulation001To020

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. Regulatory definition of a transportation service centre tied to Act s. 291. -/
def transportationServiceCentre (c : Context) (schoolServiceCentre authorizedUnder291 : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (schoolServiceCentre ∧ authorizedUnder291)

/-- Section 2. Selected advisory committee membership, conditional external representation and intersecting transit authority representation. -/
def transportationAdvisoryComposition (c : Context) (localDirectorOrAssistant transportLead principal localParentRep localDirectors : Prop) (organizesOtherCentreTransportation otherCentreDirectorOrAssistant : Prop)
    (providesSomeOrAllOtherCentreTransportation otherParentRep otherDirectors : Prop) (privateAndCollegeRepsAndIntersectingTransitAuthorities : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (localDirectorOrAssistant ∧ transportLead ∧ principal ∧ localParentRep ∧ localDirectors ∧ (organizesOtherCentreTransportation → otherCentreDirectorOrAssistant) ∧
      (providesSomeOrAllOtherCentreTransportation → otherParentRep ∧ otherDirectors) ∧ privateAndCollegeRepsAndIntersectingTransitAuthorities)

/-- Section 3. Disqualification for interest in transport enterprise operating wholly or partly in territory. -/
def interestDisqualifiesCommitteeMember (c : Context) (interestInStudentTransportEnterprise operatingWithinCentreTerritory : Prop) : Prop :=
  c.sectionApplies "3" ∧
    (interestInStudentTransportEnterprise ∧ operatingWithinCentreTerritory)

/-- Section 4. One-third quorum threshold. -/
def committeeQuorum (c : Context) (members present : Nat) : Prop :=
  c.sectionApplies "4" ∧
    (0 < members ∧ present ≤ members ∧ members ≤ 3 * present)

/-- Section 5. Chair and vice-chair election and replacement when chair absent. -/
def committeeOfficers (c : Context) (chairElected viceChairElected chairAbsent viceChairReplaces : Prop) : Prop :=
  c.sectionApplies "5" ∧
    (chairElected ∧ viceChairElected ∧ (chairAbsent → viceChairReplaces))

/-- Section 6. Meeting and notice following chair or vice-chair request. -/
def requestedMeeting (c : Context) (chairOrViceChairRequested placeDateTimeFixed met eachMemberNotified : Prop) : Prop :=
  c.sectionApplies "6" ∧
    (chairOrViceChairRequested → placeDateTimeFixed ∧ met ∧ eachMemberNotified)

/-- Section 7. Opinion due within 15 days unless the centre grants longer. -/
def committeeOpinionDeadline (c : Context) (requiredOrReferred opinionDelivered : Prop) (elapsedDays : Nat) (longerPeriod : Option Nat) : Prop :=
  c.sectionApplies "7" ∧
    (requiredOrReferred → opinionDelivered ∧ elapsedDays ≤ max 15 (longerPeriod.getD 15))

/-- Section 8. Centre provides premises, support and facilities needed for deliberations. -/
def committeeFacilities (c : Context) (premises administrativeSupport necessaryFacilities : Prop) : Prop :=
  c.sectionApplies "8" ∧
    (premises ∧ administrativeSupport ∧ necessaryFacilities)

/-- Section 9. Committee opinion on four student transportation subjects. -/
def studentTransportationOpinion (c : Context) (planning coordination financing administration : Prop) : Prop :=
  c.sectionApplies "9" ∧
    (planning ∧ coordination ∧ financing ∧ administration)

/-- Section 10. Committee opinion precedes plan adoption and contract condition setting. -/
def transportationPlanAndContractConsultation (c : Context) (beforePlanAdopted beforeContractConditionsSet : Prop) : Prop :=
  c.sectionApplies "10" ∧
    (beforePlanAdopted ∧ beforeContractConditionsSet)

/-- Section 11. Prior opinion on service criteria and terms under Act s. 298. -/
def section298ServiceConsultation (c : Context) (opinionBeforeCriteriaEstablished opinionBeforeTermsSet : Prop) : Prop :=
  c.sectionApplies "11" ∧
    (opinionBeforeCriteriaEstablished ∧ opinionBeforeTermsSet)

/-- Section 12. Committee opinion on eligible use of transportation subsidy for other purposes. -/
def otherUseOfTransportSubsidyOpinion (c : Context) (subsidyPortionMayBeUsedElsewhere committeeOpinionGiven : Prop) : Prop :=
  c.sectionApplies "12" ∧
    (subsidyPortionMayBeUsedElsewhere → committeeOpinionGiven)

/-- Section 13. Transit authority offer at least ten days before negotiation or tender. -/
def publicTransitPriorOffer (c : Context) (coveredTerritorialCoincidenceOrInstitution relevantResidentService offeredToAuthority : Prop) (daysBeforeNegotiationsOrTender : Nat) : Prop :=
  c.sectionApplies "13" ∧
    (coveredTerritorialCoincidenceOrInstitution ∧ relevantResidentService → offeredToAuthority ∧ 10 ≤ daysBeforeNegotiationsOrTender)

/-- Section 14. Pre-tender agreement with qualifying carrier when student service integrates into the carrier’s applicable service. -/
def negotiatedIntegratedTransport (c : Context) (beforePublicTender permitHolderUrbanOrInterurban eligibleMunicipalAccessibleCarrier integratedIntoQualifyingService : Prop) : Prop :=
  c.sectionApplies "14" ∧
    (beforePublicTender ∧ (permitHolderUrbanOrInterurban ∨ eligibleMunicipalAccessibleCarrier) ∧ integratedIntoQualifyingService)

/-- Section 15. Selected pre-tender negotiated contract with preceding-year bus or minibus carrier subject to section 13. -/
def negotiatedPriorCarrierContract (c : Context) (beforePublicTender section13Satisfied priorSchoolYearCarrier busOrMinibus : Prop) : Prop :=
  c.sectionApplies "15" ∧
    (beforePublicTender ∧ section13Satisfied ∧ priorSchoolYearCarrier ∧ busOrMinibus)

/-- Section 16. No fleet increase under section 15 first paragraph except qualifying adaptation or one-vehicle prior-offer exception. -/
def ordinaryNegotiatedFleetLimit (c : Context) (precedingFleet proposedFleet : Nat) (eligibleAdaptedTransport priorSameTermsOfferToAllEligibleCarriers : Prop) : Prop :=
  c.sectionApplies "16" ∧
    (proposedFleet ≤ precedingFleet ∨ eligibleAdaptedTransport ∨ (proposedFleet = precedingFleet + 1 ∧ priorSameTermsOfferToAllEligibleCarriers))

/-- Section 17. Unanticipated post-start needs negotiation and four fleet increase exceptions. -/
def unanticipatedNeedsFleetContract (c : Context) (classesStarted unanticipatedNeeds beforePublicTender precedingYearContract adaptedTransport nonrenewable decemberFirstCommencementConditionMet priorSameTermsOffer : Prop) (precedingFleet proposedFleet contractDays : Nat) : Prop :=
  c.sectionApplies "17" ∧
    (classesStarted ∧ unanticipatedNeeds ∧ beforePublicTender ∧ precedingYearContract ∧ (proposedFleet ≤ precedingFleet ∨ adaptedTransport ∨ (contractDays ≤ 40 ∧ nonrenewable) ∨ decemberFirstCommencementConditionMet ∨ (proposedFleet = precedingFleet + 1 ∧ priorSameTermsOffer)))

end QuebecLaw.PublicEducation.StudentTransportationRegulation001To020
