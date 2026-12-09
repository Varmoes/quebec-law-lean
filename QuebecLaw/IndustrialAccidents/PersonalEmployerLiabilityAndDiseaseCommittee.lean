namespace QuebecLaw.IndustrialAccidents

/-- Section 340. A qualifying filing gives the decision the force of a final
    judgment without appeal of the competent court. -/
def personalLiabilityIndemnityDecisionFiledForEnforcement
    (finalIndemnityDecisionAgainstPersonallyLiableEmployer commissionOrBeneficiaryFiled
      filedWithCompetentCourtOffice : Bool) : Bool :=
  finalIndemnityDecisionAgainstPersonallyLiableEmployer && commissionOrBeneficiaryFiled &&
    filedWithCompetentCourtOffice

structure PersonalEmployerBenefitsNotice where
  written : Bool
  identifiesWorker : Bool
  specifiesBenefitDateNatureAndAmount : Bool
  explainsReviewRight : Bool

/-- Section 341. The qualifying written notice constitutes a notice of assessment. -/
def PersonalEmployerBenefitsNotice.meetsSection341 (notice : PersonalEmployerBenefitsNotice)
    (employerPersonallyLiable commissionFurnishedCoveredBenefits : Bool) : Bool :=
  employerPersonallyLiable && commissionFurnishedCoveredBenefits && notice.written &&
    notice.identifiesWorker && notice.specifiesBenefitDateNatureAndAmount &&
    notice.explainsReviewRight

/-- Section 342. -/
def commissionMayAdvanceBenefitsForPersonallyLiableEmployer
    (benefitsDueByPersonallyLiableEmployer commissionConsidersNecessaryForPromptPayment : Bool) :
    Bool :=
  benefitsDueByPersonallyLiableEmployer && commissionConsidersNecessaryForPromptPayment

def commissionMustClaimAdvancedBenefitsByWrittenAssessmentNotice
    (commissionPaidBenefitsDueByPersonallyLiableEmployer : Bool) : Bool :=
  commissionPaidBenefitsDueByPersonallyLiableEmployer

/-- Section 343. The annual assessment is calculated according to regulatory
    percentage and minimum, both supplied as assessed amounts on the same basis. -/
def personalLiabilityAnnualAdministrationAssessment
    (amountAtRegulatoryPercentage minimumAssessment : Nat) : Nat :=
  max amountAtRegulatoryPercentage minimumAssessment

/-- Section 344. Covers disappearance or insolvency of both the employer and
    applicable insurer, surety or warrantor. -/
def commissionMustPayBenefitsOnPersonalEmployerDefault
    (benefitsDueByPersonallyLiableEmployer employerDisappearedOrInsolvent
      responsibleInsurerSuretyOrWarrantorDisappearedOrInsolvent : Bool) : Bool :=
  benefitsDueByPersonallyLiableEmployer && employerDisappearedOrInsolvent &&
    responsibleInsurerSuretyOrWarrantorDisappearedOrInsolvent

def personalLiabilityAdditionalAnnualAssessmentWithinLimit
    (aggregateProceeds administrationCosts : Nat) : Bool :=
  decide (4 * aggregateProceeds ≤ administrationCosts)

def additionalAssessmentSubrogationLimit (amountEmployerPaid : Nat) : Nat := amountEmployerPaid

inductive PersonalLiabilityAssessmentRule where
  | section315_1Through315_4
  | section319
  | section321Through321_3
  | section323_2Through323_5
  | otherRuleOfDivisionFiveChapterNine
  | outsideDivisionFiveChapterNine

/-- Section 345. -/
def PersonalLiabilityAssessmentRule.appliesUnderSection345 :
    PersonalLiabilityAssessmentRule → Bool
  | .otherRuleOfDivisionFiveChapterNine => true
  | _ => false

/-- Section 346. -/
def personallyLiableEmployerMaySeekCivilRecovery
    (employerPersonallyLiable paidBenefitWithoutEntitlementOrInExcess
      permittedSubjectToSections129And363 : Bool) : Bool :=
  employerPersonallyLiable && paidBenefitWithoutEntitlementOrInExcess &&
    permittedSubjectToSections129And363

/-- Section 347. Section 447 applies to recourse under section 446. -/
def personallyLiableEmployerMayExerciseCommissionSubrogationRecourse
    (employerPersonallyLiable applicableConditionsOfSections446And447Met : Bool) : Bool :=
  employerPersonallyLiable && applicableConditionsOfSections446And447Met

/-- Section 348. Scope is pre-change accidents or occupational diseases reported before change.
    A voluntary transfer to the fund requires acceptance and remittance of a qualifying reserve. -/
def commissionMayChargePreChangeLiabilitiesToFund
    (employerPersonallyLiable requestedChapterNineAndCommissionAccepted
      reserveCoveringBenefitsAndSection343AssessmentRemitted : Bool) : Bool :=
  employerPersonallyLiable && requestedChapterNineAndCommissionAccepted &&
    reserveCoveringBenefitsAndSection343AssessmentRemitted

def employerRetainingPreChangeLiabilitiesMustProvideSecurity
    (chapterNineRequestAccepted employerChoseNotToRemitReserve : Bool) : Bool :=
  chapterNineRequestAccepted && employerChoseNotToRemitReserve

