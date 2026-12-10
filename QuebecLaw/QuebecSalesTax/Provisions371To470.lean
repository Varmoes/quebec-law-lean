namespace QuebecLaw.QuebecSalesTax.Provisions371To470

/-- Verify the controlling legal edition, dates and historical or transitional applicability. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 138.2. Captures admission exemption, including hypothetical individual receipt. -/
def charityFundraisingAdmissionExempt (c : Context)
    (charity admissionToQualifyingFundraiser reasonableDonationPortion qualifyingReceiptCouldIssue : Prop)
    : Prop :=
  c.sectionApplies "138.2" ∧
    (charity ∧ admissionToQualifyingFundraiser ∧ reasonableDonationPortion ∧ qualifyingReceiptCouldIssue)

/-- Section 138.3. Captures sale and exclusions under paragraphs 1–4. -/
def charityFundraisingSaleExempt (c : Context)
    (charity saleOfMovableOrService fundraisingContext regularSuppliesOrEntitlement crossReferencedExclusion gamblingAdmission : Prop)
    : Prop :=
  c.sectionApplies "138.3" ∧
    (charity ∧ saleOfMovableOrService ∧ fundraisingContext ∧ ¬ regularSuppliesOrEntitlement ∧ ¬ crossReferencedExclusion ∧ ¬ gamblingAdmission)

/-- Section 138.4. Captures both supply directions. -/
def charityPreparedMealProgramSupplyExempt (c : Context)
    (foodOrBeverages qualifyingHomePreparedMealProgram suppliedByCharityToEligiblePerson suppliedToCharityForProgram : Prop)
    : Prop :=
  c.sectionApplies "138.4" ∧
    (foodOrBeverages ∧ qualifyingHomePreparedMealProgram ∧ (suppliedByCharityToEligiblePerson ∨ suppliedToCharityForProgram))

/-- Section 138.5. Captures substantially free supply and exclusions. -/
def charityMostlyFreeSupplyExempt (c : Context)
    (charity allOrSubstantiallyAllComparableSuppliesFree bloodOrDerivative businessParkingForConsideration : Prop)
    : Prop :=
  c.sectionApplies "138.5" ∧
    (charity ∧ allOrSubstantiallyAllComparableSuppliesFree ∧ ¬ bloodOrDerivative ∧ ¬ businessParkingForConsideration)

/-- Section 138.6. Captures no-tax direct-cost branch. -/
def charityDirectCostSaleExemptWithoutTax (c : Context)
    (charity qualifyingSale taxCharged usualTotalCharge couldReasonablyExceedDirectCost : Prop)
    (charge directCost : Nat)
    : Prop :=
  c.sectionApplies "138.6" ∧
    (charity ∧ qualifyingSale ∧ ¬ taxCharged ∧ usualTotalCharge ∧ charge ≤ directCost ∧ ¬ couldReasonablyExceedDirectCost)

/-- Section 138.6.1. Captures distinction between relief and fundraising. -/
def charityReliefSupplyExempt (c : Context)
    (charity foodBeverageOrShortTermAccommodation reliefOfPovertySufferingOrDistress fundraising : Prop)
    : Prop :=
  c.sectionApplies "138.6.1" ∧
    (charity ∧ foodBeverageOrShortTermAccommodation ∧ reliefOfPovertySufferingOrDistress ∧ ¬ fundraising)

/-- Section 138.7. Captures tax classification and venue restriction. -/
def charityVolunteerGamingAdmissionExempt (c : Context)
    (charity qualifyingGamingAdmission allOperationsByVolunteers bingoOrCasino premisesMainlyForGambling : Prop)
    : Prop :=
  c.sectionApplies "138.7" ∧
    (charity ∧ qualifyingGamingAdmission ∧ allOperationsByVolunteers ∧ (bingoOrCasino → ¬ premisesMainlyForGambling))

/-- Section 138.8. Captures gates including excluded uses and election. -/
def charityHospitalParkingExempt (c : Context)
    (charity nonSaleParkingSupply qualifyingReservedOrExpectedHospitalAccess excludedReservationConditionOrAgreement election272InEffect : Prop)
    : Prop :=
  c.sectionApplies "138.8" ∧
    (charity ∧ nonSaleParkingSupply ∧ qualifyingReservedOrExpectedHospitalAccess ∧ ¬ excludedReservationConditionOrAgreement ∧ ¬ election272InEffect)

/-- Section 139. Captures authorized-party definition. -/
def authorizedPartyDefinition (c : Context)
    (partyAssociationCandidateOrReferendumCommittee subjectToQuebecOrFederalElectionFinanceOrReferendumExpenseAct : Prop)
    : Prop :=
  c.sectionApplies "139" ∧
    (partyAssociationCandidateOrReferendumCommittee ∧ subjectToQuebecOrFederalElectionFinanceOrReferendumExpenseAct)

/-- Section 140.1. Captures ownership/control and budget plus governance routes. -/
def organizationOfMunicipalBody (c : Context)
    (substantiallyAllSharesOwned substantiallyAllAssetsOwnedOrControlledToVest budgetsSubjectToApproval appointsGoverningMajority : Prop)
    : Prop :=
  c.sectionApplies "140.1" ∧
    (substantiallyAllSharesOwned ∨ substantiallyAllAssetsOwnedOrControlledToVest ∨ (budgetsSubjectToApproval ∧ appointsGoverningMajority))

/-- Section 141. Captures default exemption. -/
def publicInstitutionMovableOrServiceExempt (c : Context)
    (publicInstitution movableOrService enumeratedException : Prop)
    : Prop :=
  c.sectionApplies "141" ∧
    (publicInstitution ∧ movableOrService ∧ ¬ enumeratedException)

