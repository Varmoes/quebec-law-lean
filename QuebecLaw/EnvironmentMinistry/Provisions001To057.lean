namespace QuebecLaw.EnvironmentMinistry.Provisions001To057

/-- M-30.001, s. 1. -/
def ministryLedByStatutoryMinister (appointedUnderExecutivePowerAct directsDepartment : Prop) : Prop :=
  appointedUnderExecutivePowerAct ∧ directsDepartment

/-- M-30.001, s. 2. -/
def deputyMinisterAppointedCompliantly (governmentAppoints publicServiceActFollowed : Prop) : Prop :=
  governmentAppoints ∧ publicServiceActFollowed

/-- M-30.001, s. 3. -/
def deputyMinisterAdministration (actsUnderMinisterDirection administersDepartment : Prop) : Prop :=
  actsUnderMinisterDirection ∧ administersDepartment

/-- M-30.001, s. 4. -/
def deputyHasMinisterAuthority (performingDeputyFunctions : Prop) : Prop :=
  performingDeputyFunctions

/-- M-30.001, s. 5. -/
def deputyDelegationValid
    (writing coveredFunction indicatedExtent qualifiedPublicServantOrOfficeHolder : Prop) : Prop :=
  writing ∧ coveredFunction ∧ indicatedExtent ∧ qualifiedPublicServantOrOfficeHolder

/-- M-30.001, s. 6. -/
def staffAppointmentCompliant (publicServant appointedUnderPublicServiceAct : Prop) : Prop :=
  publicServant ∧ appointedUnderPublicServiceAct

/-- M-30.001, s. 7. -/
def ministryDocumentSignatureQualified
    (ministerOrDeputySigned qualifiedStaffOrOfficeHolderSigned coveredGovernmentExtent : Prop) : Prop :=
  ministerOrDeputySigned ∨ (qualifiedStaffOrOfficeHolderSigned ∧ coveredGovernmentExtent)

/-- M-30.001, s. 8. -/
def facsimileSignatureAllowed (governmentAllowsDocument authorizedCountersignature : Prop) : Prop :=
  governmentAllowsDocument ∧ authorizedCountersignature

/-- M-30.001, s. 9. -/
def ministryRecordAuthentic
    (emanatesFromDepartmentOrBelongsToRecords signedOrCertifiedByQualifiedPerson : Prop) : Prop :=
  emanatesFromDepartmentOrBelongsToRecords ∧ signedOrCertifiedByQualifiedPerson

/-- M-30.001, s. 9.1. -/
def ministrySubdelegationAuthorized (ministerAuthorizedInWriting specifiedPower : Prop) : Prop :=
  ministerAuthorizedInWriting ∧ specifiedPower

/-- M-30.001, s. 10. -/
def environmentPortfolioDuty (protectsEnvironment overseesNaturalHeritage : Prop) : Prop :=
  protectsEnvironment ∧ overseesNaturalHeritage

/-- M-30.001, s. 10.1. -/
def climateGovernanceDuty (advisesGovernment ensuresIntegratedGovernance : Prop) : Prop :=
  advisesGovernment ∧ ensuresIntegratedGovernance

/-- M-30.001, s. 10.2. -/
def identifiedEnergyDistributor
    (hydroQuebecDistributesPower qualifyingNaturalGasDistributor : Prop) : Prop :=
  hydroQuebecDistributesPower ∨ qualifyingNaturalGasDistributor

/-- M-30.001, s. 10.3. -/
def ministerCanImplementAtDistributorExpense
    (failedToCarryOut writtenNotice : Prop) (noticeDays : Nat) : Prop :=
  failedToCarryOut ∧ writtenNotice ∧ 30 ≤ noticeDays

/-- M-30.001, s. 10.4. -/
def distributorStatusReportContents
    (describesApprovedActions describesResults includesMinisterialIndicatorResults : Prop) : Prop :=
  describesApprovedActions ∧ describesResults ∧ includesMinisterialIndicatorResults

/-- M-30.001, s. 10.5. -/
def distributorLatePenaltyWithinCap (amountDue penalty : Nat) : Prop :=
  100 * penalty ≤ 15 * amountDue

/-- M-30.001, s. 10.6. -/
def distributorInformationRequestAuthorized
    (energyDistributor necessaryForSections102To105 timeSpecified : Prop) : Prop :=
  energyDistributor ∧ necessaryForSections102To105 ∧ timeSpecified

/-- M-30.001, s. 11. -/
def environmentPolicyFunctionSatisfied
    (ministerDevelops ministerProposesToGovernment qualifiedPolicy : Prop) : Prop :=
  ministerDevelops ∧ ministerProposesToGovernment ∧ qualifiedPolicy

/-- M-30.001, s. 11.1. -/
def parksPolicyDuty (developsAndProposes implements coordinates : Prop) : Prop :=
  developsAndProposes ∧ implements ∧ coordinates

/-- M-30.001, s. 12. -/
def crossGovernmentAgreementPower
    (forStatutoryFunction lawfulAgreement eligibleCounterparty : Prop) : Prop :=
  forStatutoryFunction ∧ lawfulAgreement ∧ eligibleCounterparty

/-- M-30.001, s. 12.1. -/
def climateMethodDirectiveRequired (coveredClimateMethod otherwisePrescribedByLaw : Prop) : Prop :=
  coveredClimateMethod ∧ ¬ otherwisePrescribedByLaw

/-- M-30.001, s. 12.2. -/
def programManagementDelegationGate
    (programWithinMinistry qualifiedDelegate governmentApprovedAgreement : Prop) : Prop :=
  programWithinMinistry ∧ qualifiedDelegate ∧ governmentApprovedAgreement

