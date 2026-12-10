namespace QuebecLaw.MunicipalTransitAuthorities.Provisions115To149

/-- The instrument-level archive identifies repeal effective 31 December 2001. -/
def historicalScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ dateYYYYMMDD < 20011231

/-- S-30.1, s. 98. -/
def securitiesAuthorizedInvestment (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (issuedByTransitAuthority bondNoteOrOtherSecurity : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (issuedByTransitAuthority ∧ bondNoteOrOtherSecurity)

/-- S-30.1, s. 99. -/
def intermunicipalSecuritiesLiability
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (municipalityUnderJurisdiction obligationToHolder : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (municipalityUnderJurisdiction ∧ obligationToHolder)

/-- S-30.1, s. 100. -/
def securitySignerAuthorized
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (president secretary secretaryUnavailable designatedByBylaw : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (president ∨ secretary ∨ (secretaryUnavailable ∧ designatedByBylaw))

/-- S-30.1, s. 101. -/
def chequeSignatureAuthorized (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (president authorizedByResolution : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (president ∨ authorizedByResolution)

/-- S-30.1, s. 102. -/
def annualFinancialReportContents
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (financialStatements allOtherMinisterRequiredInformation : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (financialStatements ∧ allOtherMinisterRequiredInformation)

/-- S-30.1, s. 102.1. -/
def reportsFiledTogetherAtBoardMeeting
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (financialReportFiled auditorReportFiled sameBoardMeeting : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (financialReportFiled ∧ auditorReportFiled ∧ sameBoardMeeting)

/-- S-30.1, s. 102.2. -/
def ministerialReportTransmissionInTime (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (filedBeforeTransmitting : Prop) (monthDay : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (filedBeforeTransmitting ∧ monthDay ≤ 415)

/-- S-30.1, s. 102.3. -/
def priorAuditorContinues (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (priorAuditorAppointed : Prop) (appointmentMadeByApril15 : Bool) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (priorAuditorAppointed ∧ appointmentMadeByApril15 = false)

/-- S-30.1, s. 102.4. -/
def auditorVacancyFilledAtNextMeeting
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (vacancyBeforeTermEnds filledByBoardAtNextMeeting : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (vacancyBeforeTermEnds → filledByBoardAtNextMeeting)

/-- S-30.1, s. 102.5. -/
def auditRequiredDocuments (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (financialStatementsAudited prescribedDocumentsAudited : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (financialStatementsAudited ∧ prescribedDocumentsAudited)

/-- S-30.1, s. 102.6. -/
def auditReportTransmissionInTime (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (monthDay : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (monthDay ≤ 331)

/-- S-30.1, s. 102.7. -/
def boardMayRequireAdditionalAudit (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (boardConsidersAdditionalAuditNecessary : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (boardConsidersAdditionalAuditNecessary)

/-- S-30.1, s. 102.8. -/
def municipalReportTransmissionDue (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (municipalityTerritoryUnderAuthorityJurisdiction : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (municipalityTerritoryUnderAuthorityJurisdiction)

/-- S-30.1, s. 102.9. -/
def auditorDisqualified
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (boardMember officerEmployee associateOfBoardMemberOfficerOrEmployee contractConnection : Prop) (connectionFromProfessionalPractice : Bool) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (boardMember ∨ officerEmployee ∨ associateOfBoardMemberOfficerOrEmployee ∨ (contractConnection ∧
    connectionFromProfessionalPractice = false))

/-- S-30.1, s. 102.10. -/
def ministerMayOrderDifferentAuditor (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ministerConsidersNecessary : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ministerConsidersNecessary)

/-- S-30.1, s. 103. -/
def municipalTaxationTransitAuthorityDeeming (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (transitAuthorityUnderAct : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (transitAuthorityUnderAct)

/-- S-30.1, s. 104. -/
def requiredBudgetDisclosure
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (requestedByMunicipalCommission concernsPassengerTransitBudget : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (requestedByMunicipalCommission ∧ concernsPassengerTransitBudget)

/-- S-30.1, s. 105. -/
def quarterlyMunicipalActivityReportDue
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (municipalityTerritoryUnderAuthorityJurisdiction : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (municipalityTerritoryUnderAuthorityJurisdiction)

/-- S-30.1, s. 106. -/
def unauthorizedMarkUseOffence
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (usesNameCrestOrGraphicSymbol : Prop) (authorityAuthorized : Bool) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (usesNameCrestOrGraphicSymbol ∧ authorityAuthorized = false)

/-- S-30.1, s. 107. -/
def fineWithinStatutoryCeiling (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (subsequentConviction : Bool) (fineDollars : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (fineDollars ≤ (if subsequentConviction then 500 else 100))

/-- S-30.1, s. 109. -/
def municipalCourtTerritorialGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (courtHasTerritorialJurisdiction : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (courtHasTerritorialJurisdiction)

/-- S-30.1, s. 110. -/
def passengerBusPermitBar
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (operationsCommenced serviceWithinTerritory passengerBusService : Prop) (taxiTransport : Bool) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (operationsCommenced ∧ serviceWithinTerritory ∧ passengerBusService ∧ taxiTransport = false)

/-- S-30.1, s. 110.1. -/
def formerlyServedRoutePermitBar
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (formerlyServedRoute contractService activeNegotiations : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (formerlyServedRoute ∧ (contractService ∨ activeNegotiations))

/-- S-30.1, s. 111. -/
def governmentRegulationCommenced
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (gazettePublished dateAtOrAfterPublication : Prop) (laterDateSet : Bool) (dateAtOrAfterLaterDate : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (gazettePublished ∧ dateAtOrAfterPublication ∧ (laterDateSet = true → dateAtOrAfterLaterDate))

/-- S-30.1, s. 112. -/
def preDecemberStudiesMaySupportAdvice
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (sectionThreeAdvice studyUndertakenBeforeDecemberTwentyTwo1977 : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (sectionThreeAdvice ∧ studyUndertakenBeforeDecemberTwentyTwo1977)

/-- S-30.1, s. 113. -/
def governmentTimeExtensionGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (authorityRequested orderPublishedInGazette : Prop) (extensionYears : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (authorityRequested ∧ orderPublishedInGazette ∧ extensionYears ≤ 1)

/-- S-30.1, s. 114. -/
def governmentAppointmentInterventionGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (statutoryAppointmentNotMadeInTime : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (statutoryAppointmentNotMadeInTime)

/-- S-30.1, s. 115. -/
def governmentMayAdoptMissingInstrument
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (authorityMissedStatutoryBylawOrResolutionDeadline : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (authorityMissedStatutoryBylawOrResolutionDeadline)

/-- S-30.1, s. 116. -/
def authorityMayAcceptEquipmentMandate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (intendsToAcquireSameKindForItself : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (intendsToAcquireSameKindForItself)

/-- S-30.1, s. 116.1. -/
def lossOfServiceRightNotIndemnified
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (outsideTerritory formerlyServedByPermitHolder undertakingAcquiredFromHolder : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (outsideTerritory ∧ formerlyServedByPermitHolder ∧ undertakingAcquiredFromHolder)

/-- S-30.1, s. 117. -/
def languageCharterScheduleDeeming (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (municipalOrIntermunicipalTransitAuthority : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (municipalOrIntermunicipalTransitAuthority)

/-- S-30.1, s. 117.1. -/
def citiesAndTownsActDivisionApplies (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (intermunicipalTransitAuthority : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (intermunicipalTransitAuthority)

/-- S-30.1, s. 118. -/
def administrationAssignedToMinister (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ministerUnderAct : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ministerUnderAct)

end QuebecLaw.MunicipalTransitAuthorities.Provisions115To149