/-- Section 143.1. Captures admission and donation receipt rule. -/
def institutionFundraisingAdmissionExempt (c : Context)
    (publicInstitution qualifyingFundraisingAdmission reasonableDonationPortion qualifyingReceiptCouldIssue : Prop)
    : Prop :=
  c.sectionApplies "143.1" ∧
    (publicInstitution ∧ qualifyingFundraisingAdmission ∧ reasonableDonationPortion ∧ qualifyingReceiptCouldIssue)

/-- Section 143.2. Captures transaction type and exceptions including §141 references. -/
def institutionFundraisingSaleExempt (c : Context)
    (publicInstitution saleOfMovableOrService fundraisingContext regularSuppliesOrEntitlement crossReferencedExclusion gamblingAdmission : Prop)
    : Prop :=
  c.sectionApplies "143.2" ∧
    (publicInstitution ∧ saleOfMovableOrService ∧ fundraisingContext ∧ ¬ regularSuppliesOrEntitlement ∧ ¬ crossReferencedExclusion ∧ ¬ gamblingAdmission)

/-- Section 144. Captures five-dollar per-item ceiling and statutory exceptions. -/
def publicSectorVolunteerSaleExempt (c : Context)
    (publicSectorBody corporealMovableSale businessSellsProperty allSellersVolunteer atEventWithTradeSellers excisable : Prop)
    (itemPriceCents : Nat)
    : Prop :=
  c.sectionApplies "144" ∧
    (publicSectorBody ∧ corporealMovableSale ∧ ¬ businessSellsProperty ∧ allSellersVolunteer ∧ ¬ atEventWithTradeSellers ∧ ¬ excisable ∧ itemPriceCents ≤ 500)

/-- Section 145. Captures public-sector admission tax classification. -/
def publicSectorVolunteerGamingAdmissionExempt (c : Context)
    (publicSectorBody qualifyingGamingAdmission allOperationsByVolunteers bingoOrCasino premisesMainlyForGambling : Prop)
    : Prop :=
  c.sectionApplies "145" ∧
    (publicSectorBody ∧ qualifyingGamingAdmission ∧ allOperationsByVolunteers ∧ (bingoOrCasino → ¬ premisesMainlyForGambling))

/-- Section 146. Captures non-admission right and prescribed exclusions. -/
def gameParticipationRightExempt (c : Context)
    (publicInstitutionOrNonProfit participationRightOtherThanAdmission prescribedPerson prescribedGame : Prop)
    : Prop :=
  c.sectionApplies "146" ∧
    (publicInstitutionOrNonProfit ∧ participationRightOtherThanAdmission ∧ ¬ prescribedPerson ∧ ¬ prescribedGame)

/-- Section 147. Captures both statutory categories. -/
def deemedGamingServiceExempt (c : Context)
    (deemedSupplyUnder60 publicInstitutionOrNonProfit prescribedPerson qualifyingPariMutuelHorseRaceBet : Prop)
    : Prop :=
  c.sectionApplies "147" ∧
    (deemedSupplyUnder60 ∧ ((publicInstitutionOrNonProfit ∧ ¬ prescribedPerson) ∨ qualifyingPariMutuelHorseRaceBet))

/-- Section 148. Captures common no-tax cases meeting both direct-cost tests. -/
def publicServiceDirectCostSaleExemptWithoutTax (c : Context)
    (publicServiceBodyOtherThanMunicipality qualifyingSale taxCharged usualTotalCharge totalDoesNotExceedDirectCost couldNotReasonablyExceedDirectCost : Prop)
    : Prop :=
  c.sectionApplies "148" ∧
    (publicServiceBodyOtherThanMunicipality ∧ qualifyingSale ∧ ¬ taxCharged ∧ usualTotalCharge ∧ totalDoesNotExceedDirectCost ∧ couldNotReasonablyExceedDirectCost)

/-- Section 151. Captures maximum one-dollar consideration for such admissions. -/
def lowCostAmusementAdmissionExempt (c : Context)
    (publicSectorBody amusementAdmission : Prop)
    (maximumConsiderationCents : Nat)
    : Prop :=
  c.sectionApplies "151" ∧
    (publicSectorBody ∧ amusementAdmission ∧ maximumConsiderationCents ≤ 100)

/-- Section 152. Captures substantially free supply and exceptions. -/
def publicSectorMostlyFreeSupplyExempt (c : Context)
    (publicSectorBody allOrSubstantiallyAllComparableSuppliesFree bloodOrDerivative businessParkingForConsideration : Prop)
    : Prop :=
  c.sectionApplies "152" ∧
    (publicSectorBody ∧ allOrSubstantiallyAllComparableSuppliesFree ∧ ¬ bloodOrDerivative ∧ ¬ businessParkingForConsideration)

/-- Section 153. Captures spectator-right exemption, remuneration and promotional restrictions. -/
def amateurSpectatorRightExempt (c : Context)
    (spectatorRight substantiallyAllNotPaidBeyondAllowedExceptions promotionFeaturesPaidParticipants competitiveCashPrizeWithProfessional : Prop)
    : Prop :=
  c.sectionApplies "153" ∧
    (spectatorRight ∧ substantiallyAllNotPaidBeyondAllowedExceptions ∧ ¬ promotionFeaturesPaidParticipants ∧ ¬ competitiveCashPrizeWithProfessional)

/-- Section 154. Captures membership program routes. -/
def supervisedProgrammeMembershipExempt (c : Context)
    (publicSectorBody operatedQualifyingSupervisedSeries mainlyChildren14OrUnder substantialOvernightSupervision mainlyUnderprivilegedOrDisabled : Prop)
    : Prop :=
  c.sectionApplies "154" ∧
    (publicSectorBody ∧ operatedQualifyingSupervisedSeries ∧ ((mainlyChildren14OrUnder ∧ ¬ substantialOvernightSupervision) ∨ mainlyUnderprivilegedOrDisabled))

