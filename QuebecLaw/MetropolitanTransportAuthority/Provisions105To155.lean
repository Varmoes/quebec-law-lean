namespace QuebecLaw.MetropolitanTransportAuthority.Provisions105To155

/-- A-33.3 s. 97.5. Ministerial approval for amendment or repeal of covered dues by-law.. -/
def remDuesBylawAmendmentAuthorized (bylawUnder972And973ForREM ministerApproved : Prop) : Prop :=
  bylawUnder972And973ForREM → ministerApproved

/-- A-33.3 s. 97.6. Payment prerequisite, local collection and distinct cancelled-permit reimbursement. -/
def transportDuesPermitConditionComplies
    (planningPermitForDuesSubjectWork estimatedDuesPaid : Prop) : Prop :=
  planningPermitForDuesSubjectWork → estimatedDuesPaid

/-- A-33.3 s. 97.7. Authority permit by-law trigger, with municipality as issuer. -/
def authorityMustRequireTransportDuesPermit
    (workSubjectToDues currentlyPossibleWithoutPermit : Prop) : Prop :=
  workSubjectToDues ∧ currentlyPossibleWithoutPermit

/-- A-33.3 s. 97.8. Tariff power irrespective of permit by-law source. -/
def municipalityMaySetDuesPermitTariff
    (collectsDuesUnder976 permitRelatesToWorkSubjectToThoseDues : Prop) : Prop :=
  collectsDuesUnder976 ∧ permitRelatesToWorkSubjectToThoseDues

/-- A-33.3 s. 97.9. Deemed trust and separate patrimony until remittance.. -/
def collectedDuesHeldInTrust (localMunicipalityCollectedDues notYetRemitted : Prop) : Prop :=
  localMunicipalityCollectedDues ∧ notYetRemitted

/-- A-33.3 s. 97.10. Remittance and reporting date with a calendar lookup modeled separately. -/
def duesRemittanceAndReportComply (givenOnStatutoryDate duesRemitted reportSent : Prop) : Prop :=
  givenOnStatutoryDate ∧ duesRemitted ∧ reportSent

/-- A-33.3 s. 97.11. Separate accounts.. -/
def transportDuesAccountingComplies (keepsSeparateAccountsForEachDuesSet : Prop) : Prop :=
  keepsSeparateAccountsForEachDuesSet

/-- A-33.3 s. 97.12. Selects qualifying exemption categories. -/
def transportDuesExemptionApplies
    (qualifyingPublicBody childcareCentre qualifyingHousingBody qualifyingStateMandatary
      qualifyingCommunityActionBody otherStatutoryExemption : Prop) : Prop :=
  qualifyingPublicBody ∨ childcareCentre ∨ qualifyingHousingBody ∨ qualifyingStateMandatary ∨
    qualifyingCommunityActionBody ∨ otherStatutoryExemption

/-- A-33.3 s. 98. Preparation and certification. -/
def authorityFinancialReportComplies
    (preparedByTreasurer atFiscalYearEnd treasurerCertified includesStatementsAndRequiredMaterials :
      Prop) : Prop :=
  preparedByTreasurer ∧ atFiscalYearEnd ∧ treasurerCertified ∧ includesStatementsAndRequiredMaterials

/-- A-33.3 s. 99. Annual audit, report and additional government-ordered audit. -/
def authorityAnnualAuditComplies
    (annualAuditByDesignatedAuditor reportSentToTreasurer governmentOrdersAuditorGeneralAudit
      auditorGeneralAudited : Prop) : Prop :=
  annualAuditByDesignatedAuditor ∧ reportSentToTreasurer ∧ (governmentOrdersAuditorGeneralAudit →
    auditorGeneralAudited)

/-- A-33.3 s. 100. Board tabling by treasurer.. -/
def authorityFinancialDocumentsTabled
    (treasurerTabledAtBoardMeeting financialReport auditorReport otherPrescribedDocuments : Prop) :
      Prop :=
  treasurerTabledAtBoardMeeting ∧ financialReport ∧ auditorReport ∧ otherPrescribedDocuments

/-- A-33.3 s. 100.1. Distribution by April 15. -/
def authorityFinancialReportsDeliveryComplies
    (afterTabling byApril15 toTransportMinister toMunicipalAffairsMinister toMetropolitanCommunity :
      Prop) : Prop :=
  afterTabling ∧ byApril15 ∧ toTransportMinister ∧ toMunicipalAffairsMinister ∧ toMetropolitanCommunity

