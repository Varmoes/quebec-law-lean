namespace QuebecLaw.FinancialCooperatives.GroupInterventionAndWindingUp

/-- C-67.3, s. 547.35. Specified Fund powers apply to the Federation as if it were a credit union. -/
def fundMayExerciseImportedFederationPower (concernsFederation powerListedIn510FirstThreeOr511 : Prop) : Prop :=
  concernsFederation ∧ powerListedIn510FirstThreeOr511

/-- C-67.3, s. 547.36. Nondelegability of two classes of Fund intervention power. -/
def interventionPowerNondelegable (powerUnder547_34 powerUnder547_35 : Prop) : Prop :=
  powerUnder547_34 ∨ powerUnder547_35

/-- C-67.3, s. 547.37. Fund’s authority to act on the credit union’s behalf during intervention. -/
def fundMayActForCreditUnion (interventionConcernsFinancialCooperative actsOnBehalfOfCreditUnion : Prop) : Prop :=
  interventionConcernsFinancialCooperative ∧ actsOnBehalfOfCreditUnion

/-- C-67.3, s. 547.38. At least 24 hours’ notice to the Authority. -/
def federationInterventionNoticeComplies (hoursBeforeIntervention : Nat) (noticeToAuthority : Prop) : Prop :=
  noticeToAuthority ∧ 24 ≤ hoursBeforeIntervention

/-- C-67.3, s. 547.39. Special assessment power, scope and fiscal year. -/
def fundMaySetSpecialAssessment (fundConsidersResourcesInadequate cooperativeBelongsToGroup fiscalYearDetermined : Prop) : Prop :=
  fundConsidersResourcesInadequate ∧ cooperativeBelongsToGroup ∧ fiscalYearDetermined

/-- C-67.3, s. 547.40. Cooperative information demand for setting its assessment. -/
def assessmentInformationRequired (groupCooperative groupRequested toDetermineCooperativeAssessment : Prop) : Prop :=
  groupCooperative ∧ groupRequested ∧ toDetermineCooperativeAssessment

/-- C-67.3, s. 547.41. Fund-ordered amalgamation route exempt from resolutions and agreement. -/
def orderedAmalgamationExemptionApplies (fundOrderUnder547_34 : Prop) : Prop :=
  fundOrderUnder547_34

/-- C-67.3, s. 547.42. Officer notice exception, share documentation alternatives and completion arrangements. -/
def orderedAmalgamationDocumentsComply (officerNotice unchangedOfficersInAbsorption shareCount conversionStatement arrangementsSpecified : Prop) : Prop :=
  (officerNotice ∨ unchangedOfficersInAbsorption) ∧ (shareCount ∨ conversionStatement) ∧ arrangementsSpecified

/-- C-67.3, s. 547.43. Articles in duplicate with authorized signature, transmission and attached documents. -/
def orderedAmalgamationFilingComplies (sentToAuthority duplicate signedByFederationDesignee requiredAttachments : Prop) : Prop :=
  sentToAuthority ∧ duplicate ∧ signedByFederationDesignee ∧ requiredAttachments

/-- C-67.3, s. 547.44. Mandatory authorization for a Fund-ordered amalgamation. -/
def authorityMustAuthorizeFundAmalgamation (amalgamationOrderedByFund : Prop) : Prop :=
  amalgamationOrderedByFund

/-- C-67.3, s. 547.45. Three exclusive dissolution routes, including the Federation exception. -/
def groupCooperativeDissolutionRouteAvailable (ministerDecision federation fundOrder authorityVestedWithSpecifiedPowers : Prop) : Prop :=
  ministerDecision ∨ (¬ federation ∧ fundOrder) ∨ authorityVestedWithSpecifiedPowers

/-- C-67.3, s. 547.46. Fund-order trigger for Authority implementation and Fund liquidation and seisin. -/
def fundDissolutionAssignmentsApply (fundOrdersCreditUnionDissolution : Prop) : Prop :=
  fundOrdersCreditUnionDissolution

/-- C-67.3, s. 547.47. Three-quarter vote and membership approval thresholds. -/
def jointWindingUpApprovalThresholdsMet (votesFor totalVotes supportingUnionMembers totalUnionMembers : Nat) : Prop :=
  0 < totalVotes ∧ votesFor ≤ totalVotes ∧ supportingUnionMembers ≤ totalUnionMembers ∧ 3 * totalVotes ≤ 4 * votesFor ∧ 3 * totalUnionMembers ≤ 4 * supportingUnionMembers

/-- C-67.3, s. 547.48. Three mandatory declaration particulars. -/
def windingUpDeclarationContentComplies (liquidatorsAndRemuneration effectiveDate nameOfPerson : Prop) : Prop :=
  liquidatorsAndRemuneration ∧ effectiveDate ∧ nameOfPerson

