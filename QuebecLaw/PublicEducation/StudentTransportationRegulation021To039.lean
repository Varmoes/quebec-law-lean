/-! Partial models for I-13.3,R.12 archive positions 21–39. -/

namespace QuebecLaw.PublicEducation.StudentTransportationRegulation021To039

/-- Section 18. Per-carrier cap with exception below six carriers, and aggregate cap of ten. -/
def singleVehicleAwardsWithinLimit (applies : Prop) (qualifyingDirectAwardRoute : Prop) (carriersForAllServices awardsToOneCarrier totalSingleVehicleAwards : Nat) : Prop :=
  applies ∧ (qualifyingDirectAwardRoute ∧ (6 ≤ carriersForAllServices → awardsToOneCarrier ≤ 1) ∧ totalSingleVehicleAwards ≤ 10)

/-- Section 19. Covered classification limited to sections 16 and 17. -/
def transportClassificationWithinScope (applies : Prop) (section16Or17 verifiedListedDisabilityOrDifficulty : Prop) : Prop :=
  applies ∧ (section16Or17 ∧ verifiedListedDisabilityOrDifficulty)

/-- Section 20. Negotiated activity transport after classes begin. -/
def activityTransportMayBeNegotiated (applies : Prop) (regularClassesAlreadyBegun existingCarrierOrCharteredPermit educationalSportsOrCulturalPurpose : Prop) : Prop :=
  applies ∧ (regularClassesAlreadyBegun ∧ existingCarrierOrCharteredPermit ∧ educationalSportsOrCulturalPurpose)

/-- Section 21. Public tender notice uses approved electronic system. -/
def publicTenderPublicationCompliant (applies : Prop) (noticeCirculated approvedGovernmentElectronicSystem : Prop) : Prop :=
  applies ∧ (noticeCirculated ∧ approvedGovernmentElectronicSystem)

/-- Section 22. Six required tender notice elements. -/
def tenderNoticeContainsRequiredTerms (applies : Prop) (term locations requiredDepositOrSecurity documentsLocation closingPlaceDateTime openingPlaceDateTime : Prop) : Prop :=
  applies ∧ (term ∧ locations ∧ requiredDepositOrSecurity ∧ documentsLocation ∧ closingPlaceDateTime ∧ openingPlaceDateTime)

/-- Section 23. Carrier group proof and exact guarantee ratios for surety and other qualified instruments. -/
def carrierGroupExceptionAvailable (applies : Prop) (nonProfitLegalPerson exclusiveUseOfContractedFleet relevantSchoolYear solidaryUndertakingShown : Prop) (carrierMembers schoolBusesOrMinibuses : Nat) : Prop :=
  applies ∧ (nonProfitLegalPerson ∧ exclusiveUseOfContractedFleet ∧ relevantSchoolYear ∧ solidaryUndertakingShown ∧ 50 ≤ carrierMembers ∧ 2000 ≤ schoolBusesOrMinibuses)

/-- Section 23. Carrier group proof and exact guarantee ratios for surety and other qualified instruments. -/
def standardGuaranteeAmountMet (applies : Prop) (qualifiedInstrument isSuretyBond : Prop) (guaranteeAmount contractPrice : Nat) : Prop :=
  applies ∧ (qualifiedInstrument ∧ ((isSuretyBond ∧ 100 * guaranteeAmount = 35 * contractPrice) ∨ (¬ isSuretyBond ∧ 100 * guaranteeAmount = 20 * contractPrice)))

/-- Section 24. Fifteenth day earliest tender close. -/
def tendersCanClose (applies : Prop) (daysAfterPublication : Nat) : Prop :=
  applies ∧ (15 ≤ daysAfterPublication)

/-- Section 25. Opening by authorized representative with two or more witnesses. -/
def openingRequirementsMet (applies : Prop) (authorizedRepresentative atPlaceDateAndTimeInNotice : Prop) (witnesses : Nat) : Prop :=
  applies ∧ (authorizedRepresentative ∧ atPlaceDateAndTimeInNotice ∧ 2 ≤ witnesses)