/-- A-33.3 s. 100.2. Mandatory correction on ministerial requirement. -/
def authorityReportCorrectionRequired
    (sentUnder1001 errorFound municipalAffairsMinisterRequiresCorrection : Prop) : Prop :=
  sentUnder1001 ∧ errorFound ∧ municipalAffairsMinisterRequiresCorrection

/-- A-33.3 s. 101. Annual date and recipients. -/
def authorityActivityReportDeliveryComplies
    (byApril30 coversPreviousFiscalYear transmittedToAllThreeRecipients : Prop) : Prop :=
  byApril30 ∧ coversPreviousFiscalYear ∧ transmittedToAllThreeRecipients

/-- A-33.3 s. 102. Information duty to metropolitan community or named ministers.. -/
def authorityAdditionalInformationRequired (qualifyingRecipientRequested : Prop) : Prop :=
  qualifyingRecipientRequested

/-- A-33.3 s. 103. Inspector designation and eligible employment.. -/
def authorityInspectorDesignationAuthorized
    (employeeOfAuthorityTransitAuthorityOrContractedCarrier authorizedGenerallyOrSpecially : Prop) :
      Prop :=
  employeeOfAuthorityTransitAuthorityOrContractedCarrier ∧ authorizedGenerallyOrSpecially

/-- A-33.3 s. 104. Ticket production power.. -/
def inspectorMayRequireTicketProduction
    (authorityIssuedTicket inspectorRequestsForInspection : Prop) : Prop :=
  authorityIssuedTicket ∧ inspectorRequestsForInspection

/-- A-33.3 s. 105. Authority certificate on request.. -/
def inspectorMustProduceCertificate (certificateRequested : Prop) : Prop :=
  certificateRequested

/-- A-33.3 s. 106. Enumerated by-law subjects. -/
def authorityTransitBylawSubjectAuthorized
    (ticketConditions metropolitanFacilityConduct sharedTransitSafetyOrConduct
      authoritySiteParkingOrTraffic lawfulTowingOrImpoundment : Prop) : Prop :=
  ticketConditions ∨ metropolitanFacilityConduct ∨ sharedTransitSafetyOrConduct ∨
    authoritySiteParkingOrTraffic ∨ lawfulTowingOrImpoundment

/-- A-33.3 s. 107. Extraterritorial operation of section 106 by-law and inspector jurisdiction.. -/
def authorityTransitBylawAppliesToVehicleOutsideArea (coveredVehicle travelsOutsideArea : Prop) : Prop :=
  coveredVehicle ∧ travelsOutsideArea

/-- A-33.3 s. 108. Offence branches and separate fine range. -/
def authorityProtectedNameOrInspectorOffence
    (unauthorizedProtectedIdentityUse inspectorObstructionOrAttempt misleadingInspector
      withheldRequiredInformation concealedOrDestroyedRequiredDocument : Prop) : Prop :=
  unauthorizedProtectedIdentityUse ∨ inspectorObstructionOrAttempt ∨ misleadingInspector ∨
    withheldRequiredInformation ∨ concealedOrDestroyedRequiredDocument

/-- A-33.3 s. 108.1. Offence gate. -/
def transportDuesNonpaymentOffence (duesPayable refusedOrFailedToPay : Prop) : Prop :=
  duesPayable ∧ refusedOrFailedToPay

/-- A-33.3 s. 108.2. Additional amount bounds and separate total calculation. -/
def duesFineAdditionalAmountWithinBounds
    (additional : Nat) (naturalPerson subsequentOffence : Bool) : Prop :=
  250 ≤ additional ∧ additional ≤ (if naturalPerson then 5000 else 10000) * (if subsequentOffence
    then 2 else 1)

/-- A-33.3 s. 109. Authority may prosecute offences under chapter.. -/
def authorityCanProsecuteTransportOffence (offenceUnderChapter : Prop) : Prop :=
  offenceUnderChapter

/-- A-33.3 s. 110. Within- and outside-area forum allocation.. -/
def municipalCourtHasTransportOffenceJurisdiction
    (outsideAuthorityArea : Bool) (courtHasJurisdictionInAuthorityArea
      courtHasJurisdictionAtOffenceLocation : Prop) : Prop :=
  if outsideAuthorityArea then courtHasJurisdictionAtOffenceLocation else
    courtHasJurisdictionInAuthorityArea

