import Std

namespace QuebecLaw.Securities.InsiderStatusAndReporting

/-- Section 89(3). Supply voting rights after excluding securities underwritten
in the course of a distribution. -/
def exceedsInsiderVotingThreshold (controlledVotingRights totalVotingRights : Nat) : Prop :=
  10 * controlledVotingRights > totalVotingRights

/-- Section 89. The director/officer of an insider branch takes established
insider status as a fact; the model does not recursively resolve a chain. -/
def insiderOfIssuer
    (officerOrDirectorOfIssuer officerOrDirectorOfSubsidiary controlsOverTenPercent
      issuerHoldsOwnSecurities prescribedOrDesignated officerOrDirectorOfInsider : Prop) : Prop :=
  officerOrDirectorOfIssuer ∨ officerOrDirectorOfSubsidiary ∨ controlsOverTenPercent ∨
    issuerHoldsOwnSecurities ∨ prescribedOrDesignated ∨ officerOrDirectorOfInsider

/-- Section 89.1. -/
def hasEconomicInterest (rightToReceiveBenefit opportunityToParticipate riskOfFinancialLoss :
    Prop) : Prop :=
  rightToReceiveBenefit ∨ opportunityToParticipate ∨ riskOfFinancialLoss

/-- Section 89.2. The supplied dependency concerns value, price or payment
obligations; the economic-interest effect may be indirect. -/
def isRelatedFinancialInstrument (instrumentAgreementOrSecurity tiedToSecurity
    instrumentAgreementOrUnderstanding affectsEconomicInterest : Prop) : Prop :=
  (instrumentAgreementOrSecurity ∧ tiedToSecurity) ∨
    (instrumentAgreementOrUnderstanding ∧ affectsEconomicInterest)

/-- Section 89.3. Conditions, content and applicability of regulatory
exemptions are inputs to the reporting duty. -/
def requiredInsiderReportComplies (insiderOfReportingIssuer issuerIsMutualFund
    regulatoryConditionsTriggerDuty filedAsPrescribed disclosedControl disclosedRelatedInstrumentInterestsRightsAndObligations
    otherPrescribedDisclosures : Prop) : Prop :=
  (insiderOfReportingIssuer ∧ ¬ issuerIsMutualFund ∧ regulatoryConditionsTriggerDuty) →
    filedAsPrescribed ∧ disclosedControl ∧ disclosedRelatedInstrumentInterestsRightsAndObligations ∧ otherPrescribedDisclosures

/-- Section 90. -/
def exercisesControl (ownsSecurities directsSecurities : Prop) : Prop :=
  ownsSecurities ∨ directsSecurities

/-- Section 91. -/
def deemedToControlNonOwnedSecurities (ownsSecurities canExerciseVotesAtDiscretion : Prop) :
    Prop :=
  ¬ ownsSecurities ∧ canExerciseVotesAtDiscretion

/-- Section 92. The explicit instrument and derivative rules require the
relevant reporting issuer relationship. The last branch takes rules made by
the Authority as an input. -/
def transactionChangesControl (insiderOfReportingIssuer acquiresOrDisposesRelatedInstrument
    tradesDerivativeUnderlyingIssuerSecurity determinedByAuthorityRegulation : Prop) : Prop :=
  (insiderOfReportingIssuer ∧ (acquiresOrDisposesRelatedInstrument ∨
    tradesDerivativeUnderlyingIssuerSecurity)) ∨ determinedByAuthorityRegulation

/-- Section 94. Supply the office start and presumed-period start on the same
chronological scale, with the six-month cutoff computed under applicable law. -/
def insiderPresumptionStart (sixMonthsBefore officeStart : Nat) : Nat :=
  max sixMonthsBefore officeStart

/-- Section 94. The reverse presumption also requires the first issuer to be
a reporting issuer. Each office relationship is tested independently. -/
def officerOrDirectorPresumedInsider (firstIssuerBecameInsiderOfReportingIssuer
    officerOrDirectorOfRelevantIssuer secondToFirstDirection firstIssuerIsReporting : Prop) :
    Prop :=
  firstIssuerBecameInsiderOfReportingIssuer ∧ officerOrDirectorOfRelevantIssuer ∧
    (secondToFirstDirection → firstIssuerIsReporting)

/-- Section 95. The acquired assets may be those of the issuer or its subsidiary. -/
def reorganizationTriggersSection94 (atLeastOneReportingIssuerParticipated
    issuersAmalgamated acquiredAllOrSubstantiallyAllRelevantAssets : Prop) : Prop :=
  atLeastOneReportingIssuerParticipated ∧ (issuersAmalgamated ∨ acquiredAllOrSubstantiallyAllRelevantAssets)

/-- Section 96. -/
def initialControlDisclosureRequired (becameInsiderOfReportingIssuer controlsIssuerSecurities :
    Prop) : Prop :=
  becameInsiderOfReportingIssuer ∧ controlsIssuerSecurities

/-- Section 97. -/
def changedControlReportRequired (insiderOfReportingIssuer controlOfIssuerSecuritiesChanged :
    Prop) : Prop :=
  insiderOfReportingIssuer ∧ controlOfIssuerSecuritiesChanged

/-- Section 98. The underlying sections 96 and 97 requirements are assessed
for the presumed period. -/
def retrospectiveReportComplies (officerOrDirectorDeemedInsiderUnderSection94Or95
    disclosureOtherwiseRequiredInPresumedPeriod filedRequiredReportWithinRegulatoryTime : Prop) :
    Prop :=
  (officerOrDirectorDeemedInsiderUnderSection94Or95 ∧
    disclosureOtherwiseRequiredInPresumedPeriod) → filedRequiredReportWithinRegulatoryTime

end QuebecLaw.Securities.InsiderStatusAndReporting
