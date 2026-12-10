namespace QuebecLaw.Expropriation.Provisions127To188

/-- E-25 s. 127. Legal interest starts at injury for qualifying awards. -/
def expropriationDamagesInterestStartsAtInjury (injuryDate interestStartDate : Nat)
    (awardUnder122Through125 : Prop) : Prop :=
  awardUnder122Through125 ∧ interestStartDate = injuryDate

/-- E-25 s. 128. Selected cost types. -/
def expropriationProceedingCostType (serviceOrNotificationFees witnessIndemnityOrAllowance
    anotherListedLegalCost : Prop) : Prop :=
  serviceOrNotificationFees ∨ witnessIndemnityOrAllowance ∨ anotherListedLegalCost

/-- E-25 s. 129. Fee and time compensation triggers. -/
def expropriatorMustPayReasonableLegalCosts (partiesHeard successfulRightToExpropriateChallenge
    discontinuance expropriatorBadFaith : Prop) : Prop :=
  partiesHeard ∧ (successfulRightToExpropriateChallenge ∨ discontinuance ∨ expropriatorBadFaith)

/-- E-25 s. 130. Legal interest starts on decision date. -/
def expropriationLegalCostsInterestStart (awardDecisionDate : Nat) : Nat := awardDecisionDate

/-- E-25 s. 131. Thirty-day prior notice and distinct challenge deadline. -/
def expropriationCostsTaxationNoticeComplies (daysBeforeTaxation : Nat)
    (writtenNoticeToOtherPartyAndTribunal : Prop) : Prop :=
  30 ≤ daysBeforeTaxation ∧ writtenNoticeToOtherPartyAndTribunal

/-- E-25 s. 131. Contestation by application after taxation. -/
def expropriationCostsTaxationContestTimely (daysSinceTaxationDecision : Nat)
    (notifiedSecretaryAndOtherParty : Prop) : Prop :=
  daysSinceTaxationDecision ≤ 30 ∧ notifiedSecretaryAndOtherParty

/-- E-25 s. 132. Imports provisional execution rules from Code of Civil Procedure. -/
def homologatedCostsDecisionProvisionallyExecuted (costTaxationDecisionHomologated : Prop) : Prop :=
  costTaxationDecisionHomologated

/-- E-25 s. 133. Certified statement trigger. -/
def expropriationDepositCertifiedStatementRequired (indemnityDepositedInSuperiorCourt
    onBehalfOfExpropriatedParty : Prop) : Prop :=
  indemnityDepositedInSuperiorCourt ∧ onBehalfOfExpropriatedParty

/-- E-25 s. 134. Ordinary deadline and court extension. -/
def expropriationDistributionTimingComplies (completedAndSentDocumentsWithinThreeMonths
    completedAndSentWithinCourtExtension : Prop) : Prop :=
  completedAndSentDocumentsWithinThreeMonths ∨ completedAndSentWithinCourtExtension

/-- E-25 s. 135. Cancellation based on statutory certified statement. -/
def expropriationLandRegistrarCancellationRequired
    (certifiedStatementEstablishesConditionsForCancellation : Prop) : Prop :=
  certifiedStatementEstablishesConditionsForCancellation

/-- E-25 s. 136. Discharge and registration predicates. -/
def expropriationDepositsDischargeRegisteredClaims (immovableEncumbered
    allProvisionalIndemnitiesDeposited finalIndemnityDeposited receiptsRegistered : Prop) : Prop :=
  immovableEncumbered ∧ allProvisionalIndemnitiesDeposited ∧ finalIndemnityDeposited ∧ receiptsRegistered

/-- E-25 s. 137. Fallback procedure trigger. -/
def unableToPayLesseeIndemnityDepositAvailable (cannotPayLesseeOrOccupantInGoodFaith : Prop) : Prop :=
  cannotPayLesseeOrOccupantInGoodFaith

/-- E-25 s. 138. Disallows creditors' early repayment indemnity. -/
def creditorPaymentNotCompensablePrepayment (paidUnderActToExpropriatedPartysCreditor : Prop) : Prop :=
  paidUnderActToExpropriatedPartysCreditor

/-- E-25 s. 139. Transfer extinguishes effects. -/
def forfeitureOrResolutoryClauseEffectExtinguished (expropriatedRightTransferred : Prop) : Prop :=
  expropriatedRightTransferred