/-- A-33.3 s. 111. Fine receipt. -/
def transportFineBelongsToAuthority (authorityInstitutedProceedings : Prop) : Prop :=
  authorityInstitutedProceedings

/-- A-33.3 s. 112. Agency functions and rights and obligations transfer. -/
def agencyFunctionalSuccessionApplies (functionConferredByAct : Prop) : Prop :=
  functionConferredByAct

/-- A-33.3 s. 113. Named predecessor and function gates, subject to O-7.3 exception.. -/
def otherTransitBodySuccessionApplies
    (namedPredecessor functionConferredByAct section41Para2Exception : Prop) : Prop :=
  namedPredecessor ∧ functionConferredByAct ∧ ¬ section41Para2Exception

/-- A-33.3 s. 114. Party substitution without continuance.. -/
def authoritySucceedsAsParty
    (agencyOrCoveredTransitAuthorityWasParty relatesToTransferredFunctions : Prop) : Prop :=
  agencyOrCoveredTransitAuthorityWasParty ∧ relatesToTransferredFunctions

/-- A-33.3 s. 115. Continues pending expropriation for Authority. -/
def ministerContinuesExpropriationForAuthority
    (pending begunByAgencyOrMinisterOnItsBehalf relatesToTransferredFunction : Prop) : Prop :=
  pending ∧ begunByAgencyOrMinisterOnItsBehalf ∧ relatesToTransferredFunction

/-- A-33.3 s. 116. Publication exemption. -/
def publicationOfTransferredImmovableRightNotRequired (rightAcquiredByAuthorityUnderAct : Prop) : Prop :=
  rightAcquiredByAuthorityUnderAct

/-- A-33.3 s. 117. Bus and paratransit offer to qualifying local municipalities. -/
def authorityMustOfferServicesToExternalMunicipality
    (territoryOutsideAuthority qualifyingAgreementAsOfMay31_2017
      municipalityDecidedToOrganizeOwnService : Prop) : Prop :=
  territoryOutsideAuthority ∧ qualifyingAgreementAsOfMay31_2017 ∧ ¬ municipalityDecidedToOrganizeOwnService

/-- A-33.3 s. 118. Historical end of board terms.. -/
def agencyDirectorsTermEnd : Nat := 20170531

/-- A-33.3 s. 119. Compensation limited to stated allowance on May 31, 2017 term end.. -/
def agencyChairDirectorGeneralCompensationPermitted (allowanceInInstrumentOfAppointment : Prop) : Prop :=
  allowanceInInstrumentOfAppointment

/-- A-33.3 s. 120. Automatic transfer of identified personnel.. -/
def transferredPersonnelBecomeAuthorityEmployees
    (employeeOfNamedPredecessor assignedToTransferredFunction identifiedByTransitionChair : Prop) :
      Prop :=
  employeeOfNamedPredecessor ∧ assignedToTransferredFunction ∧ identifiedByTransitionChair

/-- A-33.3 s. 121. Partial operation transfer under Labour Code. -/
def labourRelationsTransferClassificationApplies
    (transferUnderThisAct forLabourRelations : Prop) : Prop :=
  transferUnderThisAct ∧ forLabourRelations

/-- A-33.3 s. 122. Referral of agreed and outstanding matters. -/
def employerLabourTribunalReferralRequired (section121NegotiationPeriodExpired : Prop) : Prop :=
  section121NegotiationPeriodExpired

/-- A-33.3 s. 123. Earliest negotiation notice gate. -/
def labourNoticeOfNegotiationEligible (tribunalDecisionUnder122Rendered : Prop) : Prop :=
  tribunalDecisionUnder122Rendered

/-- A-33.3 s. 124. Selected interim continuation conditions. -/
def transitionChairActsAsDirectorGeneral
    (qualifyingTransitionChair appointedSuccessorAfterMay2019 ministerDecidedOtherwise : Prop) :
      Prop :=
  qualifyingTransitionChair ∧ ¬ appointedSuccessorAfterMay2019 ∧ ¬ ministerDecidedOtherwise

