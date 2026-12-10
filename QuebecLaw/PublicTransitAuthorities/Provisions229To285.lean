namespace QuebecLaw.PublicTransitAuthorities.Provisions229To285

/-- S-30.01, s. 160: Montréal operator may furnish covered subway goods and services for remuneration. -/
def MontrealTransitPaidSubwayGoodsAndServicesAuthority (goodsOrServicesForCoveredSubwayPurposes forRemuneration : Prop) : Prop :=
  goodsOrServicesForCoveredSubwayPurposes ∧ forRemuneration

/-- S-30.01, s. 161: Regional transport authority authorization for Montréal external bus service. -/
def MontrealTransitExternalBusOperationAuthorized (partOfPublicBusEnterprise outsideOrdinaryJurisdiction metropolitanAuthorityAuthorized : Prop) : Prop :=
  partOfPublicBusEnterprise ∧ outsideOrdinaryJurisdiction ∧ metropolitanAuthorityAuthorized

/-- S-30.01, s. 162: Metropolitan authority receives contribution in place of Montréal operator. -/
def MontrealTransitMotoristsContributionPayableToMetropolitanAuthority (contributionDeterminedByTransportAct88Point6Regulation : Prop) : Prop :=
  contributionDeterminedByTransportAct88Point6Regulation

/-- S-30.01, s. 162.1: Government approval required for tramway expansion. -/
def QuebecTransitTramwayExpansionAuthorizationGate (expandsTramwayNetwork governmentAuthorized : Prop) : Prop :=
  expandsTramwayNetwork → governmentAuthorized

/-- S-30.01, s. 162.2: Expropriation authority over necessary property within jurisdiction. -/
def QuebecTransitTramwayPropertyExpropriationAvailable (propertyWithinOperatorJurisdiction necessaryForTramwayEnterprise : Prop) : Prop :=
  propertyWithinOperatorJurisdiction ∧ necessaryForTramwayEnterprise

/-- S-30.01, s. 162.4: City permit restriction upon receiving covered resolution, with urgent repair exception and six-month end point. -/
def QuebecTransitTramwayReservePermitRestrictionApplies (cityReceivedQualifyingResolution permitForAffectedProperty urgentRepair withinSixMonthsFromAdoption : Prop) : Prop :=
  cityReceivedQualifyingResolution ∧ permitForAffectedProperty ∧ ¬ urgentRepair ∧ withinSixMonthsFromAdoption

/-- S-30.01, s. 162.5: No municipal levy for covered network permits and certificates. -/
def QuebecTransitTramwayPermitLevyBarApplies (chargeWithinCityAuthority qualifyingPermitOrCertificateConcernsTramwayNetwork : Prop) : Prop :=
  chargeWithinCityAuthority ∧ qualifyingPermitOrCertificateConcernsTramwayNetwork

/-- S-30.01, s. 162.6: Separate tramway capital portion for matching program period. -/
def QuebecTransitTramwayCapitalProgramSegregationSatisfied (capitalProgramProduced separateTramwayCapitalPartForSamePeriod : Prop) : Prop :=
  capitalProgramProduced ∧ separateTramwayCapitalPartForSamePeriod

/-- S-30.01, s. 162.7: Consultation report must precede urban agglomeration by-law allowing covered works. -/
def QuebecTransitTramwayWorksBylawConsultationGate (bylawWouldAllowCoveredTramwayWork publicConsultationReportTabledBeforeAdoption : Prop) : Prop :=
  bylawWouldAllowCoveredTramwayWork ∧ publicConsultationReportTabledBeforeAdoption

/-- S-30.01, s. 163: Continued Québec transit service in Boischatel. -/
def QuebecTransitBoischatelContinuationAvailable (operatesPublicTransportationEnterpriseInBoischatel : Prop) : Prop :=
  operatesPublicTransportationEnterpriseInBoischatel

/-- S-30.01, s. 164: Carrier continues service until contract ends without new authorization. -/
def QuebecTransitSaintAugustinContractCarrierContinuationAvailable (carrierPartyToCoveredSaintAugustinContract contractStillInForce continuedServiceUnderContract : Prop) : Prop :=
  carrierPartyToCoveredSaintAugustinContract ∧ contractStillInForce ∧ continuedServiceUnderContract

/-- S-30.01, s. 164.1: Québec operator may request constitution of qualifying legal person. -/
def QuebecTransitPaidSharedTransportServicesEntityAvailable (requestedEnterpriseRegistrarConstituteByArticles entityObjectIsCoveredPaidSharedTransportGoodsOrServices : Prop) : Prop :=
  requestedEnterpriseRegistrarConstituteByArticles ∧ entityObjectIsCoveredPaidSharedTransportGoodsOrServices

/-- S-30.01, s. 165: Continued service in Cantley and Chelsea. -/
def OutaouaisTransitCantleyChelseaContinuationAvailable (operatesPublicTransportationEnterpriseInCantleyOrChelsea : Prop) : Prop :=
  operatesPublicTransportationEnterpriseInCantleyOrChelsea

