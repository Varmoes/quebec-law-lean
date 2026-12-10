namespace QuebecLaw.MunicipalMontrealTransit.Provisions047To092

/-- The repealed Act is modeled only on verified historical facts before June 1, 2017. -/
def historicallyApplicable (dateKey : Nat) (historicalVersionVerified : Prop) : Prop :=
  dateKey < 20170601 ∧ historicalVersionVerified

/-- C-60.1, s. 26. Models the continuous contract requirement. -/
def boardCarrierCoverageSatisfied (dateKey : Nat) (historicalVersionVerified : Prop) (boardHasCarrierContractThroughoutAgreement : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (boardHasCarrierContractThroughoutAgreement)

/-- C-60.1, s. 27. Models the two extra approvals for external links. -/
def municipalityOtherTransportContractAvailable (dateKey : Nat) (historicalVersionVerified : Prop) (agreementParty compliesWithTransportAct linksOutsideTerritory agencyAndBoardApprovedBeforehand : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (agreementParty ∧ compliesWithTransportAct ∧ (linksOutsideTerritory → agencyAndBoardApprovedBeforehand))

/-- C-60.1, s. 27.1. Models deficit allocation to the requesting municipality. -/
def accessibleServiceDeficitBorneByRequester (dateKey : Nat) (historicalVersionVerified : Prop) (requestedAndBoardOrganizedCoveredAccessibleService serviceHasDeficit : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (requestedAndBoardOrganizedCoveredAccessibleService ∧ serviceHasDeficit)

/-- C-60.1, s. 27.2. Models the mandatory contribution agreement for joint requests. -/
def accessibleServiceContributionAgreementRequired (dateKey : Nat) (historicalVersionVerified : Prop) (qualifyingJointRequest : Prop) (requestingMunicipalities : Nat) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (qualifyingJointRequest ∧ 2 ≤ requestingMunicipalities)

/-- C-60.1, s. 27.3. Models fallback after refusal. -/
def accessibleServiceAlternativeCarrierContractAvailable (dateKey : Nat) (historicalVersionVerified : Prop) (requestedUnder27point1 boardRefused compliesWithTransportAct : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (requestedUnder27point1 ∧ boardRefused ∧ compliesWithTransportAct)

/-- C-60.1, s. 27.4. Models the special-event contract gate. -/
def specialEventTemporaryTransportContractAvailable (dateKey : Nat) (historicalVersionVerified : Prop) (agreementParty authorizedByAgency conformsToTransportAct localSpecialEvent temporaryNoncompetitiveService : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (agreementParty ∧ authorizedByAgency ∧ conformsToTransportAct ∧ localSpecialEvent ∧ temporaryNoncompetitiveService)

/-- C-60.1, s. 28. Models the two document classes requiring transmission. -/
def municipalTransportCopyTransmissionRequired (dateKey : Nat) (historicalVersionVerified : Prop) (listedBylawOrResolution publicTransitContract underSection86Contract : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (listedBylawOrResolution ∨ (publicTransitContract ∧ ¬ underSection86Contract))

/-- C-60.1, s. 29. Models the January–March 1984 permit window. -/
def early1984ExistingPermitRoute (dateKey : Nat) (historicalVersionVerified : Prop) (existingPermit neitherMunicipalityNorBoardHasCarrier noPublicProvider : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (19840101 ≤ dateKey ∧ dateKey ≤ 19840331 ∧ existingPermit ∧ neitherMunicipalityNorBoardHasCarrier ∧ noPublicProvider)

/-- C-60.1, s. 30. Models the April–December 1984 service window and municipality qualifications. -/
def special1984PermitServiceWindow (dateKey : Nat) (historicalVersionVerified : Prop) (noBoardJoiningBylaw noCarrierContractBylawOrResolution noPublicProvider : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (19840401 ≤ dateKey ∧ dateKey ≤ 19841231 ∧ noBoardJoiningBylaw ∧ noCarrierContractBylawOrResolution ∧ noPublicProvider)

/-- C-60.1, s. 31. Models the cessation trigger on notice. -/
def specialPermitOperationMustCease (dateKey : Nat) (historicalVersionVerified : Prop) (specialPermitHolder commissionInformedOfMunicipalOrBoardCarrierContract : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (specialPermitHolder ∧ commissionInformedOfMunicipalOrBoardCarrierContract)

/-- C-60.1, s. 32. Models date-specific qualification for conversion. -/
def specialPermitConversionAvailable (dateKey : Nat) (historicalVersionVerified : Prop) (hasSpecialPermit municipalityNeitherBoardMemberNorCarrierContractAt1984End : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (hasSpecialPermit ∧ municipalityNeitherBoardMemberNorCarrierContractAt1984End)

/-- C-60.1, s. 33. Models ordinary permit service eligibility from 1985. -/
def publicTransportPermitServiceEligible (dateKey : Nat) (historicalVersionVerified : Prop) (municipalityNotBoardMember noCarrierContract noPublicProvider subjectTo32Satisfied : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (19850101 ≤ dateKey ∧ municipalityNotBoardMember ∧ noCarrierContract ∧ noPublicProvider ∧ subjectTo32Satisfied)

/-- C-60.1, s. 33.1. Models the jurisdictional exclusion. -/
def contractedBoardTransportOutsideCommissionJurisdiction (dateKey : Nat) (historicalVersionVerified : Prop) (transportProvidedUnderBoardCarrierContract : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (transportProvidedUnderBoardCarrierContract)

/-- C-60.1, s. 33.2. Models the 60-day silence rule for requests within scope. -/
def boardAuthorizationDeemedAfterSilence (dateKey : Nat) (historicalVersionVerified : Prop) (qualifyingAuthorizationRequest timelyRefusal : Prop) (daysElapsed : Nat) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (qualifyingAuthorizationRequest ∧ ¬ timelyRefusal ∧ 60 ≤ daysElapsed)

/-- C-60.1, s. 33.3. Models board authorization of personnel from the classified eligible groups. -/
def inspectorAuthorizationGate (dateKey : Nat) (historicalVersionVerified : Prop) (boardAuthorized qualifiedPersonnelUnderSection : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (boardAuthorized ∧ qualifiedPersonnelUnderSection)

/-- C-60.1, s. 33.4. Models authority to require production. -/
def inspectorMayRequireBoardTicket (dateKey : Nat) (historicalVersionVerified : Prop) (authorizedInspector ticketIssuedUnderBoardAuthority : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (authorizedInspector ∧ ticketIssuedUnderBoardAuthority)

/-- C-60.1, s. 33.5. Models duty to show the certificate on request. -/
def inspectorAuthorityCertificateRequired (dateKey : Nat) (historicalVersionVerified : Prop) (requestedFromInspector : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (requestedFromInspector)

/-- C-60.1, s. 33.6. Models the unanimous party approval gate. -/
def boardTicketBylawApprovalGate (dateKey : Nat) (historicalVersionVerified : Prop) (boardTicketBylaw allPartyMunicipalitiesApproved : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (boardTicketBylaw ∧ allPartyMunicipalitiesApproved)

/-- C-60.1, s. 33.7. Models extraterritorial by-law application to covered carrier vehicles. -/
def boardTicketBylawAppliesOutsideTerritory (dateKey : Nat) (historicalVersionVerified : Prop) (validTicketBylaw carrierVehicleTravelingUnderBoardContract : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (validTicketBylaw ∧ carrierVehicleTravelingUnderBoardContract)

/-- C-60.1, s. 33.8. Models the inclusive fine range. -/
def inspectorObstructionFineWithinRange (dateKey : Nat) (historicalVersionVerified : Prop) (fineDollars : Nat) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (250 ≤ fineDollars ∧ fineDollars ≤ 500)

/-- C-60.1, s. 33.9. Models prosecutorial authority for covered offences. -/
def boardMayStartPenalProceedings (dateKey : Nat) (historicalVersionVerified : Prop) (offenceUnderDivision : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (offenceUnderDivision)

/-- C-60.1, s. 33.10. Models the special venue rule outside the board territory. -/
def municipalCourtVenueForOutsideOffence (dateKey : Nat) (historicalVersionVerified : Prop) (offenceUnderDivision outsideBoardTerritory courtHasJurisdictionAtPlaceOfOffence : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (offenceUnderDivision ∧ outsideBoardTerritory ∧ courtHasJurisdictionAtPlaceOfOffence)

/-- C-60.1, s. 33.11. Models fine attribution. -/
def fineBelongsToProsecutingBoard (dateKey : Nat) (historicalVersionVerified : Prop) (fineForCoveredOffence boardInstitutedProceedings : Prop) : Prop :=
  historicallyApplicable dateKey historicalVersionVerified ∧
    (fineForCoveredOffence ∧ boardInstitutedProceedings)

end QuebecLaw.MunicipalMontrealTransit.Provisions047To092