/-- E-25 s. 140. Identifies lots within reconveyance provision. -/
def agriculturalLotReconveyanceScope (lotAcquiredByExpropriation
    qualifyingAgriculturalZoneOrUseOrFormerStatus : Prop) : Prop :=
  lotAcquiredByExpropriation ∧ qualifyingAgriculturalZoneOrUseOrFormerStatus

/-- E-25 s. 141. Tribunal application and service. -/
def reconveyanceMarketValuationApplicationPermitted (disagreementOverMarketValue
    applicantAmongStatutoryParties applicationServedOnOtherParty : Prop) : Prop :=
  disagreementOverMarketValue ∧ applicantAmongStatutoryParties ∧ applicationServedOnOtherParty

/-- E-25 s. 141. Market value is determined at the date of the offer. -/
def reconveyanceMarketValueDate (offerDate : Nat) : Nat :=
  offerDate

/-- E-25 s. 142. Definition and exclusions. -/
def expropriationPreparatoryWorkPartApplies (workOnOrInAnothersImmovable
    collectsProjectDataForApprovalDesignOrConstruction specificStatutoryExclusion : Prop) : Prop :=
  workOnOrInAnothersImmovable ∧ collectsProjectDataForApprovalDesignOrConstruction ∧ ¬
    specificStatutoryExclusion

/-- E-25 s. 143. Authority without actual expropriation authorization. -/
def expropriationPreparatoryWorkAuthorized (statutoryPowerToExpropriate
    beneficiaryAuthorizedByPowerHolder samePurposes : Prop) : Prop :=
  (statutoryPowerToExpropriate ∨ beneficiaryAuthorizedByPowerHolder) ∧ samePurposes

/-- E-25 s. 144. Strict timing and forum. -/
def preparatoryWorkInjuryClaimTimely (withinSixMonthsOfLaterOfWorkAndRestorationCompletion
    filedAtAdministrativeTribunal : Prop) : Prop :=
  withinSixMonthsOfLaterOfWorkAndRestorationCompletion ∧ filedAtAdministrativeTribunal

/-- E-25 s. 145. Prohibition and repair exception. -/
def reserveConstructionRestrictionApplies (withinReserveTerm constructionImprovementOrAddition
    necessaryRepair : Prop) : Prop :=
  withinReserveTerm ∧ constructionImprovementOrAddition ∧ ¬ necessaryRepair

/-- E-25 s. 146. Same-purpose reserve authority and prerequisites. -/
def immovableReserveAuthorityCore (mayExpropriate immovableWithinAuthorizedExpropriationPurpose
    requiredPriorDecisionOrAuthorizationObtained : Prop) : Prop :=
  mayExpropriate ∧ immovableWithinAuthorizedExpropriationPurpose ∧
    requiredPriorDecisionOrAuthorizationObtained

/-- E-25 s. 147. Two-year repeat-reserve prohibition and invalidation exception. -/
def repeatReserveNotBarred (reserveEstablishedInPrecedingTwoYears priorReserveInvalidated : Prop) : Prop
    :=
  ¬ reserveEstablishedInPrecedingTwoYears ∨ priorReserveInvalidated

/-- E-25 s. 148. State-domain reservation prohibition. -/
def landStateDomainReserveBarApplies (immovableInDomainOfState : Prop) : Prop :=
  immovableInDomainOfState

/-- E-25 s. 149. Registration and attachments. -/
def reserveNoticeRegistrationCore (noticeRegistered hasDescription precisePurposes
    ministerialInformationText appropriateCadastralExtractOrSurveyPlan : Prop) : Prop :=
  noticeRegistered ∧ hasDescription ∧ precisePurposes ∧ ministerialInformationText ∧
    appropriateCadastralExtractOrSurveyPlan

/-- E-25 s. 150. Right-holder notice response. -/
def reserveRightHolderInformationTransmissionTimely (daysSinceNoticeService : Nat)
    (requiredLeasesAgreementsOrWrittenInfoTransmitted : Prop) : Prop :=
  daysSinceNoticeService ≤ 30 ∧ requiredLeasesAgreementsOrWrittenInfoTransmitted

/-- E-25 s. 151. Thirty days to serve relevant parties. -/
def reserveLesseeOccupantNoticeTimely (daysSinceInfoReceived : Nat) (servedOnLesseeAndOccupantInGoodFaith
    : Prop) : Prop :=
  daysSinceInfoReceived ≤ 30 ∧ servedOnLesseeAndOccupantInGoodFaith

