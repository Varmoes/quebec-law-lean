namespace QuebecLaw.HistoricalTruckTransport.Provisions045To088

/-- Historical applicability of this archived text must be independently verified. -/
structure HistoricalContext where
  applicableVersionVerified : Prop

/-- C-5.1, s. 45. Suspension or revocation requires return without delay. -/
def licenceReturnRequired (historical : HistoricalContext) (licenceSuspended licenceRevoked : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (licenceSuspended ∨ licenceRevoked)

/-- C-5.1, s. 46. Application requires prescribed form and examination fee. -/
def licenceApplicationFilingSatisfied (historical : HistoricalContext) (prescribedFormCompleted prescribedExaminationFeeIncluded : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (prescribedFormCompleted ∧ prescribedExaminationFeeIncluded)

/-- C-5.1, s. 47. Commission notice for qualifying application in daily paper circulated in affected territory within 30 days. -/
def ordinaryNoticeTimingSatisfied (historical : HistoricalContext) (daysSinceReceipt : Nat) (qualifyingApplication newspaperNoticeInTerritory : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (qualifyingApplication ∧ newspaperNoticeInTerritory ∧ daysSinceReceipt ≤ 30)

/-- C-5.1, s. 48. Specified completed applications require immediate decision and bypass section 47 notice. -/
def immediateDecisionClass (historical : HistoricalContext) (dulyCompleted serviceUnderSections17Through20 : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (dulyCompleted ∧ serviceUnderSections17Through20)

/-- C-5.1, s. 49. Interested person may submit sworn reasons for objection within 21 days. -/
def licenceObjectionTimelyAndSupported (historical : HistoricalContext) (daysSincePublication : Nat) (interestedPerson swornStatementWithReasons sentToCommission : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (daysSincePublication ≤ 21 ∧ interestedPerson ∧ swornStatementWithReasons ∧ sentToCommission)

/-- C-5.1, s. 50. Ordinary hearing deadline is 60 days after objection period expires. -/
def ordinaryPublicHearingDeadlineSatisfied (historical : HistoricalContext) (daysSinceObjectionDeadline : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (daysSinceObjectionDeadline ≤ 60)

/-- C-5.1, s. 51. Opponent explains reasons at public hearing. -/
def opponentMustExplainAtHearing (historical : HistoricalContext) (opposesLicenceApplication publicHearing : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (opposesLicenceApplication ∧ publicHearing)

/-- C-5.1, s. 57. Separate decision deadlines with and without public hearings. -/
def commissionDecisionTimely (historical : HistoricalContext) (afterPublicHearing : Bool) (daysSinceObjectionDeadline daysSinceHearingEnded : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (if afterPublicHearing then daysSinceHearingEnded ≤ 90 else daysSinceObjectionDeadline ≤ 30)

/-- C-5.1, s. 58. For decisions without suspension or revocation, effective date is signing or a later date indicated. -/
def ordinaryDecisionEffectiveDateMatches (historical : HistoricalContext) (signatureDate effectiveDate : Nat) (specifiedDate : Option Nat) : Prop :=
  historical.applicableVersionVerified ∧ (effectiveDate = max signatureDate (specifiedDate.getD signatureDate))

/-- C-5.1, s. 59. Commission may refuse admission of similar licence application recently rejected. -/
def recentSimilarApplicationRefusalGround (historical : HistoricalContext) (commissionFindsSimilar priorApplicationRejectedWithinSixMonths : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (commissionFindsSimilar ∧ priorApplicationRejectedWithinSixMonths)

/-- C-5.1, s. 60. Commission may review on request if Tribunal proceedings have not been brought. -/
def commissionReviewAvailableOnRequest (historical : HistoricalContext) (requested tribunalProceedingBrought : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (requested ∧ ¬ tribunalProceedingBrought)

/-- C-5.1, s. 61. Execution suspended when Commission agrees to review, subject to urgency decision. -/
def reviewExecutionSuspended (historical : HistoricalContext) (commissionAgreesToReview contraryDecisionForSpecialUrgency : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (commissionAgreesToReview ∧ ¬ contraryDecisionForSpecialUrgency)

/-- C-5.1, s. 62. Uncontested application may go to one member or designated person. -/
def uncontestedApplicationSingleDeciderAllowed (historical : HistoricalContext) (uncontested oneMember statutoryMinisterDesignate : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (uncontested ∧ (oneMember ∨ statutoryMinisterDesignate))

/-- C-5.1, s. 63. At least two members receive a licence objection. -/
def objectionPanelSizeSatisfied (historical : HistoricalContext) (members : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (2 ≤ members)

/-- C-5.1, s. 64. Three members decide a licence application referred to public hearing. -/
def publicHearingPanelSizeSatisfied (historical : HistoricalContext) (members : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (members = 3)

/-- C-5.1, s. 66. Commission or member may inquire into within-jurisdiction matters relevant to the Act or regulations. -/
def commissionInquiryWithinScope (historical : HistoricalContext) (commissionOrMember matterWithinJurisdiction relevantToActOrRegulations : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (commissionOrMember ∧ matterWithinJurisdiction ∧ relevantToActOrRegulations)

/-- C-5.1, s. 67. Qualifying statutory inquiry carries commissioner immunity. -/
def inquiryImmunityApplies (historical : HistoricalContext) (commissionOrMember inquiryUnder66 : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (commissionOrMember ∧ inquiryUnder66)

/-- C-5.1, s. 68. Minister may authorize compliance inspector. -/
def inspectorAuthorizationAvailable (historical : HistoricalContext) (ministerOfTransport compliancePurpose : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (ministerOfTransport ∧ compliancePurpose)

/-- C-5.1, s. 69. Authorized inspector or peace officer acts in course of duties for enforcement purpose. -/
def inspectionAuthorityContext (historical : HistoricalContext) (authorizedInspectorOrPeaceOfficer actingInPerformanceOfDuties relevantEnforcementPurpose : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (authorizedInspectorOrPeaceOfficer ∧ actingInPerformanceOfDuties ∧ relevantEnforcementPurpose)

/-- C-5.1, s. 70. Prohibition on hindering inspector or peace officer. -/
def obstructionProhibitionApplies (historical : HistoricalContext) (authorizedInspectorOrPeaceOfficer workHindered : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (authorizedInspectorOrPeaceOfficer ∧ workHindered)

/-- C-5.1, s. 71. Authorized inspector identifies themself and produces credentials. -/
def credentialDisplaySatisfied (historical : HistoricalContext) (identifiedSelf showedCertificate showedBadgeAsApplicable : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (identifiedSelf ∧ (showedCertificate ∨ showedBadgeAsApplicable))

/-- C-5.1, s. 72. Alternative statutory grounds for immediate vehicle seizure during section 69 inspection. -/
def vehicleSeizureLegalGate (historical : HistoricalContext) (peaceOfficer inspectionUnder69 reasonableCauseVehicleUsedInOffence riskOfAbsconding reasonableCauseSection2Offence : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (peaceOfficer ∧ inspectionUnder69 ∧ ((reasonableCauseVehicleUsedInOffence ∧ riskOfAbsconding) ∨ reasonableCauseSection2Offence))

/-- C-5.1, s. 73. Carrier or load owner retains responsibility for seized vehicle load. -/
def seizedLoadResponsibilityContinues (historical : HistoricalContext) (loadOfSeizedVehicle carrierOrLoadOwner : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (loadOfSeizedVehicle ∧ carrierOrLoadOwner)

/-- C-5.1, s. 74. Tribunal contest by eligible persons within 30 days of decision taking effect. -/
def tribunalContestTimelyAndEligible (historical : HistoricalContext) (daysSinceDecisionEffective : Nat) (affectedPerson opponent attorneyGeneral : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (daysSinceDecisionEffective ≤ 30 ∧ (affectedPerson ∨ opponent ∨ attorneyGeneral))

/-- C-5.1, s. 75. Attorney General can participate in hearing as party without notice. -/
def attorneyGeneralMayParticipate (historical : HistoricalContext) (attorneyGeneral tribunalHearing : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (attorneyGeneral ∧ tribunalHearing)

/-- C-5.1, s. 76. Tribunal cannot substitute its public interest assessment for Commission assessment. -/
def tribunalPublicInterestSubstitutionBar (historical : HistoricalContext) (tribunalAssessingFactOrLaw commissionPublicInterestAssessmentUnderAct : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (tribunalAssessingFactOrLaw ∧ commissionPublicInterestAssessmentUnderAct)

/-- C-5.1, s. 80. Government’s delegated power to prescribe licence classes or categories. -/
def governmentMayPrescribeLicenceClasses (historical : HistoricalContext) (proposedGovernmentRegulationSetsLicenceClassesOrCategories : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (proposedGovernmentRegulationSetsLicenceClassesOrCategories)

/-- C-5.1, s. 81. Commission may adopt procedural or internal management rules. -/
def commissionRulesScope (historical : HistoricalContext) (proceduralRule internalManagementRule : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (proceduralRule ∨ internalManagementRule)

/-- C-5.1, s. 82. Daily fine for sections 2, 23 or 26, by person type. -/
def listedSectionDailyFineWithinBounds (historical : HistoricalContext) (contravenedListedSection : Prop) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (contravenedListedSection ∧ (if naturalPerson then 250 ≤ dollars ∧ dollars ≤ 1500 else 1000 ≤ dollars ∧ dollars ≤ 6000))

/-- C-5.1, s. 83. Licence and section 32 report falsehoods and statutory fine. -/
def falseRepresentationFineWithinBounds (historical : HistoricalContext) (falseRepresentationToObtainLicence falseInformationInSection32Report : Prop) (dollars : Nat) : Prop :=
  historical.applicableVersionVerified ∧ ((falseRepresentationToObtainLicence ∨ falseInformationInSection32Report) ∧ 1000 ≤ dollars ∧ dollars ≤ 6000)

/-- C-5.1, s. 84. Daily fine for section 70 contravention. -/
def obstructionDailyFineWithinBounds (historical : HistoricalContext) (contravenedSection70 : Prop) (dollars : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (contravenedSection70 ∧ 250 ≤ dollars ∧ dollars ≤ 1500)

/-- C-5.1, s. 85. Daily residual-offence fines by person type. -/
def residualDailyFineWithinBounds (historical : HistoricalContext) (qualifyingResidualContravention : Prop) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (qualifyingResidualContravention ∧ (if naturalPerson then 125 ≤ dollars ∧ dollars ≤ 750 else 500 ≤ dollars ∧ dollars ≤ 3000))

/-- C-5.1, s. 86. Counselling, encouragement, incitement or intentional aid makes person party to offence. -/
def offencePartyLiabilityGate (historical : HistoricalContext) (offenceEstablished advisesEncouragesOrIncites intentionallyAidsByActOrOmission : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (offenceEstablished ∧ (advisesEncouragesOrIncites ∨ intentionallyAidsByActOrOmission))

/-- C-5.1, s. 87. Rebuttable remuneration presumption in prosecution. -/
def remunerationPresumptionApplies (historical : HistoricalContext) (contraventionProceeding truckTransportationService contraryEvidence : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (contraventionProceeding ∧ truckTransportationService ∧ ¬ contraryEvidence)

/-- C-5.1, s. 88. Covered officer or other participant may be deemed party to legal person’s offence. -/
def legalPersonOffencePartyGate (historical : HistoricalContext) (legalPersonCommittedOffence listedRelation participationOrAuthorization : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (legalPersonCommittedOffence ∧ listedRelation ∧ participationOrAuthorization)

end QuebecLaw.HistoricalTruckTransport.Provisions045To088
