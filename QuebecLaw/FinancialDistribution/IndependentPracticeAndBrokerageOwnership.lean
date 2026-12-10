namespace QuebecLaw.FinancialDistribution.IndependentPracticeAndBrokerageOwnership

/-- Section 129. Prohibits financial product and service offers through specified independent channels at establishment. -/
def IndependentDistributionChannelProhibited
    (depositInstitutionOrTrustCompany inItsEstablishment throughIndependentRepresentativeOrPartnership : Prop) : Prop :=
  depositInstitutionOrTrustCompany ∧ inItsEstablishment ∧ throughIndependentRepresentativeOrPartnership

/-- Section 130. Applicant partnership designates a partner for Authority dealings. -/
def IndependentPartnershipApplicationRepresentationSatisfied
    (registrationApplication partnerDesignated : Prop) : Prop :=
  registrationApplication → partnerDesignated

/-- Section 131. Required proof of compliant liability insurance on registration. -/
def RegistrantInsuranceProofSatisfied
    (independentApplicant requiredCoveredPersonsInsured underRegulation : Prop) : Prop :=
  independentApplicant → requiredCoveredPersonsInsured ∧ underRegulation

/-- Section 132. Prior sector cancellation as ground for refusal, restrictions or conditions for independent representative. -/
def ApplicantCancellationGroundForIntervention
    (applicantPriorRegistrationCancelledInThatSector : Prop) : Prop :=
  applicantPriorRegistrationCancelledInThatSector

/-- Section 133. Fees and applicable indemnity fund contribution. -/
def IndependentRegistrationPaymentsSatisfied
    (registrationFeesPaid requiredFundContributionsPaid : Prop) : Prop :=
  registrationFeesPaid ∧ requiredFundContributionsPaid

/-- Section 134. Sector registration plus employee and sections 131 and 133 prerequisites. -/
def PartnershipMayActThroughEmployee
    (registeredForSector representativeEmployed insuranceRequirementSatisfied contributionRequirementSatisfied : Prop) : Prop :=
  registeredForSector ∧ representativeEmployed ∧ insuranceRequirementSatisfied ∧ contributionRequirementSatisfied

/-- Section 135. Ongoing annual regulatory fees and contributions. -/
def AnnualIndependentPaymentsSatisfied
    (registered feesPaidAnnually applicableContributionsPaid : Prop) : Prop :=
  registered → feesPaidAnnually ∧ applicableContributionsPaid

/-- Section 136. Continuing insurance while registered. -/
def OngoingLiabilityCoverageSatisfied
    (registered liabilityInsuranceMaintainedForRequiredPersons : Prop) : Prop :=
  registered → liabilityInsuranceMaintainedForRequiredPersons

/-- Section 137. Oversight and compliance assurance by independent partnership. -/
def IndependentPartnershipOversightSatisfied
    (overseesEmployedRepresentatives ensuresRepresentativesAndEmployeesComply : Prop) : Prop :=
  overseesEmployedRepresentatives ∧ ensuresRepresentativesAndEmployeesComply

/-- Section 137.1. Responsibility for client injury caused by covered supervised person. -/
def IndependentResponsibilityForClientInjury
    (coveredSection10Person actsOnIndependentPartyBehalfInFunctions faultCausesClientInjury : Prop) : Prop :=
  coveredSection10Person ∧ actsOnIndependentPartyBehalfInFunctions ∧ faultCausesClientInjury

/-- Section 137.2. Employee access limited to information necessary for activities. -/
def IndependentEmployeeAccessSatisfied
    (informationAccessLimitedToNecessaryForActivities : Prop) : Prop :=
  informationAccessLimitedToNecessaryForActivities

/-- Section 138. Prohibits help or inducement to violate Act or regulations. -/
def AssistingViolationProhibited
    (coveredIndependentOrPartnerEmployee helpsOrInducesCoveredActorToViolate : Prop) : Prop :=
  coveredIndependentOrPartnerEmployee ∧ helpsOrInducesCoveredActorToViolate

/-- Section 139. Quebec establishment storage and notification. -/
def IndependentClientRecordsStorageSatisfied
    (keptAtQuebecEstablishment compliantWithRegulations authorityToldLocationAndAddress : Prop) : Prop :=
  keptAtQuebecEstablishment ∧ compliantWithRegulations ∧ authorityToldLocationAndAddress

/-- Section 140. Separate insurance records absent section 92 consent. -/
def IndependentInsuranceRecordSeparationRequired
    (independentPartnershipRegisteredForInsurance consentUnder92 : Prop) : Prop :=
  independentPartnershipRegisteredForInsurance ∧ ¬ consentUnder92

/-- Section 142. Limited receipt for a qualifying authorized deposit institution or member bank, excluding money deposits. -/
def IndependentReceiptOfDepositPermitted
    (insuranceRepresentativeCapacity qualifyingInstitutionOrBank noDepositOfMoney : Prop) : Prop :=
  insuranceRepresentativeCapacity ∧ qualifyingInstitutionOrBank ∧ noDepositOfMoney

/-- Section 142.1. Disqualifying breaches bar receiving or claiming remuneration. -/
def IndependentRemunerationBarApplies
    (breach74Or131Or133 independentPartnership breach71Point1 : Prop) : Prop :=
  breach74Or131Or133 ∨ (independentPartnership ∧ breach71Point1)