/-- E-25 s. 152. Takes effect on registration, lasts four years and is separately opposable only on
    relevant service. -/
def reserveDurationYears : Nat := 4

/-- E-25 s. 152. Registration starts the reserve's effect. -/
def reserveEffectiveDate (registrationDate : Nat) : Nat :=
  registrationDate

/-- E-25 s. 152. Opposability to the qualifying immovable right holder. -/
def reserveOpposableToExistingRightHolder (noticeServedOnHolder : Prop) : Prop :=
  noticeServedOnHolder

/-- E-25 s. 152. Opposability to the qualifying lessee or occupant. -/
def reserveOpposableToCoveredOccupant (section151DocumentServed : Prop) : Prop :=
  section151DocumentServed

/-- E-25 s. 153. Request for continued activity. -/
def reserveExistingActivityWorksRequestAllowed (qualifyingRightHolderLesseeOrOccupant
    carriedOnActivityAtEstablishment seriousReasons workNecessaryToCarryOnActivity : Prop) : Prop :=
  qualifyingRightHolderLesseeOrOccupant ∧ carriedOnActivityAtEstablishment ∧ seriousReasons ∧
    workNecessaryToCarryOnActivity

/-- E-25 s. 154. Purpose-change authority. -/
def reservePurposeChangeAuthorized (personCanEstablishReserveForNewPurpose : Prop) : Prop :=
  personCanEstablishReserveForNewPurpose

/-- E-25 s. 155. Transfer for any purpose to eligible recipient. -/
def reserveBenefitTransferAuthorized (personEstablishingTransfers recipientHasCapacityToEstablish : Prop)
    : Prop :=
  personEstablishingTransfers ∧ recipientHasCapacityToEstablish

/-- E-25 s. 156. Adapted Title II and special notice particulars. -/
def reserveBenefitTransferProcedureComplies (followedTitleIIEstablishmentProcedure
    noticeHasStatutoryTransferParticulars : Prop) : Prop :=
  followedTitleIIEstablishmentProcedure ∧ noticeHasStatutoryTransferParticulars

/-- E-25 s. 157. Deemed status of transferee. -/
def reserveTransfereeDeemedEstablisher (transfereeOfReserveBenefit : Prop) : Prop :=
  transfereeOfReserveBenefit

/-- E-25 s. 158. Invalidity grounds subject to cured clerical error. -/
def reserveInvalidationGround (noEstablishmentPower establishmentProcedureNotComplied
    clericalErrorRemediedReasonForInvalidity : Prop) : Prop :=
  (noEstablishmentPower ∨ establishmentProcedureNotComplied) ∧ ¬ clericalErrorRemediedReasonForInvalidity

/-- E-25 s. 159. Adapted sections 17–21. -/
def reserveContestationUsesAdaptedProcedure (contestsReserveValidityOrSeeksCancellation : Prop) : Prop :=
  contestsReserveValidityOrSeeksCancellation

/-- E-25 s. 160. Whole or partial abandonment and thirty-day service. -/
def reserveAbandonmentProcedureComplies (daysSinceRegistration : Nat) (declarationRegistered
    servedOnAllCoveredRightHoldersLesseesAndOccupants : Prop) : Prop :=
  declarationRegistered ∧ daysSinceRegistration ≤ 30 ∧ servedOnAllCoveredRightHoldersLesseesAndOccupants

/-- E-25 s. 161. Earliest registered abandonment, registered expropriation or expiry of term. -/
def reserveExpiryDay (abandonmentRegistrationDay expropriationNoticeRegistrationDay : Option Nat)
    (termExpiryDay : Nat) : Nat := min termExpiryDay (min (abandonmentRegistrationDay.getD termExpiryDay)
    (expropriationNoticeRegistrationDay.getD termExpiryDay))

/-- E-25 s. 162. Cancellation on verified expiry. -/
def registrarMustCancelExpiredReserve (interestedPartyRequested verifiedExpiryAtTermEnd : Prop) : Prop :=
  interestedPartyRequested ∧ verifiedExpiryAtTermEnd

/-- E-25 s. 163. Two indemnity components. -/
def reserveBaseIndemnityComponents (injuries troubleNuisanceInconvenience : Nat) : Nat := injuries +
    troubleNuisanceInconvenience

