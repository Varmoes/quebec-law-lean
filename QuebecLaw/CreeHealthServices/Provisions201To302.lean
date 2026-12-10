namespace QuebecLaw.CreeHealthServices.Provisions201To302

/-- Evidence of enactment, controlling version, and temporal applicability in a concrete case. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 146. Models the Minister’s grounds to suspend, cancel or refuse renewal. -/
def permitSanctionAuthority (c : Context)
    (holderOfCoveredPermit offence noLongerMeetsRequirements insolventOrImminent unableToEnsureAdequateServices : Prop)
    : Prop :=
  c.sectionApplies "146" ∧
    (holderOfCoveredPermit ∧ (offence ∨ noLongerMeetsRequirements ∨ insolventOrImminent ∨ unableToEnsureAdequateServices))

/-- Section 147. Models prior written notice and at least 10 days for observations. -/
def permanentPermitPriorNoticeOpportunity (c : Context)
    (adversePermanentPermitAction priorWrittenNoticeUnderJ3 : Prop)
    (daysAllowed : Nat)
    : Prop :=
  c.sectionApplies "147" ∧
    (adversePermanentPermitAction ∧ priorWrittenNoticeUnderJ3 ∧ 10 ≤ daysAllowed)

/-- Section 148. Models the 60-day notification-based filing window using ordinal days. -/
def permitDecisionContestationTimely (c : Context)
    (coveredAdverseDecision filedWithAdministrativeTribunal : Prop)
    (notified filed : Nat)
    : Prop :=
  c.sectionApplies "148" ∧
    (coveredAdverseDecision ∧ filedWithAdministrativeTribunal ∧ notified ≤ filed ∧ filed ≤ notified + 60)

/-- Section 150. Models administrative responsibility to draw up and periodically update the list. -/
def ministerialInstitutionMedicationListDuty (c : Context)
    (institutionMedicationList ministerResponsible : Prop)
    : Prop :=
  c.sectionApplies "150" ∧
    (institutionMedicationList ∧ ministerResponsible)

/-- Section 150.1. Models legal safeguards and the record requirement. -/
def restrictiveMeasureLegalSafeguards (c : Context)
    (institutionFacility preventionOfHarm exceptionalUse minimalUse appropriateToCondition detailedRecordEntry : Prop)
    : Prop :=
  c.sectionApplies "150.1" ∧
    (institutionFacility ∧ preventionOfHarm ∧ exceptionalUse ∧ minimalUse ∧ appropriateToCondition ∧ detailedRecordEntry)

/-- Section 151. Models cost-limited statutory subrogation in the no-contributory-negligence case. -/
def governmentSubrogationLimitedToServiceCost (c : Context)
    (thirdPartyRecoveryRight coveredService noContributoryNegligence : Prop)
    (subrogated coveredCost recoverableRight : Nat)
    : Prop :=
  c.sectionApplies "151" ∧
    (thirdPartyRecoveryRight ∧ coveredService ∧ noContributoryNegligence ∧ subrogated = min coveredCost recoverableRight)

/-- Section 152. Models the bar on funding for nonqualifying placement. -/
def receptionCentreFundingBarWithoutAuthorizedPlacement (c : Context)
    (receptionCentre publicOrSocialServiceCentreFunding childOrYouthServices entrustedThroughAuthorizedRoute : Prop)
    : Prop :=
  c.sectionApplies "152" ∧
    (receptionCentre ∧ publicOrSocialServiceCentreFunding ∧ childOrYouthServices ∧ ¬ entrustedThroughAuthorizedRoute)

/-- Section 153. Models the Government’s oversight rulemaking and payment-order responsibilities. -/
def fosterFamilyRegulatorySupervisionAndAmounts (c : Context)
    (coveredFosterFamily coveredSocialServiceCentre : Prop)
    : Prop :=
  c.sectionApplies "153" ∧
    (coveredFosterFamily ∧ coveredSocialServiceCentre)