def employerRetainingPreChangeLiabilitiesHasRequiredSecurity
    (section334CompliantContract filedIrrevocableLetterOfCreditUnderSection334_1 : Bool) : Bool :=
  section334CompliantContract || filedIrrevocableLetterOfCreditUnderSection334_1

def commissionReserveDemandBindsEmployerOrRelevantGuarantor
    (becameSubjectToChapterNineUnderSection336 failedToProvideRequiredSecurity
      commissionRequestedReserve : Bool) : Bool :=
  commissionRequestedReserve && (becameSubjectToChapterNineUnderSection336 ||
    failedToProvideRequiredSecurity)

/-- Section 348.1. -/
def scientificCommitteeOnOccupationalDiseasesEstablished : Bool := true

inductive OccupationalDiseaseCommitteeMandate where
  | scientificMonitoringAndResearchAnalysis
  | analyzeCausalLinksWithOccupationalContaminantsAndRisks
  | produceWrittenOpinionsOnIdentificationAndCriteria
  | examineMatterSubmittedByMinisterOrCommission
  | otherMandateConferredUnderCommissionAdministeredActs
  | other

/-- Section 348.2. -/
def OccupationalDiseaseCommitteeMandate.withinStatutoryScope :
    OccupationalDiseaseCommitteeMandate → Bool
  | .other => false
  | _ => true

def occupationalDiseaseCommitteeRecommendationsAccountForRequiredRealities
    (accountsForRealitiesSpecificToWomenAndMen : Bool) : Bool :=
  accountsForRealitiesSpecificToWomenAndMen

def occupationalDiseaseCommitteeMayUseExpertSubcommitteesConsultationOrCommissionedWork
    (forAuthorizedMandate : Bool) : Bool :=
  forAuthorizedMandate

/-- Section 348.3. -/
def occupationalDiseaseCommitteeMustSendOpinionsToCommissionAndMinister : Bool := true

inductive OccupationalDiseaseCommitteePublicationDeadline where
  | withinOneYearOfReceipt
  | beforeDraftRegulationPublication
  | alreadyPublic
  | subjectToAccessLegislationRestriction
  deriving DecidableEq

def occupationalDiseaseCommitteePublicationDeadline
    (accessLegislationPermits alreadyPublic relevantToSection454_1Paragraph1Draft : Bool) :
    OccupationalDiseaseCommitteePublicationDeadline :=
  if alreadyPublic then .alreadyPublic
  else if !accessLegislationPermits then .subjectToAccessLegislationRestriction
  else if relevantToSection454_1Paragraph1Draft then .beforeDraftRegulationPublication
  else .withinOneYearOfReceipt

structure OccupationalDiseaseCommitteeComposition where
  memberCount : Nat
  governmentAppointmentsAfterInvitation : Bool
  professionalOrdersAndAdvisoryCommitteeConsulted : Bool
  specialistPhysician : Bool
  secondRelevantPhysician : Bool
  occupationalHygieneOrHealthGraduate : Bool
  epidemiologyGraduate : Bool

/-- Section 348.4. Qualification fields represent the listed professional and degree requirements. -/
def OccupationalDiseaseCommitteeComposition.meetsSection348_4
    (facts : OccupationalDiseaseCommitteeComposition) : Bool :=
  decide (facts.memberCount = 5) && facts.governmentAppointmentsAfterInvitation &&
    facts.professionalOrdersAndAdvisoryCommitteeConsulted &&
    facts.specialistPhysician && facts.secondRelevantPhysician &&
    facts.occupationalHygieneOrHealthGraduate && facts.epidemiologyGraduate

def occupationalDiseaseCommitteeChairAppointmentMeetsSection348_4
    (designatedByGovernment chairIsCommitteeMember : Bool) : Bool :=
  designatedByGovernment && chairIsCommitteeMember

/-- Section 348.5. Appointments are renewable. -/
def occupationalDiseaseCommitteeTermWithinLimit (years : Nat) : Bool := decide (years ≤ 5)

def occupationalDiseaseCommitteeMemberHoldsOver
    (termExpired reappointedOrReplaced : Bool) : Bool :=
  termExpired && !reappointedOrReplaced

/-- Section 348.6. -/
def committeeVacancyMustBeFilledByOriginalMethod (vacancyDuringTerm : Bool) : Bool :=
  vacancyDuringTerm

/-- Section 348.7. -/
def occupationalDiseaseCommitteeAnnualReportComplies
    (chairSentToCommissionAndMinister onDateSetByMinister allRequiredInformationIncluded : Bool) :
    Bool :=
  chairSentToCommissionAndMinister && onDateSetByMinister && allRequiredInformationIncluded

/-- Section 348.8. The Commission finances Committee activity expenditures. -/
def occupationalDiseaseCommitteeFundingAgreementComplies
    (commissionAndMinisterAgreed annualCommissionAuthorizationProvided
      commissionPrioritiesConsidered annualExpenditureReportProvided : Bool) : Bool :=
  commissionAndMinisterAgreed && annualCommissionAuthorizationProvided &&
    commissionPrioritiesConsidered && annualExpenditureReportProvided

/-- Section 348.9. -/
def occupationalDiseaseCommitteeMemberProtectedFromProceedings
    (committeeMember actInPerformanceOfDuties goodFaith : Bool) : Bool :=
  committeeMember && actInPerformanceOfDuties && goodFaith

end QuebecLaw.IndustrialAccidents
