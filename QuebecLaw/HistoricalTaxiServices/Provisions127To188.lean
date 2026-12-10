namespace QuebecLaw.HistoricalTaxiServices.Provisions127To188

/-- Archived base fines for the covered offence labels. Other labels have no entry. -/
def historicalTaxiFineRange (sectionLabel : String) (naturalPerson : Bool) :
    Option (Nat × Nat) :=
  match sectionLabel with
  | "96" => some (300, 900)
  | "97" => some (350, 1050)
  | "98" => some (350, 1050)
  | "99" => some (600, 1800)
  | "100" => some (150, 450)
  | "101" => some (175, 525)
  | "102" => some (350, 1050)
  | "103" => some (700, 2100)
  | "104" => some (75, 215)
  | "105" => some (90, 270)
  | "106" => some (125, 375)
  | "107" => some (150, 350)
  | "108" => some (175, 525)
  | "109" => some (250, 750)
  | "110" => some (300, 900)
  | "111" => some (350, 1050)
  | "112" => some (150, 450)
  | "112.1" => some (500, 1500)
  | "113" => some (500, 1500)
  | "114" => some (500, 1500)
  | "115" => some (125, 375)
  | "116" => some (250, 700)
  | "117" => if naturalPerson then some (2500, 25000) else some (5000, 50000)
  | "118" => if naturalPerson then some (5000, 50000) else some (10000, 100000)
  | _ => none

/-- Apply a base range only to a verified historical proceeding. -/
def historicalTaxiFineWithinBounds
    (historicalApplicability : Prop) (sectionLabel : String) (naturalPerson : Bool)
    (dollars : Nat) : Prop :=
  historicalApplicability ∧
    match historicalTaxiFineRange sectionLabel naturalPerson with
    | some (minimum, maximum) => minimum ≤ dollars ∧ dollars ≤ maximum
    | none => False

/-- S-6.01 s. 96. Territorial offence and exception, plus fine range in table.. -/
def historicalTaxiPermitTerritoryOffence
    (historicalApplicability driverPermitHolder operatesOrHasCustodyOfTaxi
      noProperTerritorialDriverPermit pickupOrDestinationInAuthorizedTerritory : Prop) : Prop :=
  historicalApplicability ∧ driverPermitHolder ∧ operatesOrHasCustodyOfTaxi ∧
    noProperTerritorialDriverPermit ∧ ¬ pickupOrDestinationInAuthorizedTerritory

/-- S-6.01 s. 97. Proper licence class offence and fine range.. -/
def historicalTaxiDriverClassOffence
    (historicalApplicability driverPermitHolder operatesOrHasCustodyOfTaxi holdsProperLicenceClass :
      Prop) : Prop :=
  historicalApplicability ∧ driverPermitHolder ∧ operatesOrHasCustodyOfTaxi ∧ ¬ holdsProperLicenceClass

/-- S-6.01 s. 98. Ownership or qualifying relationship and fine range. -/
def historicalTaxiOwnershipOrContractRequirement
    (historicalApplicability coveredDriverAndAutomobile ownerOrBoundByLeaseOrEmployment : Prop) :
      Prop :=
  historicalApplicability ∧ coveredDriverAndAutomobile → ownerOrBoundByLeaseOrEmployment

/-- S-6.01 s. 99. Regulatory or special-condition offence and fine range.. -/
def historicalTaxiIntermediaryConditionOffence
    (historicalApplicability licensedIntermediary offersOrProvidesCoveredServices
      violatesRegulationOrSpecialConditions : Prop) : Prop :=
  historicalApplicability ∧ licensedIntermediary ∧ offersOrProvidesCoveredServices ∧
    violatesRegulationOrSpecialConditions

/-- S-6.01 s. 101. Minor defect deadline and fine range.. -/
def historicalMinorTaxiDefectRepairOffence
    (historicalApplicability taxiOwnerPermitHolder receivedMinorDefectReport
      repairedOrCausedRepairWithin48Hours : Prop) : Prop :=
  historicalApplicability ∧ taxiOwnerPermitHolder ∧ receivedMinorDefectReport ∧ ¬
    repairedOrCausedRepairWithin48Hours