/-- Section 154. Models scope of the Government’s employment standards and scales authority. -/
def employmentStandardsRegulatoryAuthority (c : Context)
    (governmentRegulation coveredRegionalCouncilOrInstitution coveredEmploymentStandards : Prop)
    : Prop :=
  c.sectionApplies "154" ∧
    (governmentRegulation ∧ coveredRegionalCouncilOrInstitution ∧ coveredEmploymentStandards)

/-- Section 154.1. Models rulemaking for the listed officers. -/
def conflictOfInterestRegulatoryAuthority (c : Context)
    (governmentRegulation seniorOrIntermediateOfficerOfRegionalCouncilOrPublicInstitution conflictOfInterestStandard : Prop)
    : Prop :=
  c.sectionApplies "154.1" ∧
    (governmentRegulation ∧ seniorOrIntermediateOfficerOfRegionalCouncilOrPublicInstitution ∧ conflictOfInterestStandard)

/-- Section 155. Models the prohibition on soliciting or accepting gifts or legacies. -/
def shelteredPersonGiftOrLegacyProhibited (c : Context)
    (coveredInstitutionActorOrFosterFamilyMember donorShelteredOrTakenInCharge solicitedOrAcceptedGiftOrLegacy : Prop)
    : Prop :=
  c.sectionApplies "155" ∧
    (coveredInstitutionActorOrFosterFamilyMember ∧ donorShelteredOrTakenInCharge ∧ solicitedOrAcceptedGiftOrLegacy)

/-- Section 156. Models the exclusion of a spouse-consent prerequisite. -/
def spousalConsentNotRequiredForInstitutionalServices (c : Context)
    (servicesFurnishedInInstitution : Prop)
    : Prop :=
  c.sectionApplies "156" ∧
    (servicesFurnishedInInstitution)

/-- Section 158. Models prohibition on permit or certificate refusal or municipal proceedings resting solely on intended occupancy. -/
def municipalRefusalCannotRestSolelyOnCoveredOccupancy (c : Context)
    (coveredGroupHomePavilionOrFosterFamily intendedOccupancySoleGround : Prop)
    : Prop :=
  c.sectionApplies "158" ∧
    (coveredGroupHomePavilionOrFosterFamily ∧ intendedOccupancySoleGround)

/-- Section 159. Models authority and scope of the regulated contribution. -/
def institutionOrFosterCareContributionByRegulation (c : Context)
    (institutionShelterOrFosterCare contributionForBeneficiary : Prop)
    : Prop :=
  c.sectionApplies "159" ∧
    (institutionShelterOrFosterCare ∧ contributionForBeneficiary)

/-- Section 160. Models the decision-maker and request gate for an exemption. -/
def contributionExemptionOnRequest (c : Context)
    (personRequiredToPayUnder159 requestedExemption ministerOrDesignatedInstitution : Prop)
    : Prop :=
  c.sectionApplies "160" ∧
    (personRequiredToPayUnder159 ∧ requestedExemption ∧ ministerOrDesignatedInstitution)

/-- Section 161. Models eligibility scope for conditions prescribed by regulation. -/
def expenseAllowanceRegulatoryConditions (c : Context)
    (shelteredOrFosterCareBeneficiary applicableAllowanceRule : Prop)
    : Prop :=
  c.sectionApplies "161" ∧
    (shelteredOrFosterCareBeneficiary ∧ applicableAllowanceRule)

/-- Section 161.1. Models scope of automatic indexing power. -/
def regulationMayProvideAutomaticIndexing (c : Context)
    (regulationUnder159160Or161 amountFixedByRegulation : Prop)
    : Prop :=
  c.sectionApplies "161.1" ∧
    (regulationUnder159160Or161 ∧ amountFixedByRegulation)

/-- Section 162. Models the 60-day notification-based deadline for a qualifying decision using ordinal days. -/
def exemptionOrAllowanceContestationTimely (c : Context)
    (coveredDecision concernedPerson filedWithAdministrativeTribunal : Prop)
    (notified filed : Nat)
    : Prop :=
  c.sectionApplies "162" ∧
    (coveredDecision ∧ concernedPerson ∧ filedWithAdministrativeTribunal ∧ notified ≤ filed ∧ filed ≤ notified + 60)