/-- M-30.001, s. 13. -/
def stateWatersLandAuthority (landsIncludedInStateWaters underAnotherAuthority : Prop) : Prop :=
  landsIncludedInStateWaters ∧ ¬ underAnotherAuthority

/-- M-30.001, s. 13.1. -/
def ministryWaterManagementMandate (waterAsNaturalResource : Prop) : Prop :=
  waterAsNaturalResource

/-- M-30.001, s. 13.2. -/
def damSafetyOversightMandate (applicationOfDamSafetyRules : Prop) : Prop :=
  applicationOfDamSafetyRules

/-- M-30.001, s. 13.3. -/
def floodStudyAuthority (forWaterOrDamStatutoryFunctions studiesFloodDanger : Prop) : Prop :=
  forWaterOrDamStatutoryFunctions ∧ studiesFloodDanger

/-- M-30.001, s. 15. -/
def annualActivitiesTablingTimely
    (assemblyInSession : Bool) (monthsFromFiscalYearEnd daysFromResumption : Nat) : Prop :=
  if assemblyInSession then monthsFromFiscalYearEnd ≤ 6 else daysFromResumption ≤ 30

/-- M-30.001, s. 15.0.1. -/
def climateCommitteeComposition (members : Nat) (membersIndependent : Prop) : Prop :=
  9 ≤ members ∧ members ≤ 13 ∧ membersIndependent

/-- M-30.001, s. 15.0.2. -/
def scienceMajority (scientificMembers total : Nat) : Prop :=
  scientificMembers ≤ total ∧ total < 2 * scientificMembers

/-- M-30.001, s. 15.0.3. -/
def committeeAdviceWithinMission (climatePolicySubject considersScienceAndConsensus : Prop) : Prop :=
  climatePolicySubject ∧ considersScienceAndConsensus

/-- M-30.001, s. 15.0.4. -/
def committeeAdvicePublicationDay (daysAfterSending : Nat) : Prop :=
  daysAfterSending = 30

/-- M-30.001, s. 15.0.5. -/
def committeeMemberHoldsOver (termEnded reappointed replaced : Prop) : Prop :=
  termEnded ∧ ¬ reappointed ∧ ¬ replaced

/-- M-30.001, s. 15.0.6. -/
def committeeSeatVacant (statusLost unexplainedConsecutiveAbsenceUnderBylaw : Prop) : Prop :=
  statusLost ∨ unexplainedConsecutiveAbsenceUnderBylaw

/-- M-30.001, s. 15.0.7. -/
def committeeRemunerationException (governmentPermits applicableConditionsSatisfied : Prop) : Prop :=
  governmentPermits ∧ applicableConditionsSatisfied

/-- M-30.001, s. 15.0.8. -/
def committeeBylawWithinScope (relatesToFunctions internalManagement : Prop) : Prop :=
  relatesToFunctions ∨ internalManagement

/-- M-30.001, s. 15.0.9. -/
def committeeQuorum (votingMembers votingMembersPresent : Nat) : Prop :=
  votingMembersPresent ≤ votingMembers ∧ votingMembers < 2 * votingMembersPresent

/-- M-30.001, s. 15.0.10. -/
def committeeStaffAppointmentProper (publicServiceActFollowed : Prop) : Prop :=
  publicServiceActFollowed

/-- M-30.001, s. 15.0.11. -/
def committeeResourcesMadeAvailable (ministerConsidersNecessary resourcesProvided : Prop) : Prop :=
  ministerConsidersNecessary → resourcesProvided

/-- M-30.001, s. 15.1. -/
def climateFundFinancingGate
    (compliesWithFrameworkPrinciplesDirectionsAndObjectives eligibleClimateMeasure : Prop) : Prop :=
  compliesWithFrameworkPrinciplesDirectionsAndObjectives ∧ eligibleClimateMeasure

/-- M-30.001, s. 15.2. -/
def annualFundResultsDisclosure (resultsPublic indicatorsPublic : Prop) : Prop :=
  resultsPublic ∧ indicatorsPublic

/-- M-30.001, s. 15.4. -/
def financeTransferCreditedToFund (transferUnderFinancialAdministrationAct53Or54 : Prop) : Prop :=
  transferUnderFinancialAdministrationAct53Or54

/-- M-30.001, s. 15.4.1. -/
def mobilityAllocationPower
    (jointRecommendation qualifiesUnderMobilityRule excludedSection4681Amounts : Prop) : Prop :=
  jointRecommendation ∧ qualifiesUnderMobilityRule ∧ ¬ excludedSection4681Amounts

/-- M-30.001, s. 15.4.1.1. -/
def advanceToGeneralFundProhibited (amountFromSection4681Paragraph2 : Prop) : Prop :=
  amountFromSection4681Paragraph2

/-- M-30.001, s. 15.4.1.2. -/
def surplusTransferDestinationAllowed
    (governmentDetermines fromClimateFundSurplus generationsFund landTransportationNetworkFund : Prop) : Prop :=
  governmentDetermines ∧
    fromClimateFundSurplus ∧ (generationsFund ∨ landTransportationNetworkFund)

/-- M-30.001, s. 15.4.3. -/
def climateMandatePublicationSatisfied (mandatePublic requiredAmountSpecified : Prop) : Prop :=
  mandatePublic ∧ requiredAmountSpecified

/-- M-30.001, s. 15.4.4. -/
def fundAnnualReportSeparateHeading
    (financialData listedFundedMeasures separateHeading : Prop) : Prop :=
  financialData ∧ listedFundedMeasures ∧ separateHeading

/-- M-30.001, s. 15.4.5. -/
def fundStatementsAuditRequired (annualCycle : Prop) : Prop :=
  annualCycle

end QuebecLaw.EnvironmentMinistry.Provisions001To057
