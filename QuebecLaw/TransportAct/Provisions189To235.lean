namespace QuebecLaw.TransportAct.Provisions189To235

/-- T-12, s. 48.36.4. Ticket by-law publication and commencement at day 15 or a specified later date. -/
def ticketBylawEffectiveTiming (newspaperDistributedInMunicipality : Prop) (daysSincePublication laterSpecifiedDayOffset : Nat) : Prop :=
  newspaperDistributedInMunicipality ∧ max 15 laterSpecifiedDayOffset ≤ daysSincePublication

/-- T-12, s. 48.36.5. Ticket by-law continues to apply to outside travel under the municipal carrier contract. -/
def ticketBylawAppliesOutsideMunicipality (travelUnderCarrierContractWithMunicipality : Prop) : Prop :=
  travelUnderCarrierContractWithMunicipality

/-- T-12, s. 48.36.6. Fine bounds for the subdivision’s inspector interference offence. -/
def inspectorInterferenceFine (offenceEstablished : Prop) (dollars : Nat) : Prop :=
  offenceEstablished ∧ 250 ≤ dollars ∧ dollars ≤ 500

/-- T-12, s. 48.36.7. Municipality can institute proceedings for offences under this subdivision. -/
def municipalProceedingAuthorized (offenceUnderSubdivision : Prop) : Prop :=
  offenceUnderSubdivision

/-- T-12, s. 48.36.8. For an outside offence, the court for the place of commission has jurisdiction. -/
def outsideMunicipalityCourtHasJurisdiction (subdivisionOffence committedOutside courtCoversPlaceOfOffence : Prop) : Prop :=
  subdivisionOffence ∧ committedOutside ∧ courtCoversPlaceOfOffence

/-- T-12, s. 48.36.9. Fine goes to the prosecuting municipality. -/
def fineBelongsToMunicipality (municipalityInstitutedProceedings : Prop) : Prop :=
  municipalityInstitutedProceedings

/-- T-12, s. 48.37. Division applies with necessary modifications to exercising intermunicipal board. -/
def divisionExtendsToIntermunicipalBoard (exercisesDivisionPowers : Prop) : Prop :=
  exercisesDivisionPowers

/-- T-12, s. 48.38. Exclusion for territory within a public transit body, with a North or South Shore local municipality exception. -/
def municipalityExcludedFromDivision (withinPublicTransitBodyTerritory northOrSouthShoreLocalMunicipality : Prop) : Prop :=
  withinPublicTransitBodyTerritory ∧ ¬ northOrSouthShoreLocalMunicipality

/-- T-12, s. 48.39. Local paratransit contract duty where qualifying public coverage is absent. -/
def localParatransitContractRequired (localMunicipality servedByPublicBodyOfferingParatransit : Prop) : Prop :=
  localMunicipality ∧ ¬ servedByPublicBodyOfferingParatransit

/-- T-12, s. 48.40. Immediate transmission of contract copy to both recipients. -/
def paratransitContractCopyDutySatisfied (sentImmediatelyToMinister sentImmediatelyToCommission : Prop) : Prop :=
  sentImmediatelyToMinister ∧ sentImmediatelyToCommission

/-- T-12, s. 48.41. Fare commencement requires publication, posting and the statutory 30-day wait. -/
def fareCommencementTimingSatisfied (certifiedCopyPublishedAndPosted : Prop) (daysSincePublicationAndPosting : Nat) : Prop :=
  certifiedCopyPublishedAndPosted ∧ 30 ≤ daysSincePublicationAndPosting

/-- T-12, s. 48.42. Sections 48.39–48.41 apply to exercising boards with modifications. -/
def paratransitSectionsExtendToBoard (exercisesPowersInSections48p39Through48p41 : Prop) : Prop :=
  exercisesPowersInSections48p39Through48p41

/-- T-12, s. 48.43. Special-service subsidy requires a qualifying nonprofit and prior service agreement. -/
def subsidyServiceAgreementGate (nonprofitSpecialServiceProvider serviceAgreementMadeBeforeGrant : Prop) : Prop :=
  nonprofitSpecialServiceProvider ∧ serviceAgreementMadeBeforeGrant

