namespace QuebecLaw.EnergyBoard.Provisions231To275

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableEditionVerified : Prop

/-- Section 147. Former gas board commissioners may continue previously referred matters after expiry. -/
def formerCommissionerMayContinueReferredApplication (c : Context) (formerGasBoardCommissioner applicationPreviouslyReferred : Prop) : Prop :=
  c.applicableEditionVerified ∧ (formerGasBoardCommissioner ∧ applicationPreviouslyReferred)

/-- Section 148. First appointments grouped into two three-year, two four-year and three five-year terms. -/
def firstCommissionerTermDistribution (c : Context) (threeYearTerms fourYearTerms fiveYearTerms : Nat) : Prop :=
  c.applicableEditionVerified ∧ (threeYearTerms = 2 ∧ fourYearTerms = 2 ∧ fiveYearTerms = 3)

/-- Section 149. Staff transfer to the extent determined by government. -/
def employeeTransferredToEnergyBoard (c : Context) (formerGasBoardEmployee assignedToElectricityComplaintsCommissioner governmentTransferDecisionCoversEmployee : Prop) : Prop :=
  c.applicableEditionVerified ∧ ((formerGasBoardEmployee ∨ assignedToElectricityComplaintsCommissioner) ∧ governmentTransferDecisionCoversEmployee)

/-- Section 150. Eligibility to seek public service transfer or promotion process. -/
def publicServiceMobilityEligible (c : Context) (employedAtBoard permanentPublicServantOn15October1997 transferredOrAppointedWithinFollowing12Months : Prop) : Prop :=
  c.applicableEditionVerified ∧ (employedAtBoard ∧ (permanentPublicServantOn15October1997 ∨ transferredOrAppointedWithinFollowing12Months))

/-- Section 151. Public Service Act section 35 applies to qualifying promotion process. -/
def publicServiceSection35Applies (c : Context) (employeeCoveredBySection150 entersPublicServicePromotionProcess : Prop) : Prop :=
  c.applicableEditionVerified ∧ (employeeCoveredBySection150 ∧ entersPublicServicePromotionProcess)

/-- Section 152. Request for Conseil du trésor chair's classification assessment. -/
def classificationAssessmentRequestPermitted (c : Context) (employeeCoveredBySection150 appliedForTransfer enteredPromotionProcess : Prop) : Prop :=
  c.applicableEditionVerified ∧ (employeeCoveredBySection150 ∧ (appliedForTransfer ∨ enteredPromotionProcess))

/-- Section 153. Public service reserve placement upon cessation or shortage. -/
def reservePlacementEntitlement (c : Context) (employeeCoveredBySection150 activityDiscontinued shortageOfWork : Prop) : Prop :=
  c.applicableEditionVerified ∧ (employeeCoveredBySection150 ∧ (activityDiscontinued ∨ shortageOfWork))

/-- Section 154. Staff remain employed while Conseil du trésor chair cannot assign a position. -/
def employmentContinuesWhileOnReserve (c : Context) (placedOnReserveUnder153 chairCanAssignPosition : Prop) : Prop :=
  c.applicableEditionVerified ∧ (placedOnReserveUnder153 ∧ ¬ chairCanAssignPosition)

/-- Section 155. Public Service Act section 33 recourse subject to collective-agreement remedies. -/
def publicServiceRecourseAvailable (c : Context) (employeeCoveredBySection150 removedFromOffice dismissed collectiveAgreementRecoursePermits : Prop) : Prop :=
  c.applicableEditionVerified ∧ (employeeCoveredBySection150 ∧ (removedFromOffice ∨ dismissed) ∧ collectiveAgreementRecoursePermits)

/-- Section 156. Continued representation until applicable agreement expires. -/
def representationContinues (c : Context) (associationCertified appropriateGroup agreementInForceAtTransition agreementUnexpired : Prop) : Prop :=
  c.applicableEditionVerified ∧ (associationCertified ∧ appropriateGroup ∧ agreementInForceAtTransition ∧ agreementUnexpired)

/-- Section 158. References to R-8.02 provisions redirect to corresponding provisions. -/
def formerGasBoardReferenceRedirected (c : Context) (relevantStatutoryReference correspondingProvisionIdentified : Prop) : Prop :=
  c.applicableEditionVerified ∧ (relevantStatutoryReference ∧ correspondingProvisionIdentified)

/-- Section 159. Continued effect until a qualifying repeal, amendment or replacement. -/
def legacyInstrumentRetainsEffect (c : Context) (coveredLegacyInstrument repealed amended replaced : Prop) : Prop :=
  c.applicableEditionVerified ∧ (coveredLegacyInstrument ∧ ¬ (repealed ∨ amended ∨ replaced))

/-- Section 160. Qualifying former electricity complaints continue without further formality. -/
def electricityComplaintContinuesBeforeBoard (c : Context) (proceedingBeforeFormerCommissioner governedByChapterVII : Prop) : Prop :=
  c.applicableEditionVerified ∧ (proceedingBeforeFormerCommissioner ∧ governedByChapterVII)