/-- Section 155. Captures targeted camp benefit. -/
def recreationCampSupplyExempt (c : Context)
    (publicSectorBody campBoardAndLodgingOrRecreation qualifyingArrangementMainlyUnderprivilegedOrDisabled : Prop)
    : Prop :=
  c.sectionApplies "155" ∧
    (publicSectorBody ∧ campBoardAndLodgingOrRecreation ∧ qualifyingArrangementMainlyUnderprivilegedOrDisabled)

/-- Section 156. Captures relief supply distinct from fundraising. -/
def publicSectorReliefSupplyExempt (c : Context)
    (publicSectorBody foodBeverageOrShortTermAccommodation reliefOfPovertySufferingOrDistress fundraising : Prop)
    : Prop :=
  c.sectionApplies "156" ∧
    (publicSectorBody ∧ foodBeverageOrShortTermAccommodation ∧ reliefOfPovertySufferingOrDistress ∧ ¬ fundraising)

/-- Section 157. Captures both directions for public sector body program. -/
def publicSectorPreparedMealProgramExempt (c : Context)
    (foodOrBeverages qualifyingHomePreparedMealProgram suppliedByBodyToEligiblePerson suppliedToBodyForProgram : Prop)
    : Prop :=
  c.sectionApplies "157" ∧
    (foodOrBeverages ∧ qualifyingHomePreparedMealProgram ∧ (suppliedByBodyToEligiblePerson ∨ suppliedToBodyForProgram))

/-- Section 159. Captures default limited-benefit membership exemption. -/
def publicSectorMembershipExempt (c : Context)
    (publicSectorMembership excludedClubOrAuthorizedParty benefitOutsideEnumeratedList prescribedElectionMade : Prop)
    : Prop :=
  c.sectionApplies "159" ∧
    (publicSectorMembership ∧ ¬ excludedClubOrAuthorizedParty ∧ ¬ benefitOutsideEnumeratedList ∧ ¬ prescribedElectionMade)

/-- Section 159.1. Captures Québec election and same effective day. -/
def federalMembershipElectionDeemed (c : Context)
    (publicSectorBody federalScheduleVPartVISection17Election : Prop)
    (federalEffectiveDay quebecEffectiveDay : Nat)
    : Prop :=
  c.sectionApplies "159.1" ∧
    (publicSectorBody ∧ federalScheduleVPartVISection17Election ∧ federalEffectiveDay = quebecEffectiveDay)

/-- Section 160. Captures exemption and opt-out election. -/
def professionalStatusMembershipExempt (c : Context)
    (membershipRequiredToMaintainStatutoryStatus prescribedElectionMade : Prop)
    : Prop :=
  c.sectionApplies "160" ∧
    (membershipRequiredToMaintainStatutoryStatus ∧ ¬ prescribedElectionMade)

/-- Section 160.1. Captures membership exemption. -/
def authorizedPartyMembershipExempt (c : Context)
    (membershipInAuthorizedParty : Prop)
    : Prop :=
  c.sectionApplies "160.1" ∧
    (membershipInAuthorizedParty)

/-- Section 160.2. Captures contribution-related exemption. -/
def authorizedPartyContributionSupplyExempt (c : Context)
    (authorizedParty partOfConsiderationReasonablyContribution payerCanClaimFederalOrQuebecCreditOrDeduction : Prop)
    : Prop :=
  c.sectionApplies "160.2" ∧
    (authorizedParty ∧ partOfConsiderationReasonablyContribution ∧ payerCanClaimFederalOrQuebecCreditOrDeduction)

/-- Section 161. Captures public library borrowing exemption. -/
def publicLibraryBorrowingRightExempt (c : Context)
    (publicSectorBody rightConfersPublicLibraryBorrowingPrivileges : Prop)
    : Prop :=
  c.sectionApplies "161" ∧
    (publicSectorBody ∧ rightConfersPublicLibraryBorrowingPrivileges)

/-- Section 162. Captures supplier and enumerated-supply gateway. -/
def publicAuthorityListedSupplyExempt (c : Context)
    (supplierGovernmentMunicipalityOrEstablishedBody supplyWithinEnumeratedClasses section163Override : Prop)
    : Prop :=
  c.sectionApplies "162" ∧
    (supplierGovernmentMunicipalityOrEstablishedBody ∧ supplyWithinEnumeratedClasses ∧ ¬ section163Override)

/-- Section 162.1. Captures tax classification of contracted emergency call service. -/
def emergencyCallProcessingExempt (c : Context)
    (recipientGovernmentMunicipalityOrEstablishedBody receivesAndProcessesCallsThrough911Centre : Prop)
    : Prop :=
  c.sectionApplies "162.1" ∧
    (recipientGovernmentMunicipalityOrEstablishedBody ∧ receivesAndProcessesCallsThrough911Centre)

/-- Section 163. Captures one override of §162. -/
def consumerHuntingOrFishingRightExcluded (c : Context)
    (rightToHuntOrFish suppliedToConsumer : Prop)
    : Prop :=
  c.sectionApplies "163" ∧
    (rightToHuntOrFish ∧ suppliedToConsumer)

/-- Section 164. Captures compulsory services and testing/inspection exception. -/
def mandatoryMunicipalServiceExempt (c : Context)
    (governmentOrMunicipalSupplier serviceToOwnersOrOccupantsInRegion noOptionToRefuse failureToComplyWithLaw standardsOrSuitabilityInspection : Prop)
    : Prop :=
  c.sectionApplies "164" ∧
    (governmentOrMunicipalSupplier ∧ serviceToOwnersOrOccupantsInRegion ∧ (noOptionToRefuse ∨ failureToComplyWithLaw) ∧ ¬ standardsOrSuitabilityInspection)