/-- Section 162.1. Models the exclusive standing rule. -/
def forfeitureProceedingsRestrictedStanding (c : Context)
    (proceedingUnder31Or37Or95Or104 claimantIsStatutorilyAuthorized : Prop)
    : Prop :=
  c.sectionApplies "162.1" ∧
    (proceedingUnder31Or37Or95Or104 ∧ claimantIsStatutorilyAuthorized)

/-- Section 163. Models the initial statutory limit on Ministerial provisional administration. -/
def institutionProvisionalAdministrationInitialCap (c : Context)
    (institution statutoryGround : Prop)
    (days : Nat)
    : Prop :=
  c.sectionApplies "163" ∧
    (institution ∧ statutoryGround ∧ days ≤ 120)

/-- Section 163.1. Models initial administration on covered misconduct or serious default. -/
def regionalCouncilAdministrationInitialCap (c : Context)
    (regionalCouncil misconductOrSeriousDefault : Prop)
    (days : Nat)
    : Prop :=
  c.sectionApplies "163.1" ∧
    (regionalCouncil ∧ misconductOrSeriousDefault ∧ days ≤ 120)

/-- Section 164. Models the cap on additional days. -/
def governmentMayExtendAdministrationUpTo90Days (c : Context)
    (administrationUnder163Or1631 governmentExtension : Prop)
    (extraDays : Nat)
    : Prop :=
  c.sectionApplies "164" ∧
    (administrationUnder163Or1631 ∧ governmentExtension ∧ extraDays ≤ 90)

/-- Section 165. Models the Minister’s provisional reporting duty as soon as possible. -/
def provisionalReportToGovernmentRequired (c : Context)
    (ministerAssumedProvisionalAdministration : Prop)
    : Prop :=
  c.sectionApplies "165" ∧
    (ministerAssumedProvisionalAdministration)

/-- Section 166. Models participation and summary duties. -/
def observationsBeforeProvisionalReport (c : Context)
    (provisionalReport affectedEntityGivenOpportunity summaryOfSubmittedObservationsAttached : Prop)
    : Prop :=
  c.sectionApplies "166" ∧
    (provisionalReport ∧ affectedEntityGivenOpportunity ∧ summaryOfSubmittedObservationsAttached)

/-- Section 167. Models the gate for one of the statutory responses. -/
def governmentMayActOnConfirmedProvisionalReport (c : Context)
    (governmentReceivesProvisionalReport confirmsGroundUnder163Or1631 coveredResponse : Prop)
    : Prop :=
  c.sectionApplies "167" ∧
    (governmentReceivesProvisionalReport ∧ confirmsGroundUnder163Or1631 ∧ coveredResponse)

/-- Section 168. Models legal suspension and transfer of the specified governing powers. -/
def ministerAssumesPowersDuringProvisionalAdministration (c : Context)
    (ministerAdministersUnderDivision coveredInstitutionOrRegionalCouncil : Prop)
    : Prop :=
  c.sectionApplies "168" ∧
    (ministerAdministersUnderDivision ∧ coveredInstitutionOrRegionalCouncil)

/-- Section 169. Models final report duty on either determination. -/
def ministerFinalReportRequired (c : Context)
    (ascertainedCorrected ascertainedCannotCorrect : Prop)
    : Prop :=
  c.sectionApplies "169" ∧
    (ascertainedCorrected ∨ ascertainedCannotCorrect)

/-- Section 170. Models scope of available statutory final actions. -/
def governmentMayActOnFinalReport (c : Context)
    (governmentReceivesFinalReport listedFinalAction : Prop)
    : Prop :=
  c.sectionApplies "170" ∧
    (governmentReceivesFinalReport ∧ listedFinalAction)

/-- Section 171. Models inquiry authorization for the specified organizational matters. -/
def governmentMayEntrustInquiry (c : Context)
    (governmentDesignatedPerson matterConcernsAdministrationOrOperationOfCoveredBody : Prop)
    : Prop :=
  c.sectionApplies "171" ∧
    (governmentDesignatedPerson ∧ matterConcernsAdministrationOrOperationOfCoveredBody)

