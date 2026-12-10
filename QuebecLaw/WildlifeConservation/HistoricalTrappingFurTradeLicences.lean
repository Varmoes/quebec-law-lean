namespace QuebecLaw.WildlifeConservation.HistoricalTrappingFurTradeLicences

/-- Application requires verified historical status for the particular event. -/
def historicalApplicability (verifiedApplicableVersionBeforeRevocation : Prop) : Prop :=
  verifiedApplicableVersionBeforeRevocation

/-- Section 1. Québec trapping and fur trade with special-rule qualification. -/
def regulationWithinScope
    (quebecTrappingOrFurTrade supersedingSpecialRuleApplies : Prop) : Prop :=
  quebecTrappingOrFurTrade ∧ ¬ supersedingSpecialRuleApplies

/-- Section 2. Statutory species designation and management-unit cross-reference. -/
def isListedFurbearer
    (listedInScheduleZeroOneOfRegulation21 : Prop) : Prop :=
  listedInScheduleZeroOneOfRegulation21

/-- Section 5. Minor use of adult licence with accompaniment and credential conditions. -/
def minorLicenceUsePermitted
    (userAge holderAge : Nat) (professionalLicence verifiedAccompanimentAndLicenceCustody accompanyingSpouseResident codePCertificateCarriedBySpouse : Prop) : Prop :=
  userAge < 18 ∧ 18 ≤ holderAge ∧ professionalLicence ∧ verifiedAccompanimentAndLicenceCustody ∧ (accompanyingSpouseResident → codePCertificateCarriedBySpouse)

/-- Section 6. Family use of professional holder licence, subject to §5 where applicable. -/
def familyLicenceUsePermitted
    (coveredSpouseOrChild subjectToSection5RequirementsSatisfied accompaniedByHolder carriesLicence resident carriesCodePCertificate : Prop) : Prop :=
  coveredSpouseOrChild ∧ subjectToSection5RequirementsSatisfied ∧ (accompaniedByHolder ∨ carriesLicence) ∧ (resident → carriesCodePCertificate)

/-- Section 7. Student licence-use and credential rules for ages eighteen through twenty-four. -/
def studentLicenceUsePermitted
    (age : Nat) (eligibleEnrollment qualifiesUnderSection6 adultHolderAccompanimentAndDocumentsCompliant studentCardCarried resident codePCertificateCarried : Prop) : Prop :=
  18 ≤ age ∧ age ≤ 24 ∧ eligibleEnrollment ∧ (qualifiesUnderSection6 ∨ adultHolderAccompanimentAndDocumentsCompliant) ∧ studentCardCarried ∧ (resident → codePCertificateCarried)

/-- Section 11. Statutory identification, coupon origin in exclusive territory, and continued identification legal requirements. -/
def regulatedCaptureIdentificationCompliant
    (coveredCapture requiredIdentificationBeforeMovement provenanceRulesMet maintainedIdentificationForApplicablePeriod : Prop) : Prop :=
  coveredCapture → requiredIdentificationBeforeMovement ∧ provenanceRulesMet ∧ maintainedIdentificationForApplicablePeriod

/-- Section 13. Registration within fifteen days after departure, with immediate officer registration on request. -/
def regulatedCaptureRegistrationCompliant
    (coveredCapture officerRequestsImmediateRegistration officerRegistersImmediately otherwiseRegisteredWithMinisterOrDelegate usingPrescribedFormWithRequiredInformation : Prop) (daysSinceDeparture : Nat) : Prop :=
  coveredCapture → ((officerRequestsImmediateRegistration → officerRegistersImmediately) ∧ (¬ officerRequestsImmediateRegistration → otherwiseRegisteredWithMinisterOrDelegate ∧ usingPrescribedFormWithRequiredInformation ∧ daysSinceDeparture ≤ 15))

/-- Section 14. Eight legal eligibility conditions for qualifying territory, including lottery and two-year revocation screen. -/
def exclusiveTrappingLeaseEligibility
    (age : Nat) (unleasedQualifyingTerritory resident certificateOfCompetency writtenMinisterialApplication identityDetails selectedByLot alreadyHoldsExclusiveLease collectiveBeaverReserveRights recentDisqualifyingRevocation : Prop) : Prop :=
  18 ≤ age ∧ unleasedQualifyingTerritory ∧ resident ∧ certificateOfCompetency ∧ writtenMinisterialApplication ∧ identityDetails ∧ selectedByLot ∧ ¬ alreadyHoldsExclusiveLease ∧ ¬ collectiveBeaverReserveRights ∧ ¬ recentDisqualifyingRevocation

/-- Section 15. Nine-year term, renewed automatically subject to §90 and continued eligibility. -/
def exclusiveTrappingLeaseRenewal
    (termYears : Nat) (section90Permits residentAdult competencyCertificate noCollectiveBeaverReserveRights : Prop) : Prop :=
  termYears = 9 ∧ section90Permits ∧ residentAdult ∧ competencyCertificate ∧ noCollectiveBeaverReserveRights

/-- Section 16. Archived floor and rate for exact area-based annual rent without rounding. -/
def archivedAnnualRentExact
    (areaSquareMetres numerator denominator : Nat) : Prop :=
  0 < denominator ∧ numerator * 1000000 = max (222 * areaSquareMetres) (2220 * 1000000) * denominator