/-- Section 164.1. Captures named municipal works classes. -/
def enumeratedMunicipalWorksExempt (c : Context)
    (municipalityOrMunicipallyEstablishedBody enumeratedService : Prop)
    : Prop :=
  c.sectionApplies "164.1" ∧
    (municipalityOrMunicipallyEstablishedBody ∧ enumeratedService)

/-- Section 165. Captures operator and service routes. -/
def waterOrDrainageSystemServiceExempt (c : Context)
    (municipality designatedMunicipalOperator installingRepairingMaintainingOrInterruptingCoveredSystem : Prop)
    : Prop :=
  c.sectionApplies "165" ∧
    ((municipality ∨ designatedMunicipalOperator) ∧ installingRepairingMaintainingOrInterruptingCoveredSystem)

/-- Section 166. Captures water exemption and exceptions. -/
def unbottledWaterExempt (c : Context)
    (unbottledWater nonGovernmentSupplier designatedGovernment zeroRated singleServingToConsumerFromMachineOrEstablishment : Prop)
    : Prop :=
  c.sectionApplies "166" ∧
    (unbottledWater ∧ (nonGovernmentSupplier ∨ designatedGovernment) ∧ ¬ zeroRated ∧ ¬ singleServingToConsumerFromMachineOrEstablishment)

/-- Section 167. Captures ordinary transit exemption and authority exception. -/
def publicTransitSupplyExempt (c : Context)
    (coveredTransitServiceOrExclusiveRight suppliedToTransitAuthority : Prop)
    : Prop :=
  c.sectionApplies "167" ∧
    (coveredTransitServiceOrExclusiveRight ∧ ¬ suppliedToTransitAuthority)

/-- Section 167.1. Captures ticket-media and both authority routes. -/
def interAuthorityTransitRightExempt (c : Context)
    (supplyToTransitAuthority exclusiveQualifyingRight qualifyingTicketPassVoucherOrEquivalent anotherAuthorityOrDesignatedService acquiredOnlyForResupply ownService previouslySuppliedByThatAuthority : Prop)
    : Prop :=
  c.sectionApplies "167.1" ∧
    (supplyToTransitAuthority ∧ exclusiveQualifyingRight ∧ qualifyingTicketPassVoucherOrEquivalent ∧ ((anotherAuthorityOrDesignatedService ∧ acquiredOnlyForResupply) ∨ (ownService ∧ previouslySuppliedByThatAuthority)))

/-- Section 168. Captures default and exceptions. -/
def publicServiceImmovableSupplyExempt (c : Context)
    (publicServiceBody immovable financialInstitutionMunicipalityOrGovernment enumeratedException : Prop)
    : Prop :=
  c.sectionApplies "168" ∧
    (publicServiceBody ∧ immovable ∧ ¬ financialInstitutionMunicipalityOrGovernment ∧ ¬ enumeratedException)

/-- Section 168.1. Captures non-sale hospital parking gates. -/
def publicSectorHospitalParkingExempt (c : Context)
    (publicSectorBody nonSaleParkingSupply qualifyingReservedOrExpectedHospitalAccess excludedReservationConditionOrAgreement election272InEffect : Prop)
    : Prop :=
  c.sectionApplies "168.1" ∧
    (publicSectorBody ∧ nonSaleParkingSupply ∧ qualifyingReservedOrExpectedHospitalAccess ∧ ¬ excludedReservationConditionOrAgreement ∧ ¬ election272InEffect)

/-- Section 169. Captures supplies in either direction between qualifying parties. -/
def organizedLabourBodySupplyExempt (c : Context)
    (organizedLabourNonprofit affiliatedOrMemberUnionAssociationOrBody otherOrganizedLabourNonprofit supplyBetweenQualifiedParties : Prop)
    : Prop :=
  c.sectionApplies "169" ∧
    (organizedLabourNonprofit ∧ (affiliatedOrMemberUnionAssociationOrBody ∨ otherOrganizedLabourNonprofit) ∧ supplyBetweenQualifiedParties)

/-- Section 169.1. Captures eligible goods and suppliers. -/
def commemorativePoppyOrWreathSupplyExempt (c : Context)
    (poppyOrWreath ministerInShelteredWorkshop royalCanadianLegionCommandOrBranch : Prop)
    : Prop :=
  c.sectionApplies "169.1" ∧
    (poppyOrWreath ∧ (ministerInShelteredWorkshop ∨ royalCanadianLegionCommandOrBranch))

/-- Section 169.2. Captures exemption and public utility/designated activity restrictions. -/
def municipalRelatedBodiesSupplyExempt (c : Context)
    (enumeratedRelationship coveredUtilitySupply activityRestrictionBreached : Prop)
    : Prop :=
  c.sectionApplies "169.2" ∧
    (enumeratedRelationship ∧ ¬ coveredUtilitySupply ∧ ¬ activityRestrictionBreached)

/-- Section 169.3. Distinguishes exemption from zero-rating. -/
def financialServiceExempt (c : Context)
    (financialService zeroRatedUnderDivisionVII_2 : Prop)
    : Prop :=
  c.sectionApplies "169.3" ∧
    (financialService ∧ ¬ zeroRatedUnderDivisionVII_2)

/-- Section 169.4. Captures deemed service exemption. -/
def deemedFinancialServiceExempt (c : Context)
    (supplyDeemedFinancialServiceUnder297_0_2_1 : Prop)
    : Prop :=
  c.sectionApplies "169.4" ∧
    (supplyDeemedFinancialServiceUnder297_0_2_1)