/-- Section 172. Models a Government appointment gate for a controller of public funds. -/
def governmentMayAppointPublicFundsController (c : Context)
    (ministerRecommendedAppointment coveredInstitutionOrRegionalCouncil : Prop)
    : Prop :=
  c.sectionApplies "172" ∧
    (ministerRecommendedAppointment ∧ coveredInstitutionOrRegionalCouncil)

/-- Section 173. Models one enumerated classification power. -/
def governmentMayDefineInstitutionClasses (c : Context)
    (governmentRegulation withinStatutoryInstitutionCategory : Prop)
    : Prop :=
  c.sectionApplies "173" ∧
    (governmentRegulation ∧ withinStatutoryInstitutionCategory)

/-- Section 173.1. Models approval and subject-matter gates. -/
def ministerialProcurementRegulationTreasuryApproval (c : Context)
    (ministerialRegulation treasuryBoardApproval coveredProcurementOrPropertyMatter : Prop)
    : Prop :=
  c.sectionApplies "173.1" ∧
    (ministerialRegulation ∧ treasuryBoardApproval ∧ coveredProcurementOrPropertyMatter)

/-- Section 173.2. Models authority to specify when approval is required. -/
def regulationMaySpecifyApprovalCases (c : Context)
    (regulationUnder1731 coveredMinisterOrCouncilApprovalCase : Prop)
    : Prop :=
  c.sectionApplies "173.2" ∧
    (regulationUnder1731 ∧ coveredMinisterOrCouncilApprovalCase)

/-- Section 174. Models commencement at the qualifying Gazette publication or valid later selected date. -/
def regulationCommencementOnPublicationOrLaterDate (c : Context)
    (governmentRegulation qualifyingGazettePublication selectedDateAuthorized : Prop)
    (effective published selectedDate : Nat)
    : Prop :=
  c.sectionApplies "174" ∧
    (governmentRegulation ∧ qualifyingGazettePublication ∧ selectedDateAuthorized ∧ published ≤ selectedDate ∧ effective = selectedDate)

/-- Section 175. Models fiscal year-end for regional councils. -/
def regionalCouncilFiscalYearEndsMarch31 (c : Context)
    (regionalCouncil : Prop)
    (month day : Nat)
    : Prop :=
  c.sectionApplies "175" ∧
    (regionalCouncil ∧ month = 3 ∧ day = 31)

/-- Section 176. Models contracting authority for remuneration of covered services. -/
def ministerMayContractForCoveredInstitutionServices (c : Context)
    (privateInstitutionUnder1771 coveredHealthOrSocialServices : Prop)
    : Prop :=
  c.sectionApplies "176" ∧
    (privateInstitutionUnder1771 ∧ coveredHealthOrSocialServices)

/-- Section 177. Models agreement gate where no prescribed outright rate exists. -/
def ministerMayAgreeWhereNoOutrightRate (c : Context)
    (privateInstitutionUnder1771 noOutrightRateSetUnder176 coveredServices : Prop)
    : Prop :=
  c.sectionApplies "177" ∧
    (privateInstitutionUnder1771 ∧ noOutrightRateSetUnder176 ∧ coveredServices)

/-- Section 177.1. Models the grandfathered route and exceptional regional public-interest authority. -/
def privateInstitutionFundingAgreementTransition (c : Context)
    (privateInstitution alreadyFundedFebruary11979 ministerFindsRegionalPublicInterest : Prop)
    : Prop :=
  c.sectionApplies "177.1" ∧
    (privateInstitution ∧ (alreadyFundedFebruary11979 ∨ ministerFindsRegionalPublicInterest))

/-- Section 178. Models automatic budget continuity. -/
def priorMasterBudgetRenewedPendingCurrentBudget (c : Context)
    (coveredCouncilOrInstitution previousMinisterialMasterBudget currentMasterBudgetNotReceived : Prop)
    : Prop :=
  c.sectionApplies "178" ∧
    (coveredCouncilOrInstitution ∧ previousMinisterialMasterBudget ∧ currentMasterBudgetNotReceived)