/-- S-6.01 s. 106. Unauthorized trip location and fine range.. -/
def historicalTaxiOutOfAreaOffence
    (historicalApplicability driverPermitHolder tripOutsideServicingAreaAndOtherAuthorizedPlaces :
      Prop) : Prop :=
  historicalApplicability ∧ driverPermitHolder ∧ tripOutsideServicingAreaAndOtherAuthorizedPlaces

/-- S-6.01 s. 108. Driver reporting obligation and fine range.. -/
def historicalTaxiDefectReportingOffence
    (historicalApplicability coveredDriver discoveredDefect
      reportedPromptlyInPrescribedFormAndManner : Prop) : Prop :=
  historicalApplicability ∧ coveredDriver ∧ discoveredDefect ∧ ¬ reportedPromptlyInPrescribedFormAndManner

/-- S-6.01 s. 109. Specialization breach and fine range.. -/
def historicalTaxiSpecializationOffence
    (historicalApplicability driverPermitHolder usingAutomobileWithSpecializedOwnersPermit
      failsToLimitServicesOrMeetSpecializationRequirements : Prop) : Prop :=
  historicalApplicability ∧ driverPermitHolder ∧ usingAutomobileWithSpecializedOwnersPermit ∧
    failsToLimitServicesOrMeetSpecializationRequirements

/-- S-6.01 s. 113. Unauthorized service recipient and fine range.. -/
def historicalTaxiIntermediaryUnauthorizedRecipientOffence
    (historicalApplicability licensedIntermediary suppliedCoveredServices
      recipientLacksRequiredOwnersOrDriversPermit : Prop) : Prop :=
  historicalApplicability ∧ licensedIntermediary ∧ suppliedCoveredServices ∧
    recipientLacksRequiredOwnersOrDriversPermit

/-- S-6.01 s. 114. Obstruction branches and fine range.. -/
def historicalTaxiInspectionObstructionOffence
    (historicalApplicability hindersOfficerOrInspector misleadsByConcealmentOrFalseDeclaration
      refusesInformationOrDocument : Prop) : Prop :=
  historicalApplicability ∧ (hindersOfficerOrInspector ∨ misleadsByConcealmentOrFalseDeclaration ∨
    refusesInformationOrDocument)

/-- S-6.01 s. 115. Default offence and fine range.. -/
def historicalDefaultTaxiRegulatoryOffence
    (historicalApplicability breachDesignatedAsOffence anotherPenaltyPrescribed : Prop) : Prop :=
  historicalApplicability ∧ breachDesignatedAsOffence ∧ ¬ anotherPenaltyPrescribed

/-- S-6.01 s. 116. Two sequential refusals and fine range.. -/
def historicalTaxiFareIdentificationOffence
    (historicalApplicability refusedFarePayment refusedIdentificationToPeaceOfficer : Prop) : Prop
      :=
  historicalApplicability ∧ refusedFarePayment ∧ refusedIdentificationToPeaceOfficer

/-- S-6.01 s. 118. Unlicensed intermediary offence and differentiated fine ranges.. -/
def historicalUnlicensedTaxiIntermediaryOffence
    (historicalApplicability noIntermediaryPermit providesCoveredServices
      servicingAreaUnderSection32Order : Prop) : Prop :=
  historicalApplicability ∧ noIntermediaryPermit ∧ providesCoveredServices ∧
    servicingAreaUnderSection32Order

/-- S-6.01 s. 118.1. Selected judicial factors. -/
def historicalTaxiFineFactorsConsidered
    (historicalApplicability offenceUnder117Or118 safetyHarmOrRisk duration repetitiveNature : Prop)
      : Prop :=
  historicalApplicability ∧ offenceUnder117Or118 → safetyHarmOrRisk ∧ duration ∧ repetitiveNature