/-- Section 161. Energy Board succeeds as party without continuance of suit. -/
def boardSucceedsAsParty (c : Context) (proceedingByOrAgainstFormerGasBoard : Prop) : Prop :=
  c.applicableEditionVerified ∧ (proceedingByOrAgainstFormerGasBoard)

/-- Section 162. Qualifying former gas board proceedings continue without further formality. -/
def formerGasBoardProceedingContinues (c : Context) (proceedingBeforeFormerGasBoard matterGovernedByAct : Prop) : Prop :=
  c.applicableEditionVerified ∧ (proceedingBeforeFormerGasBoard ∧ matterGovernedByAct)

/-- Section 164. Qualifying Hydro-Québec instruments retain effect pending repeal, amendment or replacement. -/
def hydroInstrumentRetainsEffect (c : Context) (madeUnderHydroQuebecAct22_0_1 madeBefore2May1998 repealed amended replaced : Prop) : Prop :=
  c.applicableEditionVerified ∧ (madeUnderHydroQuebecAct22_0_1 ∧ madeBefore2May1998 ∧ ¬ (repealed ∨ amended ∨ replaced))

/-- Section 164.1. Service contract expenditures deemed necessary under the date cutoff. -/
def serviceContractExpenditureDeemedNecessary (c : Context) (transmissionOrDistributionContract enteredBefore16June2000 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (transmissionOrDistributionContract ∧ enteredBefore16June2000)

/-- Section 165. Historical electricity rate adjustment authority and CPI cap using common units. -/
def historicalRateAdjustmentAuthorized (c : Context) (withinWindowThrough2May1998 hydroQuebecSupplyRate : Prop) (proposedVariation averageCpiVariation : Int) : Prop :=
  c.applicableEditionVerified ∧ (withinWindowThrough2May1998 ∧ hydroQuebecSupplyRate ∧ proposedVariation ≤ averageCpiVariation)

/-- Section 166. Former gas board records and documents pass to Energy Board without formality. -/
def recordsPassToEnergyBoard (c : Context) (recordsOrDocumentsOfFormerGasBoard : Prop) : Prop :=
  c.applicableEditionVerified ∧ (recordsOrDocumentsOfFormerGasBoard)

/-- Section 167. Board fixes supplier-choice pilot conditions on government request and distributor proposal. -/
def supplierChoicePilotConditionsRequired (c : Context) (governmentRequests distributorProposes withinGovernmentParameters : Prop) : Prop :=
  c.applicableEditionVerified ∧ (governmentRequests ∧ distributorProposes ∧ withinGovernmentParameters)

/-- Section 167.1. Distribution permissions for the two named suppliers. -/
def namedSupplierDistributionPermitted (c : Context) (namedSupplier existingRecipientOn6June2025 governmentAuthorized requested nonDomesticConsumer : Prop) : Prop :=
  c.applicableEditionVerified ∧ (namedSupplier ∧ (existingRecipientOn6June2025 ∨ (governmentAuthorized ∧ requested ∧ nonDomesticConsumer)))

/-- Section 168. Minister's report and alternative tabling periods. -/
def historicEffectsReportTablingTimely (c : Context) (reportSubmittedBy2June2000 assemblySitting tabledWithin15DaysOfReport tabledWithin15DaysOfResumption : Prop) : Prop :=
  c.applicableEditionVerified ∧ (reportSubmittedBy2June2000 ∧ ((assemblySitting ∧ tabledWithin15DaysOfReport) ∨ (¬ assemblySitting ∧ tabledWithin15DaysOfResumption)))

/-- Section 169. Annual gasoline and diesel retail report with sitting-dependent tabling. -/
def annualFuelMarketsReportTablingComplies (c : Context) (annualBoardReportToMinister assemblySitting tabled tabledWithin30DaysOfResumption : Prop) : Prop :=
  c.applicableEditionVerified ∧ (annualBoardReportToMinister ∧ ((assemblySitting ∧ tabled) ∨ (¬ assemblySitting ∧ tabledWithin30DaysOfResumption)))

/-- Section 170. Transfer of appropriations to the extent designated by government. -/
def appropriationTransferApplies (c : Context) (formerGasBoardAppropriation transferExtentDeterminedByGovernment : Prop) : Prop :=
  c.applicableEditionVerified ∧ (formerGasBoardAppropriation ∧ transferExtentDeterminedByGovernment)

/-- Section 171. Portfolio responsible for administration in archived edition. -/
def ministerResponsibleForAdministration (c : Context) (portfolio : String) : Prop :=
  c.applicableEditionVerified ∧ (portfolio = "Economy, Innovation and Energy")

/-- Section 172. Government may distinguish commencement by electricity, natural gas, steam or petroleum sector. -/
def differentCommencementDatesPermitted (c : Context) (actOrRegulationProvision classifiedEnergySector : Prop) : Prop :=
  c.applicableEditionVerified ∧ (actOrRegulationProvision ∧ classifiedEnergySector)

end QuebecLaw.EnergyBoard.Provisions231To275