/-- Section 170. Captures ferry exemption subject to zero-rating. -/
def roadConnectionFerryExempt (c : Context)
    (watercraftFerry primaryPurposeTransportVehiclesAndPassengersBetweenRoadSegments zeroRated : Prop)
    : Prop :=
  c.sectionApplies "170" ∧
    (watercraftFerry ∧ primaryPurposeTransportVehiclesAndPassengersBetweenRoadSegments ∧ ¬ zeroRated)

/-- Section 171. Captures toll right exemption. -/
def roadOrBridgeTollRightExempt (c : Context)
    (rightToUseRoadOrBridge tollCharged : Prop)
    : Prop :=
  c.sectionApplies "171" ∧
    (rightToUseRoadOrBridge ∧ tollCharged)

/-- Section 172. Captures exemption and consideration deeming. -/
def qualifyingLabourDuesDeemedExemptSupply (c : Context)
    (listedMembershipDue qualifyingCollectiveAgreementWithheldDue requiredParityOrAdvisoryCommitteeDue : Prop)
    : Prop :=
  c.sectionApplies "172" ∧
    (listedMembershipDue ∨ qualifyingCollectiveAgreementWithheldDue ∨ requiredParityOrAdvisoryCommitteeDue)

/-- Section 172.1. Captures deemed exempt supply and consideration of levy. -/
def regulatoryCostRecoveryDeemedExemptSupply (c : Context)
    (governmentMunicipalityOrEstablishedBody collectedFromHolderOrApplicant requiredSection162Paragraph3Right costRecoveryRelatedProgram nonpaymentAffectsRight : Prop)
    : Prop :=
  c.sectionApplies "172.1" ∧
    (governmentMunicipalityOrEstablishedBody ∧ collectedFromHolderOrApplicant ∧ requiredSection162Paragraph3Right ∧ costRecoveryRelatedProgram ∧ nonpaymentAffectsRight)

/-- Section 173. Captures definition. -/
def prescriptionDefined (c : Context)
    (writtenOrVerbalOrder toPharmacist byPractitionerOrAuthorizedIndividual statedDrugAmountForNamedPerson : Prop)
    : Prop :=
  c.sectionApplies "173" ∧
    (writtenOrVerbalOrder ∧ toPharmacist ∧ byPractitionerOrAuthorizedIndividual ∧ statedDrugAmountForNamedPerson)

/-- Section 174. Captures one statutory category. -/
def listedDrugSupplyZeroRated (c : Context)
    (includedInParagraph1 afterListedExclusions agriculturalOrVeterinaryUseOnly : Prop)
    : Prop :=
  c.sectionApplies "174" ∧
    (includedInParagraph1 ∧ afterListedExclusions ∧ ¬ agriculturalOrVeterinaryUseOnly)

/-- Section 175. Captures practitioner classes including podiatrist limitation. -/
def specifiedProfessionalQualified (c : Context)
    (physicianPhysiotherapistOccupationalTherapistOrNurse podiatrist section176_22_23_1Or34 : Prop)
    : Prop :=
  c.sectionApplies "175" ∧
    (physicianPhysiotherapistOccupationalTherapistOrNurse ∨ (podiatrist ∧ section176_22_23_1Or34))

/-- Section 175.1. Captures exclusion and express exception. -/
def nonHumanUseSupplyExcludedFromMedicalDevicesDivision (c : Context)
    (propertyNotDesignedForHumanUseOrDisabilityAssistance section176Paragraph32 : Prop)
    : Prop :=
  c.sectionApplies "175.1" ∧
    (propertyNotDesignedForHumanUseOrDisabilityAssistance ∧ ¬ section176Paragraph32)

/-- Section 175.2. Captures direct and associated supply categories. -/
def cosmeticSupplyExcludedFromMedicalDevicesDivision (c : Context)
    (cosmeticServiceSupply associatedSupply notMedicalOrReconstructive : Prop)
    : Prop :=
  c.sectionApplies "175.2" ∧
    (cosmeticServiceSupply ∨ (associatedSupply ∧ notMedicalOrReconstructive))

/-- Section 176. Captures paragraph 3. -/
def hospitalBedSupplyZeroRated (c : Context)
    (hospitalBed hospitalInstitutionOperator writtenOrderBySpecifiedProfessional forNamedIncapacitatedPerson : Prop)
    : Prop :=
  c.sectionApplies "176" ∧
    (hospitalBed ∧ (hospitalInstitutionOperator ∨ (writtenOrderBySpecifiedProfessional ∧ forNamedIncapacitatedPerson)))

/-- Section 177. Captures basic grocery default. -/
def humanFoodOrDrinkZeroRated (c : Context)
    (humanFoodBeverageOrIngredient excludedItem : Prop)
    : Prop :=
  c.sectionApplies "177" ∧
    (humanFoodBeverageOrIngredient ∧ ¬ excludedItem)

/-- Section 177.1. Captures consumer dispensed water rule. -/
def unbottledWaterConsumerSupplyZeroRated (c : Context)
    (unbottledWaterForHumanConsumption suppliedToConsumer exceedsSingleServing suppliedThroughMachineOrAtPermanentEstablishment : Prop)
    : Prop :=
  c.sectionApplies "177.1" ∧
    (unbottledWaterForHumanConsumption ∧ suppliedToConsumer ∧ exceedsSingleServing ∧ suppliedThroughMachineOrAtPermanentEstablishment)

/-- Section 178. Captures paragraph 1; other agriculture and fishery supply classes remain open. -/
def farmLivestockSupplyZeroRated (c : Context)
    (beesNonRabbitLivestockOrPoultry ordinarilyUsedAsOrToProduceHumanFoodOrToProduceWool : Prop)
    : Prop :=
  c.sectionApplies "178" ∧
    (beesNonRabbitLivestockOrPoultry ∧ ordinarilyUsedAsOrToProduceHumanFoodOrToProduceWool)