/-- S-6.01 s. 118.2. Adapted C-25.1 recovery provisions.. -/
def historicalTaxiFineRecoveryProcedureApplies
    (historicalApplicability foundGuiltyOf117Or118 amountPayable : Prop) : Prop :=
  historicalApplicability ∧ foundGuiltyOf117Or118 ∧ amountPayable

/-- S-6.01 s. 119. Participation and same penalty. -/
def historicalTaxiOrganizationalOffencePartyGround
    (historicalApplicability principalGuilty coveredDirectorAgentMandataryOrEmployee
      orderedAuthorizedRecommendedOrConsented : Prop) : Prop :=
  historicalApplicability ∧ principalGuilty ∧ coveredDirectorAgentMandataryOrEmployee ∧
    orderedAuthorizedRecommendedOrConsented

/-- S-6.01 s. 120. Assistance and encouragement branches.. -/
def historicalTaxiAssistanceAsPartyGround
    (historicalApplicability aidedPurposely advisedEncouragedOrIncited : Prop) : Prop :=
  historicalApplicability ∧ (aidedPurposely ∨ advisedEncouragedOrIncited)

/-- S-6.01 s. 120.1. Multiplier for minimum and maximum fines by offence count. -/
def historicalTaxiRepeatFineMultiplier
    (priorOffences : Nat) : Nat := if priorOffences = 0 then 1 else if priorOffences = 1 then 2 else
      3

/-- S-6.01 s. 121. Rebuttable presumption.. -/
def historicalPassengerTransportDeemedRemunerated
    (historicalApplicability automobilePassengerTransport proofToContrary : Prop) : Prop :=
  historicalApplicability ∧ automobilePassengerTransport ∧ ¬ proofToContrary

/-- S-6.01 s. 122. Timely remedy renders statement ineffective. -/
def historicalCorrectedTaxiOffenceStatementWithoutEffect
    (historicalApplicability coveredStatementAndRemedyNotice proofFurnishedWithin48Hours
      toAuthorizedRecipient : Prop) : Prop :=
  historicalApplicability ∧ coveredStatementAndRemedyNotice ∧ proofFurnishedWithin48Hours ∧
    toAuthorizedRecipient

/-- S-6.01 s. 123. Payment completion. -/
def historicalTaxiProceedingPaymentMade
    (historicalApplicability properSumPaid toProsecutorOrDesignee : Prop) : Prop :=
  historicalApplicability ∧ properSumPaid ∧ toProsecutorOrDesignee

/-- S-6.01 s. 124. Municipal or supramunicipal territorial authority and exception.. -/
def historicalTaxiMunicipalProsecutionAuthorized
    (historicalApplicability offenceWithinTerritory otherwiseQualifiedAuthority
      municipalityInsideSupraAuthorityExercisingPower : Prop) : Prop :=
  historicalApplicability ∧ offenceWithinTerritory ∧ otherwiseQualifiedAuthority ∧ ¬
    municipalityInsideSupraAuthorityExercisingPower

/-- S-6.01 s. 125. Fine allocation and annual convictions report.. -/
def historicalTaxiFineBelongsToLocalProsecutor
    (historicalApplicability municipalOrSupramunicipalAuthorityInstitutedProceedings : Prop) : Prop
      :=
  historicalApplicability ∧ municipalOrSupramunicipalAuthorityInstitutedProceedings

/-- S-6.01 s. 126. Municipal court availability.. -/
def historicalTaxiMunicipalCourtForumAvailable
    (historicalApplicability municipalCourtJurisdictionOverWholeOrPartOfAuthorityTerritory : Prop) :
      Prop :=
  historicalApplicability ∧ municipalCourtJurisdictionOverWholeOrPartOfAuthorityTerritory

/-- S-6.01 s. 127. Standing after more than two qualifying convictions. -/
def historicalTaxiInjunctionStanding
    (historicalApplicability : Prop) (qualifyingConvictionsWithin24Months : Nat) (authorityUnder13 :
      Prop) : Prop :=
  historicalApplicability ∧ 2 < qualifyingConvictionsWithin24Months ∧ authorityUnder13