/-- A-33.3 s. 125. Deemed system identification. -/
def legacyMetropolitanSystemDeemedIdentified
    (previouslyIdentifiedArterialSystem previouslyEstablishedMetropolitanBusSystem : Prop) : Prop :=
  previouslyIdentifiedArterialSystem ∨ previouslyEstablishedMetropolitanBusSystem

/-- A-33.3 s. 126. Deemed metropolitan designation and management mandate.. -/
def legacyEquipmentDeemedDesignatedAndEntrusted
    (governmentPreviouslyDesignated governmentDecidedOtherwise : Prop) : Prop :=
  governmentPreviouslyDesignated ∧ ¬ governmentDecidedOtherwise

/-- A-33.3 s. 127. Adapted statutory adoption under section 106.. -/
def suburbanTrainConductBylawDeemedAdopted (legacyBylawA702R1 : Prop) : Prop :=
  legacyBylawA702R1

/-- A-33.3 s. 128. Historical ethics code deadline and coverage.. -/
def initialAuthorityEthicsCodeTimely (byDec1_2017 coversBoardAndEmployees : Prop) : Prop :=
  byDec1_2017 ∧ coversBoardAndEmployees

/-- A-33.3 s. 129. Continuation until new rate schedule.. -/
def preAuthorityTicketsAndFaresContinue
    (establishedByNamedPublicTransitOperators section25RateScheduleInForce : Prop) : Prop :=
  establishedByNamedPublicTransitOperators ∧ ¬ section25RateScheduleInForce

/-- A-33.3 s. 130. Continues under named directive and amendments.. -/
def pieIXProjectContinuesUnderInfrastructureDirective
    (specifiedPieIXProjectTransferredToAuthority : Prop) : Prop :=
  specifiedPieIXProjectTransferredToAuthority

/-- A-33.3 s. 130.1. Historical prohibition and REM exception.. -/
def pre2021TransportDuesExtensionProhibited
    (beforeJan1_2021 duesSpecificallyFundListedREMAgreements : Prop) : Prop :=
  beforeJan1_2021 ∧ ¬ duesSpecificallyFundListedREMAgreements

/-- A-33.3 s. 131. Municipal-body status for A-2.1.. -/
def authorityDeemedMunicipalBody (forAccessAndPrivacyAct : Prop) : Prop :=
  forAccessAndPrivacyAct

/-- A-33.3 s. 132. All assets devolve on dissolution.. -/
def authorityAssetsDevolveToMetropolitanCommunity (authorityDissolved : Prop) : Prop :=
  authorityDissolved

/-- A-33.3 s. 134. Main administration and specified municipal affairs sections. -/
def authorityActResponsibleMinister
    (sectionNumber : Nat) (transportMinister municipalAffairsMinister : Prop) : Prop :=
  if 85 ≤ sectionNumber ∧ sectionNumber ≤ 90 then municipalAffairsMinister else transportMinister

/-- A-33.3 s. 97.6. Collected dues are reimbursed if the related permit is cancelled. -/
def cancelledDuesPermitReimbursementRequired (duesCollected relatedPermitCancelled : Prop) :
    Prop :=
  duesCollected ∧ relatedPermitCancelled

/-- A-33.3 s. 97.7. A conflicting local permit by-law prevails in its territory. -/
def authorityPermitProvisionIneffectiveInMunicipality
    (municipalBylawInForce samePermitSubject provisionsConflict : Prop) : Prop :=
  municipalBylawInForce ∧ samePermitSubject ∧ provisionsConflict

/-- A-33.3 s. 97.10. Collection month maps to the remittance and reporting date. -/
def duesRemittanceDate (collectionYear collectionMonth : Nat) : Option (Nat × Nat × Nat) :=
  if collectionMonth = 0 then none
  else if collectionMonth ≤ 4 then some (collectionYear, 6, 1)
  else if collectionMonth ≤ 9 then some (collectionYear, 11, 1)
  else if collectionMonth ≤ 12 then some (collectionYear + 1, 2, 1)
  else none

/-- A-33.3 s. 108. The general offence fine range. -/
def authorityGeneralOffenceFineWithinBounds (dollars : Nat) : Prop :=
  250 ≤ dollars ∧ dollars ≤ 500

/-- A-33.3 s. 108.2. The fine includes dues and the applicable additional amount. -/
def duesOffenceTotalFine (dues additional : Nat) : Nat :=
  dues + additional

end QuebecLaw.MetropolitanTransportAuthority.Provisions105To155