/-- T-12, s. 49. Inquiry authority and subject-matter gate. -/
def commissionInquiryWithinScope (commissionMemberOrMinisterDesignateOrCommission matterWithinCommissionCompetence : Prop) : Prop :=
  commissionMemberOrMinisterDesignateOrCommission ∧ matterWithinCommissionCompetence

/-- T-12, s. 49.1. Public inquiry commissioner immunity applies to qualifying inquiry actors. -/
def publicInquiryImmunityExtends (inquiryUnder49 qualifyingInquiryActor : Prop) : Prop :=
  inquiryUnder49 ∧ qualifyingInquiryActor

/-- T-12, s. 49.2. Minister or Commission can authorize compliance inspectors within statutory mandate. -/
def inspectorAuthorizationAvailable (authorizedByMinisterOrCommission compliancePurposeWithinMandate : Prop) : Prop :=
  authorizedByMinisterOrCommission ∧ compliancePurposeWithinMandate

/-- T-12, s. 50. Hindering a listed official in the discharge of duties is forbidden. -/
def obstructionProhibited (coveredOfficialDischargingDuties hindered : Prop) : Prop :=
  coveredOfficialDischargingDuties ∧ hindered

/-- T-12, s. 50.1. Authorized inquiry or inspection officer identifies themself and presents applicable credentials. -/
def inquiryInspectionIdentificationSatisfied (identifiedSelf showedCertificate showedBadgeWhereApplicable : Prop) : Prop :=
  identifiedSelf ∧ (showedCertificate ∨ showedBadgeWhereApplicable)

/-- T-12, s. 51. Eligible persons and 30-day deadline to contest before the Tribunal administratif du Québec. -/
def commissionDecisionContestTimelyAndEligible (concernedPerson objector attorneyGeneral : Prop) (daysAfterEffectiveDate : Nat) : Prop :=
  (concernedPerson ∨ objector ∨ attorneyGeneral) ∧ daysAfterEffectiveDate ≤ 30

/-- T-12, s. 52. Attorney General can take part as a party at Tribunal hearing without notice. -/
def attorneyGeneralHearingParticipationAvailable (attorneyGeneral tribunalHearing : Prop) : Prop :=
  attorneyGeneral ∧ tribunalHearing

/-- T-12, s. 53. Error of law or significant or determinative factual error opens statutory exception to re-evaluation bar. -/
def reevaluationExceptionApplies (errorOfLaw determinativeErrorOfFact : Prop) : Prop :=
  errorOfLaw ∨ determinativeErrorOfFact

/-- T-12, s. 73. Fine for contravention of section 50. -/
def section50FineWithinBounds (contravenesSection50 : Prop) (dollars : Nat) : Prop :=
  contravenesSection50 ∧ 700 ≤ dollars ∧ dollars ≤ 2100

/-- T-12, s. 74. Per-day bounds for qualifying general offences. -/
def generalOffenceDailyFineWithinBounds (qualifyingOffence : Prop) (subsequent : Bool) (dollars : Nat) : Prop :=
  qualifyingOffence ∧ (if subsequent then 250 ≤ dollars ∧ dollars ≤ 750 else 125 ≤ dollars ∧ dollars ≤ 375)

/-- T-12, s. 74.1. Daily fine for sections 36 or 43 contravention. -/
def listedSectionDailyFineWithinBounds (contravenesSection36Or43 : Prop) (subsequent : Bool) (dollars : Nat) : Prop :=
  contravenesSection36Or43 ∧ (if subsequent then 1500 ≤ dollars ∧ dollars ≤ 2500 else 500 ≤ dollars ∧ dollars ≤ 1500)

/-- T-12, s. 74.1.1. Daily fine for section 42 contravention. -/
def section42DailyFineWithinBounds (contravenesSection42 : Prop) (subsequent : Bool) (dollars : Nat) : Prop :=
  contravenesSection42 ∧ (if subsequent then 750 ≤ dollars ∧ dollars ≤ 2250 else 250 ≤ dollars ∧ dollars ≤ 750)

end QuebecLaw.TransportAct.Provisions189To235