/-- Section 178.0.1. Models the authorization gate for borrowing. -/
def publicInstitutionOrCouncilBorrowingAuthorization (c : Context)
    (regionalCouncilOrPublicInstitution ministerAuthorized validBorrowingModeAndModalities : Prop)
    : Prop :=
  c.sectionApplies "178.0.1" ∧
    (regionalCouncilOrPublicInstitution ∧ ministerAuthorized ∧ validBorrowingModeAndModalities)

/-- Section 178.0.2. Models authority for subsidies on behalf of the Government. -/
def governmentLoanSubsidyAuthority (c : Context)
    (regionalCouncilOrPublicInstitution coveredBorrowing ministerialTermsSatisfied : Prop)
    : Prop :=
  c.sectionApplies "178.0.2" ∧
    (regionalCouncilOrPublicInstitution ∧ coveredBorrowing ∧ ministerialTermsSatisfied)

/-- Section 178.0.3. Models Ministerial authority to entrust management to the Minister of Finance. -/
def ministerMayEntrustPrincipalRepaymentSums (c : Context)
    (loanWithCoveredSubsidy sumsIntendedForPrincipalRepayment : Prop)
    : Prop :=
  c.sectionApplies "178.0.3" ∧
    (loanWithCoveredSubsidy ∧ sumsIntendedForPrincipalRepayment)

/-- Section 179. Models ordinary fine ranges for natural and legal persons. -/
def ordinaryContraventionFine (c : Context)
    (coveredContravention ordinaryBranch naturalPerson legalPerson : Prop)
    (fine : Nat)
    : Prop :=
  c.sectionApplies "179" ∧
    (coveredContravention ∧ ordinaryBranch ∧ ((naturalPerson ∧ 250 ≤ fine ∧ fine ≤ 1150) ∨ (legalPerson ∧ 575 ≤ fine ∧ fine ≤ 5750)))

/-- Section 180. Models an individual liability branch for a corporate offence. -/
def individualAuthorizedCorporateOffence (c : Context)
    (legalPersonGuilty directorEmployeeOrAgent individualPrescribedOrAuthorizedCommission : Prop)
    : Prop :=
  c.sectionApplies "180" ∧
    (legalPersonGuilty ∧ directorEmployeeOrAgent ∧ individualPrescribedOrAuthorizedCommission)

/-- Section 182. Models the Minister’s legal prior-notice safeguard. -/
def unlicensedFacilityDecisionRequiresReasonedNotice (c : Context)
    (required136PermitAbsent coveredFacilityDecision reasonedNoticeGivenToMaintainer : Prop)
    : Prop :=
  c.sectionApplies "182" ∧
    (required136PermitAbsent ∧ coveredFacilityDecision ∧ reasonedNoticeGivenToMaintainer)

/-- Section 182.1. Models the right to contest. -/
def facilityDecisionContestationBeforeTribunal (c : Context)
    (personConcernedBySection182Decision contestBeforeAdministrativeTribunal : Prop)
    : Prop :=
  c.sectionApplies "182.1" ∧
    (personConcernedBySection182Decision ∧ contestBeforeAdministrativeTribunal)

/-- Section 183. Models the permit prerequisite for the regulated names and scope outside the veterinary exception. -/
def specifiedInstitutionNameRequiresPermit (c : Context)
    (listedInstitutionName veterinaryHospitalName holdsPermit : Prop)
    : Prop :=
  c.sectionApplies "183" ∧
    (listedInstitutionName ∧ ¬ veterinaryHospitalName ∧ holdsPermit)

/-- Section 184. Models statutory ministerial responsibility. -/
def ministerAdministersAct (c : Context)
    (minister : String)
    : Prop :=
  c.sectionApplies "184" ∧
    (minister = "Minister of Health and Social Services")

end QuebecLaw.CreeHealthServices.Provisions201To302