/-- Section 17. Annual minimum commercial reporting/trade gate for qualifying licence holder, with small-territory tier. -/
def annualFurTradeObligationCompliant
    (eligibleProfessionalLessee licensedTradeCounterparty allPeltsUndressedAndFromLeaseTerritory : Prop) (leaseAreaSquareMetres tradedPelts representedSpecies : Nat) : Prop :=
  eligibleProfessionalLessee → licensedTradeCounterparty ∧ allPeltsUndressedAndFromLeaseTerritory ∧ (if leaseAreaSquareMetres ≤ 20000000 then 10 ≤ tradedPelts ∧ 3 ≤ representedSpecies else 15 ≤ tradedPelts ∧ 5 ≤ representedSpecies)

/-- Section 18. Value cap for structures covered by §§19–20. -/
def structureValueCompliant
    (valueDollars : Nat) : Prop :=
  valueDollars ≤ 12400

/-- Section 19. Regulatory gate for permitted primary lease structures. -/
def primaryStructuresCompliant
    (ministerInformedOnLeasePlan builtWithinTwoYearsOfNotice setbacksMet outsideProtectedYards permittedStructureTypes noPermanentFoundation compliantStoreysAndMezzanine cabinShedSeparationCompliant toiletAndShedAccessCompliant ministerIdentificationPosted duniereLease stateDomainLand : Prop) (totalArea cabinArea : Nat) : Prop :=
  ministerInformedOnLeasePlan ∧ builtWithinTwoYearsOfNotice ∧ setbacksMet ∧ outsideProtectedYards ∧ permittedStructureTypes ∧ totalArea ≤ 55 ∧ cabinArea ≤ 45 ∧ noPermanentFoundation ∧ compliantStoreysAndMezzanine ∧ cabinShedSeparationCompliant ∧ toiletAndShedAccessCompliant ∧ ministerIdentificationPosted ∧ (duniereLease → stateDomainLand)

/-- Section 20. Regulatory gate for qualifying second cabin and outhouse. -/
def secondaryStructuresCompliant
    (leaseAreaSquareKilometres cabinSquareMetres : Nat) (oneOuthouseOnly ministerInformedOnLeasePlan builtWithinTwoYearsOfNotice setbacksMet outsideProtectedYards noPermanentFoundation oneStorey toiletCannotAccessCabin platePosted : Prop) : Prop :=
  100 ≤ leaseAreaSquareKilometres ∧ cabinSquareMetres ≤ 15 ∧ oneOuthouseOnly ∧ ministerInformedOnLeasePlan ∧ builtWithinTwoYearsOfNotice ∧ setbacksMet ∧ outsideProtectedYards ∧ noPermanentFoundation ∧ oneStorey ∧ toiletCannotAccessCabin ∧ platePosted

/-- Section 22. Transfer of rights and obligations conditioned on credentials, written filing, past activity, disqualification screens, deed and signatures. -/
def leaseTransferCompliant
    (transfereeHoldsCodeP writtenApplicationNamesTransferee timelyByAugustFirst includesRequiredStructureDeed transferorQualifiedPriorYearActivity transferorNoDisqualificationWithinTwoYears noRevocationNotice transferorSignedAndReturnedAmendment transfereeNoDisqualificationWithinTwoYears transfereeNoBeaverReserveRights transfereeSignedAmendment : Prop) : Prop :=
  transfereeHoldsCodeP ∧ writtenApplicationNamesTransferee ∧ timelyByAugustFirst ∧ includesRequiredStructureDeed ∧ transferorQualifiedPriorYearActivity ∧ transferorNoDisqualificationWithinTwoYears ∧ noRevocationNotice ∧ transferorSignedAndReturnedAmendment ∧ transfereeNoDisqualificationWithinTwoYears ∧ transfereeNoBeaverReserveRights ∧ transfereeSignedAmendment

/-- Section 2. The responsible decision establishes a management unit. -/
def managementUnitRecognized (establishedUnderRegulation14Decision : Prop) : Prop :=
  establishedUnderRegulation14Decision

/-- Sections 5 and 6. The eligible user's regulated activity is attributed to the licence holder. -/
def statutoryAttribution (eligibleUseUnderFiveOrSix coveredCapture : Prop) : Prop :=
  eligibleUseUnderFiveOrSix ∧ coveredCapture

/-- Section 7. Documents must be presented on a covered request. -/
def studentCredentialPresentationCompliant (coveredOfficialRequests presentedRequiredDocuments :
    Prop) : Prop :=
  coveredOfficialRequests → presentedRequiredDocuments

/-- Section 16. The archived amounts are subject to annual CPI adjustment and publication. -/
def annualAdjustmentCompliant (annualAdjustmentDue usedStatCanJuneYearOverYearGeneralCPI
    ministerPublishedInPartOneOrOtherAppropriateMeans : Prop) : Prop :=
  annualAdjustmentDue →
    usedStatCanJuneYearOverYearGeneralCPI ∧ ministerPublishedInPartOneOrOtherAppropriateMeans

def rentPaymentCompliant (oneInstalment withinSeptemberFirstToNovemberFirst : Prop) : Prop :=
  oneInstalment ∧ withinSeptemberFirstToNovemberFirst

end QuebecLaw.WildlifeConservation.HistoricalTrappingFurTradeLicences