/-- Section 179. Captures shipment, proof, prior use/processing and registration gates. -/
def recipientShipmentZeroRated (c : Context)
    (corporealMovable nonExcisable nonConsumer intendsOutsideQuebec qualifyingTimelyShipment notAcquiredForPriorQuebecUseOrSupply noDisqualifyingProcessing supplierMaintainsSatisfactoryEvidence continuousTransmissionByConduit recipientNotRegistered : Prop)
    : Prop :=
  c.sectionApplies "179" ∧
    (corporealMovable ∧ nonExcisable ∧ nonConsumer ∧ intendsOutsideQuebec ∧ qualifyingTimelyShipment ∧ notAcquiredForPriorQuebecUseOrSupply ∧ noDisqualifyingProcessing ∧ supplierMaintainsSatisfactoryEvidence ∧ (continuousTransmissionByConduit → recipientNotRegistered))

/-- Section 179.1. Captures certificate and good-faith reliance gateway. -/
def shippingCertificateSaleZeroRated (c : Context)
    (qualifyingSale registeredNonConsumer certificateAndNumberExpiryDisclosed validAuthorizationAndShipment supplierNeitherKnewNorShouldHaveKnownFailure : Prop)
    : Prop :=
  c.sectionApplies "179.1" ∧
    (qualifyingSale ∧ registeredNonConsumer ∧ certificateAndNumberExpiryDisclosed ∧ (validAuthorizationAndShipment ∨ supplierNeitherKnewNorShouldHaveKnownFailure))

/-- Section 179.2. Captures aggregate $1,000 threshold. -/
def distributionCentreCertificateInvoiceThreshold (c : Context)
    (certifiedRegisteredRecipient qualifyingTransactionInSingleInvoiceOrAgreement : Prop)
    (aggregateConsiderationCents : Nat)
    : Prop :=
  c.sectionApplies "179.2" ∧
    (certifiedRegisteredRecipient ∧ qualifyingTransactionInSingleInvoiceOrAgreement ∧ 100000 ≤ aggregateConsiderationCents)

/-- Section 180. Captures qualifying acquisition and immovable sale exclusion. -/
def nonresidentTransportRelatedSupplyZeroRated (c : Context)
    (nonresident unregisteredAtSupply immovableSale qualifyingTransportOrGovernmentOperationOrSpecialShipUse : Prop)
    : Prop :=
  c.sectionApplies "180" ∧
    (nonresident ∧ unregisteredAtSupply ∧ ¬ immovableSale ∧ qualifyingTransportOrGovernmentOperationOrSpecialShipUse)

/-- Section 180.1. Captures fuel supply for listed carrier activity. -/
def registeredCarrierFuelZeroRated (c : Context)
    (registeredAtSupply fuel acquiredForQualifyingCarrierBusiness : Prop)
    : Prop :=
  c.sectionApplies "180.1" ∧
    (registeredAtSupply ∧ fuel ∧ acquiredForQualifyingCarrierBusiness)

/-- Section 180.3. Captures air navigation service and carrier use. -/
def registeredCarrierNavigationServiceZeroRated (c : Context)
    (registeredAtSupply statutoryAirNavigationService acquiredForQualifyingAirCarrierBusiness : Prop)
    : Prop :=
  c.sectionApplies "180.3" ∧
    (registeredAtSupply ∧ statutoryAirNavigationService ∧ acquiredForQualifyingAirCarrierBusiness)

/-- Section 181. Captures tax classification of verified excise export. -/
def dutyFreeExcisableExportZeroRated (c : Context)
    (excisableGood recipientExportsWithoutDutyUnderFederalExciseLaw : Prop)
    : Prop :=
  c.sectionApplies "181" ∧
    (excisableGood ∧ recipientExportsWithoutDutyUnderFederalExciseLaw)

/-- Section 182. Captures two return routes; includes qualifying property supplied with service. -/
def temporarilyImportedPropertyServiceZeroRated (c : Context)
    (nonTransportService temporaryEntrySolelyForService usuallyOutsideCanada promptlyReexportedOutsideCanada usuallyElsewhereInCanada promptlyReturnedElsewhereInCanada  federallyRegistered : Prop)
    : Prop :=
  c.sectionApplies "182" ∧
    (nonTransportService ∧ temporaryEntrySolelyForService ∧ ((usuallyOutsideCanada ∧ promptlyReexportedOutsideCanada) ∨ (usuallyElsewhereInCanada ∧ promptlyReturnedElsewhereInCanada ∧ federallyRegistered)))

/-- Section 183. Captures both live underlying-supply routes. -/
def nonresidentMandataryServiceZeroRated (c : Context)
    (quebecNonresident mandataryOrQualifyingOrderService referencedSupplyInDivisionOrOutsideQuebec : Prop)
    : Prop :=
  c.sectionApplies "183" ∧
    (quebecNonresident ∧ mandataryOrQualifyingOrderService ∧ referencedSupplyInDivisionOrOutsideQuebec)

/-- Section 184. Captures transport repair tax classification. -/
def nonresidentConveyanceRepairZeroRated (c : Context)
    (recipientNonresident emergencyRepairOrConjunctProperty conveyanceOrContainerUsedOrTransportedBySupplierInTransportBusiness : Prop)
    : Prop :=
  c.sectionApplies "184" ∧
    (recipientNonresident ∧ emergencyRepairOrConjunctProperty ∧ conveyanceOrContainerUsedOrTransportedBySupplierInTransportBusiness)