/-- S-30.01, s. 166: Invite mayors or designees to discussions and vote on covered questions. -/
def OutaouaisTransitCantleyChelseaParticipationInvitationRequired (questionConcernsServiceInEitherMunicipality forSection165Agreement : Prop) : Prop :=
  questionConcernsServiceInEitherMunicipality ∧ forSection165Agreement

/-- S-30.01, s. 167: Longueuil operator may request constitution of qualifying legal person. -/
def LongueuilTransitPaidSharedTransportServicesEntityAvailable (requestedEnterpriseRegistrarConstituteByArticles entityObjectIsCoveredPaidSharedTransportGoodsOrServices : Prop) : Prop :=
  requestedEnterpriseRegistrarConstituteByArticles ∧ entityObjectIsCoveredPaidSharedTransportGoodsOrServices

/-- S-30.01, s. 168: Regional authority approval for external Longueuil bus operation. -/
def LongueuilTransitExternalBusOperationAuthorized (partOfPublicBusEnterprise outsideTerritory metropolitanAuthorityAuthorized : Prop) : Prop :=
  partOfPublicBusEnterprise ∧ outsideTerritory ∧ metropolitanAuthorityAuthorized

/-- S-30.01, s. 169: Metropolitan authority receives contribution instead of Longueuil operator. -/
def LongueuilTransitMotoristsContributionPayableToMetropolitanAuthority (contributionDeterminedByTransportAct88Point6Regulation : Prop) : Prop :=
  contributionDeterminedByTransportAct88Point6Regulation

/-- S-30.01, s. 170: Carrier continues qualifying service until end of contract without new authorization. -/
def LongueuilTransitSaintBrunoContractCarrierContinuationAvailable (carrierPartyToCoveredSaintBrunoContract contractStillInForce continuedServiceUnderContract : Prop) : Prop :=
  carrierPartyToCoveredSaintBrunoContract ∧ contractStillInForce ∧ continuedServiceUnderContract

/-- S-30.01, s. 170.1: Limits successor liability to qualifying Saint-Bruno service portion. -/
def LongueuilSuccessorTransitServiceLiabilityPortionGate (portionForBoardBusServiceInJanuary2002SaintBrunoTerritory : Prop) : Prop :=
  portionForBoardBusServiceInJanuary2002SaintBrunoTerritory

/-- S-30.01, s. 171: Longueuil sends plan copy to metropolitan authority for information. -/
def LongueuilTransitStrategicPlanCopyDueToMetropolitanAuthority (strategicDevelopmentPlanProduced : Prop) : Prop :=
  strategicDevelopmentPlanProduced

/-- S-30.01, s. 172: Carrier continues contractual service without new authorization for covered former municipality. -/
def LevisTransitCoveredFormerMunicipalCarrierContinuationAvailable (carrierPartyToListedFormerMunicipalityBusContract contractStillInForce continuedServiceUnderContract : Prop) : Prop :=
  carrierPartyToListedFormerMunicipalityBusContract ∧ contractStillInForce ∧ continuedServiceUnderContract

/-- S-30.01, s. 173: Covered agreement to enable post-contract service in final twelve months. -/
def LevisTransitSaintLambertAgreementDutyWithinLastTwelveMonths (agreementConcernsCoveredFaresServiceAndContribution withinTwelveMonthsBeforeSection172ContractEnds : Prop) : Prop :=
  agreementConcernsCoveredFaresServiceAndContribution ∧ withinTwelveMonthsBeforeSection172ContractEnds

/-- S-30.01, s. 174: Continued service by existing carrier until covered contract ends. -/
def LevisTransitPintendreContractCarrierContinuationAvailable (carrierPartyToCoveredPintendreContract contractStillInForce continuedServiceUnderContract : Prop) : Prop :=
  carrierPartyToCoveredPintendreContract ∧ contractStillInForce ∧ continuedServiceUnderContract

/-- S-30.01, s. 175: Laval operator may request constitution of qualifying legal person. -/
def LavalTransitPaidSharedTransportServicesEntityAvailable (requestedEnterpriseRegistrarConstituteByArticles entityObjectIsCoveredPaidSharedTransportGoodsOrServices : Prop) : Prop :=
  requestedEnterpriseRegistrarConstituteByArticles ∧ entityObjectIsCoveredPaidSharedTransportGoodsOrServices

/-- S-30.01, s. 176: Regional authority authorization for external Laval bus service. -/
def LavalTransitExternalBusOperationAuthorized (partOfPublicBusEnterprise outsideTerritory metropolitanAuthorityAuthorized : Prop) : Prop :=
  partOfPublicBusEnterprise ∧ outsideTerritory ∧ metropolitanAuthorityAuthorized

/-- S-30.01, s. 177: Metropolitan authority receives contribution instead of Laval operator. -/
def LavalTransitMotoristsContributionPayableToMetropolitanAuthority (contributionDeterminedByTransportAct88Point6Regulation : Prop) : Prop :=
  contributionDeterminedByTransportAct88Point6Regulation

end QuebecLaw.PublicTransitAuthorities.Provisions229To285