/-- Section 143. Eligible counterparty, regulated procedure and register entry. -/
def IndependentCommissionSharingSatisfied
    (eligibleCounterparty prescribedProcedureFollowed registerEntryConforms : Prop) : Prop :=
  eligibleCounterparty ∧ prescribedProcedureFollowed ∧ registerEntryConforms

/-- Section 144. Prompt written notice with activity-related reasons when applicable. -/
def IndependentDepartureReportingSatisfied
    (employmentEndedOrPartnerLeft promptWrittenNotice reasonsRelatedToActivities reasonsReported : Prop) : Prop :=
  employmentEndedOrPartnerLeft → promptWrittenNotice ∧ (reasonsRelatedToActivities → reasonsReported)

/-- Section 146. Adaptation trigger for actor-specific lists of cross-references. -/
def AdaptedIndependentRulesApply
    (independentRepresentative independentPartnership listedProvisionForActor : Prop) : Prop :=
  (independentRepresentative ∨ independentPartnership) ∧ listedProvisionForActor

/-- Section 146.1. General intervention triggers for enumerated Authority powers. -/
def IndependentInterventionRulesTriggered
    (independentRepresentativeOrPartnership breachOfActOrRegulations neededForPublicProtection : Prop) : Prop :=
  independentRepresentativeOrPartnership ∧ (breachOfActOrRegulations ∨ neededForPublicProtection)

/-- Section 147. Chapter financial institution scope with exclusive reinsurance carve-out. -/
def DamageBrokerageChapterFinancialInstitutionClassified
    (fallsUnderInsurersActSection4 reinsurerExclusively : Prop) : Prop :=
  fallsUnderInsurersActSection4 ∧ ¬ reinsurerExclusively

/-- Section 149. Protects prior damage brokerage names from specified reuse. -/
def ReuseOfDamageBrokerageNameProhibited
    (financialInstitutionGroupOrRelatedEntity namePreviouslyUsedByCoveredDamageBrokerage : Prop) : Prop :=
  financialInstitutionGroupOrRelatedEntity ∧ namePreviouslyUsedByCoveredDamageBrokerage

/-- Section 150. Strict 20 percent votes or 50 percent qualifying capital thresholds. -/
def DamageBrokerageRegistrationCapitalBar
    (coveredInvestor applicableException : Prop) (votes totalVotes equityValue qualifyingTotalCapital : Nat) : Prop :=
  coveredInvestor ∧ ¬ applicableException ∧ ((0 < totalVotes ∧ totalVotes < 5 * votes) ∨ (0 < qualifyingTotalCapital ∧ qualifyingTotalCapital < 2 * equityValue))

/-- Section 151. Direct listing exception for percentage of shares. -/
def HistoricDirectListingShareExceptionApplies
    (canadianIncorporation listedOnCanadianExchangeOnDecember21_1988 : Prop) : Prop :=
  canadianIncorporation ∧ listedOnCanadianExchangeOnDecember21_1988

/-- Section 152. Grandfather percentage increase restriction and preexisting contract exception. -/
def HistoricBrokeragePercentageIncreaseProhibited
    (grandfatheredFirm increase givesEffectToPreDecember21_1988Contract : Prop) : Prop :=
  grandfatheredFirm ∧ increase ∧ ¬ givesEffectToPreDecember21_1988Contract

/-- Section 153. Grandfathered firms above twenty percent face specified expansion restrictions. -/
def GrandfatheredBrokerageExpansionProhibited
    (firmUnder152 holdingsExceedTwentyPercent sharesInOtherFirm concessionOrAcquisitionOnOrAfterMay11_1989 : Prop) : Prop :=
  firmUnder152 ∧ holdingsExceedTwentyPercent ∧ (sharesInOtherFirm ∨ concessionOrAcquisitionOnOrAfterMay11_1989)

/-- Section 154. Bar on actual or purported offers by noncompliant firms. -/
def NoncompliantGrandfatheredBrokerageOfferProhibited
    (breach152Or153 offersOrPurportsToOfferProductOrService : Prop) : Prop :=
  breach152Or153 ∧ offersOrPurportsToOfferProductOrService

/-- Section 155. Forty-nine percent cap for qualifying share or voting interests in a listed firm exempt from section 150. -/
def ListedBrokerageHoldingWithinCap
    (listedFirm : Prop) (heldSharesOrVotes relevantTotal : Nat) : Prop :=
  listedFirm → 0 < relevantTotal ∧ 100 * heldSharesOrVotes ≤ 49 * relevantTotal

/-- Section 156. Expansion bar above forty-nine percent for a covered listed firm. -/
def ListedBrokerageExpansionProhibited
    (firmUnder155 qualifyingHoldingsExceedFortyNinePercent holdsOtherFirmShares grantsConcession acquiresBusiness : Prop) : Prop :=
  firmUnder155 ∧ qualifyingHoldingsExceedFortyNinePercent ∧ (holdsOtherFirmShares ∨ grantsConcession ∨ acquiresBusiness)

/-- Section 157. Bar on actual or purported offers by firms out of compliance with referenced requirements. -/
def NoncompliantListedBrokerageOfferProhibited
    (firmUnder155 outOfComplianceWith155And156 offersOrPurportsToOfferProductOrService : Prop) : Prop :=
  firmUnder155 ∧ outOfComplianceWith155And156 ∧ offersOrPurportsToOfferProductOrService

end QuebecLaw.FinancialDistribution.IndependentPracticeAndBrokerageOwnership