/-- Section 184.1. Captures railway repair tax classification. -/
def nonresidentRailRepairZeroRated (c : Context)
    (nonresidentUnregistered emergencyRepairOrConjunctProperty railwayRollingStockInTransportBusiness : Prop)
    : Prop :=
  c.sectionApplies "184.1" ∧
    (nonresidentUnregistered ∧ emergencyRepairOrConjunctProperty ∧ railwayRollingStockInTransportBusiness)

/-- Section 184.2. Captures both size minima and federal/Québec transportation routes. -/
def nonresidentContainerServiceZeroRated (c : Context)
    (nonresidentUnregistered emergencyRepairStorageOrConjunctProperty emptyCargoContainer meetsFederalReferenceOrAdaptedRoute : Prop)
    (lengthCentimetres capacityCubicCentimetres : Nat)
    : Prop :=
  c.sectionApplies "184.2" ∧
    (nonresidentUnregistered ∧ emergencyRepairStorageOrConjunctProperty ∧ emptyCargoContainer ∧ meetsFederalReferenceOrAdaptedRoute ∧ 610 ≤ lengthCentimetres ∧ 14000000 ≤ capacityCubicCentimetres)

/-- Section 184.3. Captures zero-rating legal gateway. -/
def preciousMetalRefiningTaxTreatment (c : Context)
    (nonresidentUnregistered refiningToProducePreciousMetal qualifyingServiceWithRefining : Prop)
    : Prop :=
  c.sectionApplies "184.3" ∧
    (nonresidentUnregistered ∧ (refiningToProducePreciousMetal ∨ qualifyingServiceWithRefining))

/-- Section 185. Captures default subject to customer contact/presence and other listed exceptions. -/
def nonresidentServiceZeroRated (c : Context)
    (nonresident suppliedService enumeratedException : Prop)
    : Prop :=
  c.sectionApplies "185" ∧
    (nonresident ∧ suppliedService ∧ ¬ enumeratedException)

/-- Section 186. Captures advertising exception with performance-time registration condition. -/
def nonresidentAdvertisingZeroRated (c : Context)
    (nonresident advertisingService unregisteredWhenPerformed : Prop)
    : Prop :=
  c.sectionApplies "186" ∧
    (nonresident ∧ advertisingService ∧ unregisteredWhenPerformed)

/-- Section 187. Captures purpose-specific service. -/
def nonresidentSettlementAdviceZeroRated (c : Context)
    (nonresident advisoryConsultingOrResearch intendedToAssistResidenceOrQuebecBusiness : Prop)
    : Prop :=
  c.sectionApplies "187" ∧
    (nonresident ∧ advisoryConsultingOrResearch ∧ intendedToAssistResidenceOrQuebecBusiness)

/-- Section 188. Captures intellectual property and licences. -/
def nonresidentIntellectualPropertySupplyZeroRated (c : Context)
    (nonresident unregisteredAtSupply intellectualPropertyOrUsageRight : Prop)
    : Prop :=
  c.sectionApplies "188" ∧
    (nonresident ∧ unregisteredAtSupply ∧ intellectualPropertyOrUsageRight)

/-- Section 188.1. Captures nonresident intangible route. -/
def nonresidentIntangibleSupplyZeroRated (c : Context)
    (nonresident unregisteredAtSupply incorporealMovable individualInQuebec territorialOrOtherException : Prop)
    : Prop :=
  c.sectionApplies "188.1" ∧
    (nonresident ∧ unregisteredAtSupply ∧ incorporealMovable ∧ ¬ individualInQuebec ∧ ¬ territorialOrOtherException)

/-- Section 189. Captures retail export eligibility. -/
def dutyFreeRetailExportZeroRated (c : Context)
    (corporealMovable licensedDutyFreeOperator suppliedAtShopToIndividual forExportByThatIndividual : Prop)
    : Prop :=
  c.sectionApplies "189" ∧
    (corporealMovable ∧ licensedDutyFreeOperator ∧ suppliedAtShopToIndividual ∧ forExportByThatIndividual)

/-- Section 189.1. Captures qualifying inventory and licence disclosure. -/
def dutyFreeShopInventorySaleZeroRated (c : Context)
    (corporealMovableSale buyerLicensedDutyFreeOperator inventoryForShopSaleToIndividualForExport suppliedLicenceNumber : Prop)
    : Prop :=
  c.sectionApplies "189.1" ∧
    (corporealMovableSale ∧ buyerLicensedDutyFreeOperator ∧ inventoryForShopSaleToIndividualForExport ∧ suppliedLicenceNumber)

/-- Section 190. Captures three supplier shipment routes. -/
def supplierShipmentZeroRated (c : Context)
    (corporealMovable excludedConduitCommodity specifiedOutOfQuebecContractDestination qualifiedCarrierOrConsigneeRoute sentMailOrCourierOutsideQuebec : Prop)
    : Prop :=
  c.sectionApplies "190" ∧
    (corporealMovable ∧ ¬ excludedConduitCommodity ∧ (specifiedOutOfQuebecContractDestination ∨ qualifiedCarrierOrConsigneeRoute ∨ sentMailOrCourierOutsideQuebec))

/-- Section 191. Captures warranty fulfillment and §327.1 deeming routes. -/
def nonresidentWarrantySupplyZeroRated (c : Context)
    (nonresidentUnregistered qualifyingPropertyOrServiceForWarranty movablePropertyDeemedAfterWarrantyTransfer : Prop)
    : Prop :=
  c.sectionApplies "191" ∧
    (nonresidentUnregistered ∧ (qualifyingPropertyOrServiceForWarranty ∨ movablePropertyDeemedAfterWarrantyTransfer))

/-- Section 191.1. Captures fixture classification. -/
def fixtureDefinitionFor191_2 (c : Context)
    (deviceHoldsGoodsInProcessDuringWork speciallyGuidesTools : Prop)
    : Prop :=
  c.sectionApplies "191.1" ∧
    (deviceHoldsGoodsInProcessDuringWork ∧ ¬ speciallyGuidesTools)