/-- C-67.3, s. 547.49. Certified copy, filing deadline and creditor notice. -/
def windingUpNotificationsComply (authorityReceivesCertifiedCopy registrarFilingWithinTenDays noticePublishedWithAddresses : Prop) : Prop :=
  authorityReceivesCertifiedCopy ∧ registrarFilingWithinTenDays ∧ noticePublishedWithAddresses

/-- C-67.3, s. 547.50. Authority certification trigger. -/
def windingUpCertificateRequired (declarationReceived feesReceived : Prop) : Prop :=
  declarationReceived ∧ feesReceived

/-- C-67.3, s. 547.51. Effective-date trigger for collective succession and liquidation-only survival. -/
def windingUpSuccessorEffectsAttach (certificateEffectiveDateReached : Prop) : Prop :=
  certificateEffectiveDateReached

/-- C-67.3, s. 547.52. Predecessor name for inherited rights and obligations, successor name for later ones. -/
def liquidatorNameComplies (preAmalgamationItem predecessorNameUsed successorNameUsed : Prop) : Prop :=
  (preAmalgamationItem ∧ predecessorNameUsed) ∨ (¬ preAmalgamationItem ∧ successorNameUsed)

/-- C-67.3, s. 547.53. Optional venue in the predecessor’s domicile. -/
def formerDomicileVenueAvailable (rightOrObligationPredatesAmalgamation plaintiffElects formerDomicileCourt : Prop) : Prop :=
  rightOrObligationPredatesAmalgamation ∧ plaintiffElects ∧ formerDomicileCourt

/-- C-67.3, s. 547.54. Natural person with civil capacity or legal person authorized to administer another’s property. -/
def liquidatorEligible (fullyCapableNaturalPerson authorizedLegalPerson : Prop) : Prop :=
  fullyCapableNaturalPerson ∨ authorizedLegalPerson

/-- C-67.3, s. 547.55. Insurance or security obligation, with forfeiture subject to Authority relief. -/
def liquidatorForfeitsOffice (insured secured authorityRelievedDefault : Prop) : Prop :=
  ¬ insured ∧ ¬ secured ∧ ¬ authorityRelievedDefault

/-- C-67.3, s. 547.56. Duty to fill a vacancy without delay. -/
def authorityMustFillLiquidatorVacancy (vacancyExists : Prop) : Prop :=
  vacancyExists

/-- C-67.3, s. 547.57. Statutory winding-up steps and residual recipient. -/
def windingUpSelectedStepsMet (assetsDetermined claimsRecovered obligationsAddressed expensesPaid sharesRedeemed finalAccountGiven residueDistributedToDepositInsuranceFund : Prop) : Prop :=
  assetsDetermined ∧ claimsRecovered ∧ obligationsAddressed ∧ expensesPaid ∧ sharesRedeemed ∧ finalAccountGiven ∧ residueDistributedToDepositInsuranceFund

/-- C-67.3, s. 547.58. Seisin starts with dissolution and lasts for winding-up. -/
def liquidatorHasSeisin (legalPersonDissolved windingUpStillUnderway : Prop) : Prop :=
  legalPersonDissolved ∧ windingUpStillUnderway

/-- C-67.3, s. 547.59. Immediate notice and two accompanying documents. -/
def windingUpRegistrarFilingComplies (sentWithoutDelay certifiedDeclarationIncluded approvingResolutionIncluded : Prop) : Prop :=
  sentWithoutDelay ∧ certifiedDeclarationIncluded ∧ approvingResolutionIncluded

/-- C-67.3, s. 547.60. Trigger for first-year and subsequent annual summary accounting. -/
def periodicManagementAccountsRequired (windingUpContinuesBeyondOneYear : Prop) : Prop :=
  windingUpContinuesBeyondOneYear

/-- C-67.3, s. 547.61. May demand unpaid share amounts even before their ordinary due date. -/
def outstandingSharePaymentDemandAvailable (issuedByFinancialServicesCooperativeBeforeAmalgamation amountOutstanding : Prop) : Prop :=
  issuedByFinancialServicesCooperativeBeforeAmalgamation ∧ amountOutstanding

/-- C-67.3, s. 547.62. Performance, forgiveness or adequate provision for obligations. -/
def liquidationObligationTreatmentComplies (forgiven performedOnClaimOrAgreedTerms adequatelyProvidedFor : Prop) : Prop :=
  forgiven ∨ performedOnClaimOrAgreedTerms ∨ adequatelyProvidedFor

/-- C-67.3, s. 547.63. Obligation settlement, statutory redemption order and single-issuer treatment. -/
def shareRedemptionAfterObligationsComplies (obligationsAddressed compliesWithSection60Order treatsAsSingleIssuer : Prop) : Prop :=
  obligationsAddressed ∧ compliesWithSection60Order ∧ treatsAsSingleIssuer

/-- C-67.3, s. 547.64. Final account required after share redemption. -/
def windingUpFinalAccountDue (sharesRedeemed : Prop) : Prop :=
  sharesRedeemed

end QuebecLaw.FinancialCooperatives.GroupInterventionAndWindingUp