/-- E-25 s. 164. Notice and plan filing within thirty days. -/
def reserveIndemnityDocumentFilingTimely (daysAfterNotifiedApplication : Nat) (noticeAndPlanFiled : Prop)
    : Prop :=
  daysAfterNotifiedApplication ≤ 30 ∧ noticeAndPlanFiled

/-- E-25 s. 165. Adapted evidence and procedure cross-references. -/
def reserveIndemnityAdaptedEvidenceProcedureApplies (applicationUnder163Para3 : Prop) : Prop :=
  applicationUnder163Para3

/-- E-25 s. 166. Includes underground infrastructure. -/
def undergroundFacilityInTunnelDefinition (undergroundInfrastructure : Prop) : Prop :=
  undergroundInfrastructure

/-- E-25 s. 167. Title trigger and depth threshold. -/
def undergroundVolumeOwnershipTransferApplies (upperConcreteWallDepthMetres : Nat)
    (coveredTransportTunnelWorkCommenced eligibleExpropriatingPartyOrBeneficiary : Prop) : Prop :=
  15 ≤ upperConcreteWallDepthMetres ∧ coveredTransportTunnelWorkCommenced ∧
    eligibleExpropriatingPartyOrBeneficiary

/-- E-25 s. 168. Injury indemnity and strict service and filing deadline. -/
def undergroundTransferIndemnityApplicationTimely (injuredHolderOfRight withinSixMonthsAfterService
    filedAtTribunal servedOnNewOwnerAndServitudeHolder : Prop) : Prop :=
  injuredHolderOfRight ∧ withinSixMonthsAfterService ∧ filedAtTribunal ∧
    servedOnNewOwnerAndServitudeHolder

/-- E-25 s. 169. Thirty-day filing and provisional plan condition. -/
def undergroundPlanFilingComplies (daysSinceApplicationServed : Nat) (planShowsHorizontalProjection
    provisionalPlan workIncompleteAtFiling : Prop) : Prop :=
  daysSinceApplicationServed ≤ 30 ∧ planShowsHorizontalProjection ∧ (provisionalPlan →
    workIncompleteAtFiling)

/-- E-25 s. 170. Award subjects where applicable. -/
def undergroundTransferAwardSubjects (injuryReparation troubleNuisanceInconvenience costs interest :
    Prop) : Prop :=
  injuryReparation ∨ troubleNuisanceInconvenience ∨ costs ∨ interest

/-- E-25 s. 171. Bar for acquisition and operation-of-law transfer unless expressly authorized. -/
def stateDomainExpropriationBarApplies (propertyInDomainOfState
    expressProvisionPermittingAcquisitionOrTransfer : Prop) : Prop :=
  propertyInDomainOfState ∧ ¬ expressProvisionPermittingAcquisitionOrTransfer

/-- E-25 s. 172. Civil Code description requirements. -/
def expropriationImmovableDescriptionComplies (descriptionFollowsCivilCode : Prop) : Prop :=
  descriptionFollowsCivilCode

/-- E-25 s. 173. Applies Code of Civil Procedure articles 109–138. -/
def civilProcedureNotificationRulesApply (notificationUnderAct notAlreadyGovernedByCivilProcedureCode :
    Prop) : Prop :=
  notificationUnderAct ∧ notAlreadyGovernedByCivilProcedureCode

/-- E-25 s. 174. Impossibility gate. -/
def strictExpropriationDeadlineExtensionAvailable (strictDeadline
    competentCourtOrTribunalConvincedEarlierActionImpossibleInFact : Prop) : Prop :=
  strictDeadline ∧ competentCourtOrTribunalConvincedEarlierActionImpossibleInFact

/-- E-25 s. 175. Information text publication medium. -/
def expropriationInformationTextPublicationComplies (publishedOnTransportMinistryWebsite : Prop) : Prop
    :=
  publishedOnTransportMinistryWebsite

/-- E-25 s. 176. Filing and notice. -/
def tribunalDecisionHomologationApplicationCore (partyFiles compliantCivilCodeReproduction
    filedInSuperiorCourtForDistrictOfImmovable priorNoticeServedOnParties : Prop) : Prop :=
  partyFiles ∧ compliantCivilCodeReproduction ∧ filedInSuperiorCourtForDistrictOfImmovable ∧
    priorNoticeServedOnParties

/-- E-25 s. 177. No appeal from homologation decision under Act. -/
def homologationDecisionAppealAvailable : Prop :=
  False

end QuebecLaw.Expropriation.Provisions127To188
