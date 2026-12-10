namespace QuebecLaw.HistoricalMiningAct.Provisions121To180

/-- M-13 s. 121. Three-year termination. -/
def historicalTimberRightEndsOnMiningTitleLand (yearsAfterGrant : Nat) (landGrantedByLeaseOrConcession
    timberLimitOrCuttingLicence : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (landGrantedByLeaseOrConcession ∧ timberLimitOrCuttingLicence ∧ 3 ≤
    yearsAfterGrant)

/-- M-13 s. 122. Necessary road construction and maintenance authority. -/
def historicalTimberLicenseeRoadAuthorityCore (holdsTimberCuttingLicence roadNecessaryForLicensedPurpose
    : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (holdsTimberCuttingLicence ∧ roadNecessaryForLicensedPurpose)

/-- M-13 s. 123. Crown authority and lack of indemnity. -/
def historicalCrownMaterialExtractionWithoutIndemnity (stateLandSubjectToCoveredMiningTitle
    sandStoneOrGravel necessaryForStateWorks : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (stateLandSubjectToCoveredMiningTitle ∧ sandStoneOrGravel ∧
    necessaryForStateWorks)

/-- M-13 s. 124. Disposition on public or covered private land, including concession consent or
    expropriation. -/
def historicalSandAndGravelRightDispositionCore (regulatedConditionsMet publicDomain
    privateLandOrMiningConcession writtenOwnerConsent expropriated : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (regulatedConditionsMet ∧ (if False then False else
    (privateLandOrMiningConcession ∧ (writtenOwnerConsent ∨ expropriated)) ∨ (publicDomain ∧ ¬
    privateLandOrMiningConcession)))

/-- M-13 s. 125. Surface permission certificate. -/
def historicalMiningSurfaceDispositionAuthorizationCore (miningLesseeOrGrantee coveredAct
    ministerConditionsMet certificateSignedByEmpoweredOfficer : Prop) (verifiedHistoricalVersionApplies
    : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (miningLesseeOrGrantee ∧ coveredAct ∧ ministerConditionsMet ∧
    certificateSignedByEmpoweredOfficer)

/-- M-13 s. 126. Protection after registration against specified challenges. -/
def historicalMiningDeedProtectedAgainstSoleNoncomplianceGround (certificateRegisteredInProperDivision
    deedDisposesOfDescribedLotOrRight soleGroundIsCoveredConcessionHolderNoncompliance : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (certificateRegisteredInProperDivision ∧
    deedDisposesOfDescribedLotOrRight ∧ soleGroundIsCoveredConcessionHolderNoncompliance)

/-- M-13 s. 127. Ministerial revocation trigger. -/
def historicalMiningSurfaceInfringementRevocationAvailable (infringementOf125Or126 : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (infringementOf125Or126)

/-- M-13 s. 128. Pre-1971 validation shield. -/
def historicalMiningPre1971TransferProtected (transferDate : Nat) (concessionLotOrSurfaceRight
    properlyDepositedSubdivisionPlan soleGroundCovered : Prop) (verifiedHistoricalVersionApplies : Prop)
    : Prop :=
  verifiedHistoricalVersionApplies ∧ (transferDate < 19710101 ∧ concessionLotOrSurfaceRight ∧
    properlyDepositedSubdivisionPlan ∧ soleGroundCovered)

/-- M-13 s. 129. Deemed sale. -/
def historicalMiningEmphyteuticTransferDeemedSale (transferDate : Nat)
    (surfaceRightTransferByEmphyteuticLeaseOnMiningConcession : Prop) (verifiedHistoricalVersionApplies
    : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (transferDate < 19710101 ∧
    surfaceRightTransferByEmphyteuticLeaseOnMiningConcession)

/-- M-13 s. 130. Discretionary division of sale proceeds into two funds. -/
def historicalMiningLotSaleProceedsAllocationMayBeRequired
    (ministerAuthorizedCoveredMiningHolderToDisposeOfLots : Prop) (verifiedHistoricalVersionApplies :
    Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (ministerAuthorizedCoveredMiningHolderToDisposeOfLots)

/-- M-13 s. 131. Permitted fund purposes. -/
def historicalMiningMunicipalFundPurposeAllowed (municipalityOrganization facilitatesDisposalOfLand
    indemnifiesRightHolders : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (municipalityOrganization ∨ facilitatesDisposalOfLand ∨
    indemnifiesRightHolders)

/-- M-13 s. 132. Government disposition authority. -/
def historicalMiningStateLandAllocationAvailable (landInPublicDomain
    qualifyingMiningCommunityOrFacilityPurpose : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop
    :=
  verifiedHistoricalVersionApplies ∧ (landInPublicDomain ∧ qualifyingMiningCommunityOrFacilityPurpose)

/-- M-13 s. 133. Entitlement to patent. -/
def historicalMiningApprovedSurfaceTransferLettersPatentEntitlement
    (lotTransferredWithSection125Authorization : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop
    :=
  verifiedHistoricalVersionApplies ∧ (lotTransferredWithSection125Authorization)

/-- M-13 s. 134. Triggers conditions deemed reasonable by competent ministers. -/
def historicalCrownClaimLandSaleConditionsRequired (stateLandUnderClaimOrDevelopmentLicence proposedSale
    : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (stateLandUnderClaimOrDevelopmentLicence ∧ proposedSale)

/-- M-13 s. 135. Instrument-licence duty. -/
def historicalGeophysicalInstrumentLicenceRequired (usesPrescribedInstrument
    forCoveredExplorationAssessment : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (usesPrescribedInstrument ∧ forCoveredExplorationAssessment)

/-- M-13 s. 136. Survey licence duty. -/
def historicalGeophysicalSurveyLicenceRequired (makesOrCausesCoveredSurvey : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (makesOrCausesCoveredSurvey)

/-- M-13 s. 137. Ministerial title requirement. -/
def historicalCrownPetroleumLicenceOrLeaseRequired (crownPetroleumOrGas
    explorationDevelopmentOrProduction : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (crownPetroleumOrGas ∧ explorationDevelopmentOrProduction)

/-- M-13 s. 138. Recipient qualification. -/
def historicalPetroleumTitleApplicantEligible (companyOrFirm authorizedToDoBusinessInQuebec : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (companyOrFirm ∧ authorizedToDoBusinessInQuebec)

/-- M-13 s. 139. Permission for neighbouring territory. -/
def historicalPetroleumExplorationNeighbouringPermissionCore (heldExplorationLicence
    neighbouringTerritory ministerPermitted coveredByOtherLicence showedWorkNecessaryToKnowLicensedArea
    : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (heldExplorationLicence ∧ neighbouringTerritory ∧ ministerPermitted
    ∧ (coveredByOtherLicence → showedWorkNecessaryToKnowLicensedArea))

/-- M-13 s. 140. Application items and fee. -/
def historicalPetroleumExplorationApplicationCore (writtenToMinister duplicatePlanAndDescription
    workAndCapacityDeclarations directorsAndOfficersInformation firstYearRental : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (writtenToMinister ∧ duplicatePlanAndDescription ∧
    workAndCapacityDeclarations ∧ directorsAndOfficersInformation ∧ firstYearRental)

/-- M-13 s. 141. Five-year term. -/
def historicalPetroleumExplorationLicenceTerm (years : Nat) (verifiedHistoricalVersionApplies : Prop) :
    Prop :=
  verifiedHistoricalVersionApplies ∧ (years = 5)

/-- M-13 s. 142. Single-block area ceiling, in whole hectares. -/
def historicalPetroleumExplorationAreaCore (hectares : Nat) (oneBlock : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (oneBlock ∧ hectares ≤ 25000)

/-- M-13 s. 143. Original annual rental cents over whole hectares. -/
def historicalPetroleumExplorationAnnualRental (hectares cents : Nat) (verifiedHistoricalVersionApplies
    : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (cents = 8 * hectares)

/-- M-13 s. 144. Original cost base and year-specific floor. -/
def historicalPetroleumExplorationWorkBaseMinimum (licenceYear hectares costCents : Nat)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (1 ≤ licenceYear ∧ licenceYear ≤ 5 ∧ costCents = max (50 *
    licenceYear * hectares) (300000 * licenceYear))

/-- M-13 s. 145. Annual report deadline. -/
def historicalPetroleumExplorationReportTimely (daysAfterYearEnd : Nat) (reportSubmitted : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (reportSubmitted ∧ daysAfterYearEnd ≤ 90)

/-- M-13 s. 146. Five annual renewals, application, compliance and discovery gate. -/
def historicalPetroleumExplorationAnnualRenewalAvailable (priorRenewals : Nat)
    (appliedInWritingBeforeExpiry compliedToMinisterSatisfaction commercialDiscovery : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (priorRenewals < 5 ∧ appliedInWritingBeforeExpiry ∧
    compliedToMinisterSatisfaction ∧ ¬ commercialDiscovery)

/-- M-13 s. 147. Renewal rental in cents, whole hectares. -/
def historicalPetroleumExplorationRenewalRental (hectares cents : Nat) (verifiedHistoricalVersionApplies
    : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (cents = 40 * hectares)

/-- M-13 s. 148. Base cost and floor. -/
def historicalPetroleumRenewalWorkBaseMinimum (hectares cents : Nat) (verifiedHistoricalVersionApplies :
    Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (cents = max (250 * hectares) 2000000)

/-- M-13 s. 149. Reporting and applicable regulations supplied as facts. -/
def historicalPetroleumRenewalReportingCompliance (annualWorkReport
    compliedWithApplicableRenewalAndAnnualRegulations : Prop) (verifiedHistoricalVersionApplies : Prop)
    : Prop :=
  verifiedHistoricalVersionApplies ∧ (annualWorkReport ∧
    compliedWithApplicableRenewalAndAnnualRegulations)

/-- M-13 s. 150. Rental default after grace period. -/
def historicalPetroleumExplorationLicenceForfeited (unpaidWithinThirtyDaysOfDueDate : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (unpaidWithinThirtyDaysOfDueDate)

/-- M-13 s. 151. Carryforward documentation and timing. -/
def historicalPetroleumExplorationExcessCostCarryforwardCore (daysAfterYearEnd : Nat) (eligibleExcess
    duplicateCertifiedStatementDelivered : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (eligibleExcess ∧ duplicateCertifiedStatementDelivered ∧
    daysAfterYearEnd ≤ 90)

/-- M-13 s. 152. Retention via payment. -/
def historicalPetroleumExplorationLicenceRetentionCore (ministerAcceptedReasons
    shortfallPaidBeforeYearEnd followingYearRentalPaid : Prop) (verifiedHistoricalVersionApplies : Prop)
    : Prop :=
  verifiedHistoricalVersionApplies ∧ (ministerAcceptedReasons ∧ shortfallPaidBeforeYearEnd ∧
    followingYearRentalPaid)

/-- M-13 s. 153. Grouping authorization gate. -/
def historicalPetroleumExplorationGroupingCore (holdsMultipleExplorationLicences writtenApplication
    writtenMinisterialAuthorization : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (holdsMultipleExplorationLicences ∧ writtenApplication ∧
    writtenMinisterialAuthorization)

/-- M-13 s. 154. One-year validity. -/
def historicalPetroleumExplorationGroupingTerm (years : Nat) (verifiedHistoricalVersionApplies : Prop) :
    Prop :=
  verifiedHistoricalVersionApplies ∧ (years = 1)

/-- M-13 s. 155. Spatial alternatives. -/
def historicalPetroleumExplorationGroupingLocationComplies (contiguous
    locatedPartlyWithinFortyKilometreRadius : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (contiguous ∨ locatedPartlyWithinFortyKilometreRadius)

/-- M-13 s. 156. Ordinary and special area limits, in whole hectares. -/
def historicalPetroleumExplorationGroupingAreaComplies (hectares : Nat) (specialSection145Case : Bool)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (hectares ≤ (if specialSection145Case then 250000 else 75000))

/-- M-13 s. 157. Area-proportion formula for exactly representable amounts. -/
def historicalPetroleumExplorationGroupingCreditShare (workTotal landArea groupArea attributedWork :
    Nat) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (0 < groupArea ∧ attributedWork * groupArea = workTotal * landArea)

/-- M-13 s. 158. Permission prerequisites. -/
def historicalPetroleumExplorationRenunciationCore (writtenApplication remainingAreaExists
    remainingAreaSinglePerimeter : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (writtenApplication ∧ (remainingAreaExists →
    remainingAreaSinglePerimeter))

/-- M-13 s. 159. No reduction in current-year required work. -/
def historicalPetroleumPartialRenunciationWorkObligationUnreduced (partialRenunciation : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (partialRenunciation)

/-- M-13 s. 160. Immediate discovery notice duty. -/
def historicalPetroleumDiscoveryImmediateNoticeCompliance (licenseeAscertainedResourceOnLicensedLand
    notifiedMinisterImmediately : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (licenseeAscertainedResourceOnLicensedLand →
    notifiedMinisterImmediately)

/-- M-13 s. 161. Lease entitlement gates and 50% area ceiling. -/
def historicalPetroleumOperatingLeaseEntitlementCore (requestedHectares licensedHectares : Nat)
    (commercialDiscovery writtenApplication licenceConditionsMet designatedAreaLegallyComplies : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (commercialDiscovery ∧ writtenApplication ∧ licenceConditionsMet ∧
    designatedAreaLegallyComplies ∧ 2 * requestedHectares ≤ licensedHectares)

/-- M-13 s. 162. Area reduction in consistent units. -/
def historicalPetroleumExplorationLicenceRemainingArea (originalHectares operatingLeaseHectares
    remainingHectares : Nat) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (operatingLeaseHectares ≤ originalHectares ∧ remainingHectares =
    originalHectares - operatingLeaseHectares)

/-- M-13 s. 163. Post-grant nonrenewal. -/
def historicalPetroleumExplorationLicenceCannotRenew (obtainedOperatingLease : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (obtainedOperatingLease)

/-- M-13 s. 164. Extension entitlement for six months from discovery. -/
def historicalPetroleumDiscoveryLicenceExtensionAvailable (necessaryExtension writtenApplication
    statutoryRentalPaid commercialDiscovery : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (necessaryExtension ∧ writtenApplication ∧ statutoryRentalPaid ∧
    commercialDiscovery)

/-- M-13 s. 165. Cancellation after unmet written demand. -/
def historicalPetroleumExplorationCancellationAvailableAfterDemand (commercialDiscovery
    ministerWrittenDemand concerningDiscoveryWellLand failedApplicationWithinNinetyDays : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (commercialDiscovery ∧ ministerWrittenDemand ∧
    concerningDiscoveryWellLand ∧ failedApplicationWithinNinetyDays)

/-- M-13 s. 166. Commercial quantity classification. -/
def historicalPetroleumCommercialQuantitiesCore (economicAssessmentSupportsNewWells : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (economicAssessmentSupportsNewWells)

/-- M-13 s. 167. Per-well licence gate. -/
def historicalPetroleumOperatingLeaseSeparateWellLicenceRequired (operatingLessee proposesWellOrTestHole
    : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (operatingLessee ∧ proposesWellOrTestHole)

/-- M-13 s. 168. Application contents. -/
def historicalPetroleumOperatingLeaseApplicationCore (duplicatePlanAndDescription
    directorsAndOfficersInformation firstYearRental : Prop) (verifiedHistoricalVersionApplies : Prop) :
    Prop :=
  verifiedHistoricalVersionApplies ∧ (duplicatePlanAndDescription ∧ directorsAndOfficersInformation ∧
    firstYearRental)

/-- M-13 s. 169. Single perimeter and 200–2,000 hectares with minimum exception. -/
def historicalPetroleumOperatingLeaseAreaComplies (hectares : Nat) (singlePerimeter
    ministerConsentsBelowMinimum : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (singlePerimeter ∧ hectares ≤ 2000 ∧ (200 ≤ hectares ∨
    ministerConsentsBelowMinimum))

/-- M-13 s. 170. Existing lot-boundary condition. -/
def historicalPetroleumSurveyedLeaseBoundariesComply (alreadySurveyed
    territoryLimitsCorrespondAsMinisterAccepts : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop
    :=
  verifiedHistoricalVersionApplies ∧ (alreadySurveyed ∧ territoryLimitsCorrespondAsMinisterAccepts)

/-- M-13 s. 171. Survey and marking requirement, with impracticability exception. -/
def historicalPetroleumUnsurveyedLeaseBoundariesComply (surveyed compliantOrientation marked
    impracticableToMarkLandCoveredByWater : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (surveyed ∧ compliantOrientation ∧ (marked ∨
    impracticableToMarkLandCoveredByWater))

/-- M-13 s. 172. Features included by statute. -/
def historicalPetroleumOperatingLeaseIncludesFeature (withinPerimeter roadIslandWatercourseBedOrLakeBed
    : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (withinPerimeter ∧ roadIslandWatercourseBedOrLakeBed)

/-- M-13 s. 173. Twenty-year term. -/
def historicalPetroleumOperatingLeaseTerm (years : Nat) (verifiedHistoricalVersionApplies : Prop) : Prop
    :=
  verifiedHistoricalVersionApplies ∧ (years = 20)

/-- M-13 s. 174. Annual base rental in cents for whole hectares. -/
def historicalPetroleumOperatingLeaseRental (hectares cents : Nat) (verifiedHistoricalVersionApplies :
    Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (cents = 250 * hectares)

/-- M-13 s. 175. First-year commencement duty and extension. -/
def historicalPetroleumOperatingLeaseFirstYearDutyApplies (noPriorWellDrilledDuringExploration
    ministerExtendedDelay : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (noPriorWellDrilledDuringExploration ∧ ¬ ministerExtendedDelay)

/-- M-13 s. 176. Grouping authority, radius and area constraints. -/
def historicalPetroleumOperatingLeaseGroupingCore (hectares : Nat) (multipleLeases writtenApplication
    ministerWrittenAuthorization withinPrescribedTwentyKilometreRadius : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (multipleLeases ∧ writtenApplication ∧ ministerWrittenAuthorization
    ∧ withinPrescribedTwentyKilometreRadius ∧ hectares ≤ 4000)

/-- M-13 s. 177. Removal from group and twelve-month duty trigger. -/
def historicalPetroleumGroupedLeaseCommercialDiscoveryDuty (commercialDiscoveryOnGroupedLand : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (commercialDiscoveryOnGroupedLand)

/-- M-13 s. 178. Commencement and recognized practice duties. -/
def historicalPetroleumCommercialDiscoveryCommencementComplies (commercialDiscovery
    commencedExtractionImmediately compliesWithRecognizedPractice : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (commercialDiscovery → commencedExtractionImmediately ∧
    compliesWithRecognizedPractice)

/-- M-13 s. 179. Royalty rate bounds for nonexempt amounts. -/
def historicalPetroleumRoyaltyRateComplies (wholeBasisPoints : Nat) (coveredExtractedResource
    exemptUseOrFlaring : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (coveredExtractedResource ∧ ¬ exemptUseOrFlaring ∧ 500 ≤
    wholeBasisPoints ∧ wholeBasisPoints ≤ 1700)

/-- M-13 s. 180. Reporting and concurrent payment deadline. -/
def historicalPetroleumMonthlyRoyaltyReportingComplies (dayOfMonth : Nat) (sentToMinister
    precedingMonthVolumesAndValues reportedAtWellhead royaltiesPayablePaidWithReport : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (0 < dayOfMonth ∧ dayOfMonth ≤ 25 ∧ sentToMinister ∧
    precedingMonthVolumesAndValues ∧ reportedAtWellhead ∧ royaltiesPayablePaidWithReport)

end QuebecLaw.HistoricalMiningAct.Provisions121To180