/-- S-6.01 s. 127.1. Duties paid to Land Transportation Network Fund.. -/
def historicalTaxiAdditionalDutiesFundAllocation
    (historicalApplicability additionalAnnualDutiesUnder88Para22 : Prop) : Prop :=
  historicalApplicability ∧ additionalAnnualDutiesUnder88Para22

/-- S-6.01 s. 137. Dissolution and limited survival for liquidation. -/
def historicalTaxiLeagueDissolvedForLiquidation
    (historicalApplicability recognizedTaxiLeague listedInSchedule : Prop) : Prop :=
  historicalApplicability ∧ recognizedTaxiLeague ∧ listedInSchedule

/-- S-6.01 s. 138. Minister appoints liquidator. -/
def historicalTaxiLiquidatorDesignationRequired
    (historicalApplicability dissolvedLegalPersonUnder137 : Prop) : Prop :=
  historicalApplicability ∧ dissolvedLegalPersonUnder137

/-- S-6.01 s. 139. Continuation until replacement or repeal. -/
def historicalTaxiPredecessorRegulationContinues
    (historicalApplicability regulationUnderT111 replacedOrRepealedUnderAct : Prop) : Prop :=
  historicalApplicability ∧ regulationUnderT111 ∧ ¬ replacedOrRepealedUnderAct

/-- S-6.01 s. 140. Pending matters decided under this Act.. -/
def historicalTaxiPendingMatterContinues
    (historicalApplicability taxiMatterPendingBeforeCommissionOnJune30_2002 underT111 : Prop) : Prop
      :=
  historicalApplicability ∧ taxiMatterPendingBeforeCommissionOnJune30_2002 ∧ underT111

/-- S-6.01 s. 141. Disapplies R-18.1 section 8.. -/
def historicalTaxiFirstRegulationPublicationExempt
    (historicalApplicability firstRegulationUnderAct : Prop) : Prop :=
  historicalApplicability ∧ firstRegulationUnderAct

/-- S-6.01 s. 142. Continuation with annual duties and non-transferability. -/
def historicalLuxuryLimousinePrivilegeCore
    (historicalApplicability qualifyingPermitHeldJune30_2002 continuedPrivilegeRequirementsMet :
      Prop) : Prop :=
  historicalApplicability ∧ qualifyingPermitHeldJune30_2002 ∧ continuedPrivilegeRequirementsMet

/-- S-6.01 s. 143. $50,000 total duty threshold, including qualifying top-up. -/
def historicalLuxuryLimousineOwnerPermitPaymentThreshold
    (historicalApplicability : Prop) (totalPaid qualifyingSupplement : Nat) : Prop :=
  historicalApplicability ∧ 50000 ≤ totalPaid + qualifyingSupplement

/-- S-6.01 s. 144. Provincewide specialization and prohibition on abandonment. -/
def historicalLuxuryLimousineSpecializationLocked
    (historicalApplicability permitIssuedUnder143 : Prop) : Prop :=
  historicalApplicability ∧ permitIssuedUnder143

/-- S-6.01 s. 146. Cancellation of specified permits. -/
def historicalSuccessorLimousinePermitCancelled
    (historicalApplicability permitReplacedFormerPermitOrRightUnderT111Section86Or901 : Prop) : Prop
      :=
  historicalApplicability ∧ permitReplacedFormerPermitOrRightUnderT111Section86Or901

/-- S-6.01 s. 147. Temporary limit and all-permits exception.. -/
def historicalReplacementTaxiPermitTransferRestricted
    (historicalApplicability beforeJune20_2005 coveredReplacementPermit transfersAllSuchPermits :
      Prop) : Prop :=
  historicalApplicability ∧ beforeJune20_2005 ∧ coveredReplacementPermit ∧ ¬ transfersAllSuchPermits