/-- Section 191.2. Captures classification and direct manufacturing purpose. -/
def nonresidentManufacturingToolSupplyZeroRated (c : Context)
    (nonresidentUnregisteredAtSupply fixtureJigDieMouldToolOrInterest directUseInMakingCorporealMovablesForRecipient : Prop)
    : Prop :=
  c.sectionApplies "191.2" ∧
    (nonresidentUnregisteredAtSupply ∧ fixtureJigDieMouldToolOrInterest ∧ directUseInMakingCorporealMovablesForRecipient)

/-- Section 191.3. Captures tax conditions only. -/
def naturalGasRecipientShipmentZeroRated (c : Context)
    (naturalGas unregisteredRecipient intendsOutsideQuebecPipeline timelyShipment allowablePriorUseOrSupply allowableProcessing keepsSatisfactoryEvidence : Prop)
    : Prop :=
  c.sectionApplies "191.3" ∧
    (naturalGas ∧ unregisteredRecipient ∧ intendsOutsideQuebecPipeline ∧ timelyShipment ∧ allowablePriorUseOrSupply ∧ allowableProcessing ∧ keepsSatisfactoryEvidence)

/-- Section 191.3.1. Captures paragraph 2 services. -/
def commodityExchangeServiceZeroRated (c : Context)
    (serviceByRegistrantToFirstBuyer arrangesOrEffectsQualifyingExchange firstBuyerNonresident : Prop)
    : Prop :=
  c.sectionApplies "191.3.1" ∧
    (serviceByRegistrantToFirstBuyer ∧ arrangesOrEffectsQualifyingExchange ∧ firstBuyerNonresident)

/-- Section 191.3.2. Captures declaration and good-faith reliance gateway. -/
def declaredCommoditySupplyZeroRated (c : Context)
    (continuousTransmissionCommodity recipientRegistered qualifyingWrittenDeclaration subsequentlyShipsOrSuppliesAsDeclared supplierNeitherKnewNorShouldHaveKnownFailure : Prop)
    : Prop :=
  c.sectionApplies "191.3.2" ∧
    (continuousTransmissionCommodity ∧ recipientRegistered ∧ qualifyingWrittenDeclaration ∧ (subsequentlyShipsOrSuppliesAsDeclared ∨ supplierNeitherKnewNorShouldHaveKnownFailure))

/-- Section 191.3.3. Captures tax treatment and licence/knowledge gates. -/
def nonresidentGasStorageServiceZeroRated (c : Context)
    (nonresidentUnregistered qualifyingGasStorageOrSurplusService gasReturnedForShipmentOutsideQuebec exportsOutsideCanada requiredExportLicenceOrOrderHeld supplierNoActualOrConstructiveKnowledgeOfDisqualification : Prop)
    : Prop :=
  c.sectionApplies "191.3.3" ∧
    (nonresidentUnregistered ∧ qualifyingGasStorageOrSurplusService ∧ gasReturnedForShipmentOutsideQuebec ∧ (exportsOutsideCanada → requiredExportLicenceOrOrderHeld) ∧ supplierNoActualOrConstructiveKnowledgeOfDisqualification)

/-- Section 191.3.4. Captures legal gates for zero-rating. -/
def nonresidentElectricityDeferralServiceZeroRated (c : Context)
    (nonresidentUnregistered qualifyingSurplusOrDeferredDelivery shippedOutsideQuebecTimelyInPermittedStateAndMeasure exportsOutsideCanada satisfiesExportAuthorization : Prop)
    : Prop :=
  c.sectionApplies "191.3.4" ∧
    (nonresidentUnregistered ∧ qualifyingSurplusOrDeferredDelivery ∧ shippedOutsideQuebecTimelyInPermittedStateAndMeasure ∧ (exportsOutsideCanada → satisfiesExportAuthorization))

/-- Section 191.4. Captures qualifying financial assets and recipient. -/
def nonresidentCustodialSupplyZeroRated (c : Context)
    (nonresident custodialOrNomineeService ownSecuritiesOrPreciousMetals : Prop)
    : Prop :=
  c.sectionApplies "191.4" ∧
    (nonresident ∧ custodialOrNomineeService ∧ ownSecuritiesOrPreciousMetals)

/-- Section 191.5. Captures purchaser and student residency plus credential nature. -/
def nonresidentVocationalEducationSupplyZeroRated (c : Context)
    (nonindividualNonresidentUnregistered recipientOfInstructionOrExamNonresident leadsToCredentialOfTradeOrVocationCompetence : Prop)
    : Prop :=
  c.sectionApplies "191.5" ∧
    (nonindividualNonresidentUnregistered ∧ recipientOfInstructionOrExamNonresident ∧ leadsToCredentialOfTradeOrVocationCompetence)

/-- Section 191.6. Captures disposal tax classification. -/
def nonresidentDisposalServiceZeroRated (c : Context)
    (nonresidentUnregistered serviceDestroysOrDiscardsCorporealMovable : Prop)
    : Prop :=
  c.sectionApplies "191.6" ∧
    (nonresidentUnregistered ∧ serviceDestroysOrDiscardsCorporealMovable)

/-- Section 191.7. Captures service and shipment purpose. -/
def nonresidentExportDismantlingZeroRated (c : Context)
    (nonresidentUnregistered dismantlingService purposeShipPropertyOutsideQuebec : Prop)
    : Prop :=
  c.sectionApplies "191.7" ∧
    (nonresidentUnregistered ∧ dismantlingService ∧ purposeShipPropertyOutsideQuebec)

end QuebecLaw.QuebecSalesTax.Provisions371To470
