namespace QuebecLaw.MunicipalMontrealTransit.Provisions093To137

/-- C-60.1 s. 86. Historical contract gate, terms and December 31, 1984 end limit. -/
def historicalMunicipalCarrierContractAuthorized
    (applicableHistoricalVersion municipalResolution carrierContract forLocalServiceAndExternalLinks
      providesMunicipalFinancialContribution endsByDec31_1984 : Prop) : Prop :=
  applicableHistoricalVersion ∧ municipalResolution ∧ carrierContract ∧
    forLocalServiceAndExternalLinks ∧ providesMunicipalFinancialContribution ∧ endsByDec31_1984

/-- C-60.1 s. 87. Prohibition for similar existing permitted service.. -/
def historicalSimilarPermittedServiceContractBarred
    (applicableHistoricalVersion similarToExistingService operatedByPermitHolderUnderPermit : Prop)
      : Prop :=
  applicableHistoricalVersion ∧ similarToExistingService ∧ operatedByPermitHolderUnderPermit

/-- C-60.1 s. 88. Covered carriers may serve only by school bus or school minibus.. -/
def historicalSchoolCarrierEquipmentRuleComplies
    (applicableHistoricalVersion schoolBusCarrier usesSchoolBusOrSchoolMinibusOnly : Prop) : Prop :=
  (applicableHistoricalVersion ∧ schoolBusCarrier) → usesSchoolBusOrSchoolMinibusOnly

/-- C-60.1 s. 89. Transit commission or corporation contract authority without formality.. -/
def historicalTransitBodyContractAuthorized
    (applicableHistoricalVersion transitCommissionOrCorporation contractDescribedIn86 : Prop) : Prop
      :=
  applicableHistoricalVersion ∧ transitCommissionOrCorporation ∧ contractDescribedIn86

/-- C-60.1 s. 90. Resolution and fare classes.. -/
def historicalMunicipalFareSettingComplies
    (applicableHistoricalVersion fixedByMunicipalResolution differentiatedByDeterminedUserClasses :
      Prop) : Prop :=
  applicableHistoricalVersion → fixedByMunicipalResolution ∧ differentiatedByDeterminedUserClasses

/-- C-60.1 s. 91. Delegation, acceptance and ministerial routing. -/
def historicalMunicipalPublicTransportDelegationComplies
    (applicableHistoricalVersion delegatedByResolution acceptedByResolution
      copiesSentToTransportMinister : Prop) : Prop :=
  applicableHistoricalVersion ∧ delegatedByResolution ∧ acceptedByResolution ∧ copiesSentToTransportMinister

/-- C-60.1 s. 92. Conformity requirement for public transport agreements involving municipalities.. -/
def historicalMunicipalTransitAgreementRequiresActCompliance
    (applicableHistoricalVersion publicTransportAgreement municipalitiesInvolved : Prop) : Prop :=
  applicableHistoricalVersion ∧ publicTransportAgreement ∧ municipalitiesInvolved

/-- C-60.1 s. 93. Submission to Minister and acknowledgement.. -/
def historicalGovernmentDocumentRoutingComplies
    (applicableHistoricalVersion documentIntendedForGovernmentUnderAct sentToTransportMinister
      ministerAcknowledgedReceipt : Prop) : Prop :=
  (applicableHistoricalVersion ∧ documentIntendedForGovernmentUnderAct) → sentToTransportMinister ∧
    ministerAcknowledgedReceipt

/-- C-60.1 s. 94. No indemnity for specified right lost by named corporations. -/
def historicalTransitIndemnityExcluded
    (applicableHistoricalVersion namedTransitCorporation lostSpecifiedExtraterritorialOperationRight
      : Prop) : Prop :=
  applicableHistoricalVersion ∧ namedTransitCorporation ∧ lostSpecifiedExtraterritorialOperationRight

/-- C-60.1 s. 95. Transitional continuation of listed rights, powers and obligations. -/
def historicalTransitPowersContinue
    (applicableHistoricalVersion namedTransitCommission withinPeriodThroughMarch31_1984
      powersUnderListedRepealedProvisions : Prop) : Prop :=
  applicableHistoricalVersion ∧ namedTransitCommission ∧ withinPeriodThroughMarch31_1984 ∧
    powersUnderListedRepealedProvisions

/-- C-60.1 s. 96. Section 86 exclusion and separate disapplication of section 95 when a contract was signed.. -/
def historicalSection86BarForServedMunicipality
    (applicableHistoricalVersion jurisdictionServedUnder95ByNamedCorporation : Prop) : Prop :=
  applicableHistoricalVersion ∧ jurisdictionServedUnder95ByNamedCorporation

/-- C-60.1 s. 97. Preserves listed share provisions through proclamation date. -/
def historicalTransitShareProvisionsContinue
    (applicableHistoricalVersion priorShareDueOrShareExigibleUnder95 proclamationEndNotReached :
      Prop) : Prop :=
  applicableHistoricalVersion ∧ priorShareDueOrShareExigibleUnder95 ∧ proclamationEndNotReached

/-- C-60.1 s. 98. Ministerial administration by section with municipal affairs exception.. -/
def historicalTransitActMinisterAssignment
    (applicableHistoricalVersion : Prop) (sectionNumber : Nat) (transportMinister
      municipalAffairsMinister : Prop) : Prop :=
  applicableHistoricalVersion ∧ (if sectionNumber = 10 then municipalAffairsMinister else transportMinister)

/-- C-60.1 s. 99. Deems qualifying earlier documents made under named provisions. -/
def historicalDocumentDeemedMadeUnderRetroactiveProvision
    (applicableHistoricalVersion beforeDec21_1983 resolutionOrContractRelatesTo86_87_89_91 : Prop) :
      Prop :=
  applicableHistoricalVersion ∧ beforeDec21_1983 ∧ resolutionOrContractRelatesTo86_87_89_91

/-- C-60.1 s. 96. Signed contracts with the named service providers disapply s. 95. -/
def historicalSection95DisappliedForSignedContract
    (applicableHistoricalVersion servedMunicipality signedUnder86WithNamedCorporation : Prop) :
    Prop :=
  applicableHistoricalVersion ∧ servedMunicipality ∧ signedUnder86WithNamedCorporation

/-- C-60.1 s. 99. Date encoded as YYYYMMDD. -/
def historicalTransitContractProvisionsEffectiveFrom : Nat := 19831116

end QuebecLaw.MunicipalMontrealTransit.Provisions093To137