/-- S-6.01 s. 148. Contracting protection. -/
def historicalCollectiveAgreementCannotRestrictTaxiContracting
    (historicalApplicability publicTransportBody qualifyingAdaptedOrSharedTaxiService : Prop) : Prop
      :=
  historicalApplicability ∧ publicTransportBody ∧ qualifyingAdaptedOrSharedTaxiService

/-- S-6.01 s. 149. Historical report deadline and Assembly tabling.. -/
def historicalTaxiImplementationReportTimely
    (historicalApplicability reportToGovernmentByJune20_2005 : Prop)
      (daysSinceApplicableTablingTrigger : Nat) : Prop :=
  historicalApplicability ∧ reportToGovernmentByJune20_2005 ∧ daysSinceApplicableTablingTrigger ≤ 15

/-- S-6.01 s. 151. Responsible minister during historical operation.. -/
def historicalTaxiActAdministrationAssigned
    (historicalApplicability ministerOfTransport : Prop) : Prop :=
  historicalApplicability ∧ ministerOfTransport

/-- S-6.01 s. 100. Archived fine range for owner information and documentation offences. -/
def historicalTaxiSection100FineWithinBounds
    (historicalApplicability : Prop) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  historicalTaxiFineWithinBounds historicalApplicability "100" naturalPerson dollars

/-- S-6.01 s. 102. Archived fine range for owner vehicle condition and related requirements. -/
def historicalTaxiSection102FineWithinBounds
    (historicalApplicability : Prop) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  historicalTaxiFineWithinBounds historicalApplicability "102" naturalPerson dollars

/-- S-6.01 s. 103. Archived fine range for owner operation and entrustment offences. -/
def historicalTaxiSection103FineWithinBounds
    (historicalApplicability : Prop) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  historicalTaxiFineWithinBounds historicalApplicability "103" naturalPerson dollars

/-- S-6.01 s. 104. Archived fine range for driver vehicle documentation offences. -/
def historicalTaxiSection104FineWithinBounds
    (historicalApplicability : Prop) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  historicalTaxiFineWithinBounds historicalApplicability "104" naturalPerson dollars

/-- S-6.01 s. 105. Archived fine range for driver records and documentation offences. -/
def historicalTaxiSection105FineWithinBounds
    (historicalApplicability : Prop) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  historicalTaxiFineWithinBounds historicalApplicability "105" naturalPerson dollars

/-- S-6.01 s. 107. Archived fine range for shared service and related driver offences. -/
def historicalTaxiSection107FineWithinBounds
    (historicalApplicability : Prop) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  historicalTaxiFineWithinBounds historicalApplicability "107" naturalPerson dollars

/-- S-6.01 s. 110. Archived fine range for private transportation obligations and other driver offences. -/
def historicalTaxiSection110FineWithinBounds
    (historicalApplicability : Prop) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  historicalTaxiFineWithinBounds historicalApplicability "110" naturalPerson dollars

/-- S-6.01 s. 111. Archived fine range for serious driver offences. -/
def historicalTaxiSection111FineWithinBounds
    (historicalApplicability : Prop) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  historicalTaxiFineWithinBounds historicalApplicability "111" naturalPerson dollars

/-- S-6.01 s. 112. Archived fine range for intermediary notice and duty offences. -/
def historicalTaxiSection112FineWithinBounds
    (historicalApplicability : Prop) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  historicalTaxiFineWithinBounds historicalApplicability "112" naturalPerson dollars

/-- S-6.01 s. 112.1. Archived fine range for intermediary availability and duty offences. -/
def historicalTaxiSection112_1FineWithinBounds
    (historicalApplicability : Prop) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  historicalTaxiFineWithinBounds historicalApplicability "112.1" naturalPerson dollars

/-- S-6.01 s. 117. Archived fine range for unlicensed operation and related offences. -/
def historicalTaxiSection117FineWithinBounds
    (historicalApplicability : Prop) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  historicalTaxiFineWithinBounds historicalApplicability "117" naturalPerson dollars

end QuebecLaw.HistoricalTaxiServices.Provisions127To188