/-- Section 26. Required oral disclosures. -/
def openingDisclosuresMade (applies : Prop) (namesReadAloud pricesReadAloud depositOrSecurityAmountsReadAloud : Prop) : Prop :=
  applies ∧ (namesReadAloud ∧ pricesReadAloud ∧ depositOrSecurityAmountsReadAloud)

/-- Section 27. Withdrawal before closing or qualifying conflicting award before acceptance. -/
def withdrawalPermitted (applies : Prop) (beforeClosing beforeAcceptance eligibleOtherContract sameSchoolYear competingUseOfVehicles : Prop) : Prop :=
  applies ∧ (beforeClosing ∨ (beforeAcceptance ∧ eligibleOtherContract ∧ sameSchoolYear ∧ competingUseOfVehicles))

/-- Section 28. Decision and written notice within 30 days. -/
def tenderDecisionTimely (applies : Prop) (decisionMade tenderersNotifiedInWriting : Prop) (daysAfterOpening : Nat) : Prop :=
  applies ∧ (decisionMade ∧ tenderersNotifiedInWriting ∧ daysAfterOpening ≤ 30)

/-- Section 29. Negotiation window and advance written notice for same specified services. -/
def postTenderNegotiationPermitted (applies : Prop) (sameServicesAndConditions writtenAdvanceNoticeToTenderers : Prop) (daysAfterOpening : Nat) : Prop :=
  applies ∧ (sameServicesAndConditions ∧ writtenAdvanceNoticeToTenderers ∧ daysAfterOpening ≤ 30)

/-- Section 30. Negotiated award at least five percent below lowest tender under alternative party conditions. -/
def negotiatedAwardPermitted (applies : Prop) (section29Met partyWasTenderer noneAgreedAtNewPrice : Prop) (negotiatedPrice lowestTender : Nat) : Prop :=
  applies ∧ (section29Met ∧ (partyWasTenderer ∨ noneAgreedAtNewPrice) ∧ 100 * negotiatedPrice ≤ 95 * lowestTender)

/-- Section 31. Age limit and 13-year certificate exception; guarantee clause subject to carrier group exception. -/
def vehicleAgeRuleSatisfied (applies : Prop) (coveredBusOrMinibus certificateFromSAAQOrMandatary withinCurrentSchoolYear : Prop) (ageByModelYear : Nat) : Prop :=
  applies ∧ (coveredBusOrMinibus ∧ (ageByModelYear ≤ 12 ∨ (ageByModelYear = 13 ∧ certificateFromSAAQOrMandatary ∧ withinCurrentSchoolYear)))

/-- Section 31. Age limit and 13-year certificate exception; guarantee clause subject to carrier group exception. -/
def contractGuaranteeClauseRequired (applies : Prop) (section31Applies carrierProvesGroupException : Prop) : Prop :=
  applies ∧ (section31Applies ∧ ¬ carrierProvesGroupException)

/-- Section 32. Specifications incorporated with vehicle number and capacity and kilometres. -/
def transportContractSpecsClauseCompliant (applies : Prop) (specificationsIntegrated vehicleNumberAndCapacity kilometresRequired : Prop) : Prop :=
  applies ∧ (specificationsIntegrated ∧ vehicleNumberAndCapacity ∧ kilometresRequired)

/-- Section 33. Eight-school-year cap and annual adjustment clause over one year, subject to section 34 exemption. -/
def transportContractTermAndAdjustmentCompliant (applies : Prop) (adjustmentClauseExempt annualAdjustmentClause : Prop) (schoolYears : Nat) : Prop :=
  applies ∧ (schoolYears ≤ 8 ∧ (1 < schoolYears → adjustmentClauseExempt ∨ annualAdjustmentClause))

/-- Section 34. Exception from sections 31, 32 and first paragraph of 33. -/
def specifiedContractClausesExempt (applies : Prop) (section13Or14Contract performedWithSchoolChildrenVehicle : Prop) : Prop :=
  applies ∧ (section13Or14Contract ∨ performedWithSchoolChildrenVehicle)

/-- Section 34. Exception from sections 31, 32 and first paragraph of 33. -/
def studentCountRequired (applies : Prop) (section13Or14Contract : Prop) : Prop :=
  applies ∧ (section13Or14Contract)

end QuebecLaw.PublicEducation.StudentTransportationRegulation021To039
