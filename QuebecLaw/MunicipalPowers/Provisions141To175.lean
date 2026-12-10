namespace QuebecLaw.MunicipalPowers.Provisions141To175

/-- C-47.1, s. 95.2. Required contents for local revenue-sharing agreements. -/
def revenueSharingRequiredContents (objectDetailed sharingTerms durationAndAnyRenewalTerms : Prop) : Prop := objectDetailed ∧ sharingTerms ∧ durationAndAnyRenewalTerms

/-- C-47.1, s. 96. Property-tax classification branch. -/
def interventionDebtIsPropertyTax (owedFollowingIntervention claimRelatesToImmovable debtorOwnsImmovable : Prop) : Prop := owedFollowingIntervention ∧ claimRelatesToImmovable ∧ debtorOwnsImmovable

/-- C-47.1, s. 97. Triggers voter and government approval subject to the specified public-acquirer exception. -/
def publicUtilityAlienationApprovalRequired (localMunicipalUtilityAlienation qualifyingPublicAcquirer : Prop) : Prop := localMunicipalUtilityAlienation ∧ ¬ qualifyingPublicAcquirer

/-- C-47.1, s. 98. Treatment as an RCM for this Title, with necessary modifications. -/
def localMunicipalityTreatedAsRCM (territoryOutsideAnyRCM : Prop) : Prop := territoryOutsideAnyRCM

/-- C-47.1, s. 99. Bylaw authority for otherwise unregulated regional citizen matters. -/
def regionalBylawPower (regionalCitizenMatter otherwiseRegulated : Prop) : Prop := regionalCitizenMatter ∧ ¬ otherwiseRegulated

/-- C-47.1, s. 100. Exclusion for listed aid. -/
def municipalAidProhibitionExcluded (aidUnderSections122Through126_1 : Prop) : Prop := aidUnderSections122Through126_1

/-- C-47.1, s. 101. Non-regulatory matter categories. -/
def regionalNonregulatoryMeasure (housing railwaySiding portOrAirport : Prop) : Prop := housing ∨ railwaySiding ∨ portOrAirport

/-- C-47.1, s. 102. Paragraph 1 assistance in or outside territory. -/
def culturalRecreationalCommunityAssistance (person establishingOrOperatingEquipmentOrPublicPlace coveredActivities : Prop) : Prop := person ∧ establishingOrOperatingEquipmentOrPublicPlace ∧ coveredActivities

/-- C-47.1, s. 103. Drainage-ditch exception to watercourse jurisdiction. -/
def drainageDitchException (solelyDrainageOrIrrigation artificial : Prop) (watershedHectares : Nat) : Prop := solelyDrainageOrIrrigation ∧ artificial ∧ watershedHectares < 100

/-- C-47.1, s. 104. Knowledge-based limitation and absolute two-year limit. -/
def watercourseBylawProsecutionTimely (withinYearOfProsecutorAwareness noMoreThanTwoYearsSinceOffence : Prop) : Prop := withinYearOfProsecutorAwareness ∧ noMoreThanTwoYearsSinceOffence

/-- C-47.1, s. 105. Duty to restore normal flow after notice of a threatening obstacle. -/
def watercourseRestorationRequired (rcmInformed obstacleInWatercourse threatensPersonsOrProperty : Prop) : Prop := rcmInformed ∧ obstacleInWatercourse ∧ threatensPersonsOrProperty

/-- C-47.1, s. 106. Legal works authority and permitted locations. -/
def watercourseWorksAuthority (creationImprovementOrMaintenance withinCoveredBedBanksOrBorderingLand : Prop) : Prop := creationImprovementOrMaintenance ∧ withinCoveredBedBanksOrBorderingLand

/-- C-47.1, s. 107. Prior notice and urgent exception. -/
def watercourseWorkNoticeCompliant (noticeAtLeast48Hours urgentNeedPreventsNotice : Prop) : Prop := noticeAtLeast48Hours ∨ urgentNeedPreventsNotice

/-- C-47.1, s. 108. Assignment gate for enforcement, claims or work management. -/
def assignWatercourseFunctions (localMunicipalityInTerritory agreementUnderMunicipalCode assignedFunctionCovered : Prop) : Prop := localMunicipalityInTerritory ∧ agreementUnderMunicipalCode ∧ assignedFunctionCovered

/-- C-47.1, s. 109. Mandatory default board after notice and absent agreement within 60 days. -/
def watercourseDelegateBoardDefault (watercourseLinksOrSeparatesRCMs noticeSent noAgreementWithinSixtyDays : Prop) : Prop := watercourseLinksOrSeparatesRCMs ∧ noticeSent ∧ noAgreementWithinSixtyDays

/-- C-47.1, s. 110. Legal authority for two categories of lake work. -/
def lakeWorksAuthority (waterLevelRegulation bedMaintenance : Prop) : Prop := waterLevelRegulation ∨ bedMaintenance

/-- C-47.1, s. 110.1. RCM exclusively collects duties under §78.2 after fund establishment. -/
def regionalRoadFundExclusiveCollector (regionalFundEstablished : Prop) : Prop := regionalFundEstablished

/-- C-47.1, s. 110.2. Regional fund creation and notification gate. -/
def regionalRoadFundBylawNotice (establishedByBylaw authenticatedCopySentToEachLocalMunicipality byOctoberFirstBeforeFiscalYear : Prop) : Prop := establishedByBylaw ∧ authenticatedCopySentToEachLocalMunicipality ∧ byOctoberFirstBeforeFiscalYear

/-- C-47.1, s. 110.3. Application to Commission municipale du Québec. -/
def mayRequestRoadFundAllocationReview (localMunicipalityInsideRCM allocationCriteriaSetByBylaw : Prop) : Prop := localMunicipalityInsideRCM ∧ allocationCriteriaSetByBylaw

/-- C-47.1, s. 111. At least 50% of participation votes for hydroelectric projects. -/
def regionalHydroVotingMinimum (supportedVotingRights totalVotingRights : Nat) : Prop := 0 < totalVotingRights ∧ totalVotingRights ≤ 2 * supportedVotingRights ∧ supportedVotingRights ≤ totalVotingRights

/-- C-47.1, s. 111.0.1. Call-for-tenders trigger. -/
def regionalPowerEnterpriseTenderRequired (section111Enterprise privateOperatorParticipates controlledByRCMOrLocalMunicipalities : Prop) : Prop := section111Enterprise ∧ privateOperatorParticipates ∧ controlledByRCMOrLocalMunicipalities

/-- C-47.1, s. 111.0.2. Adapted C-65.01 application in both archive editions dated April 1, 2026. -/
def municipalContractingActAppliesToPowerOperator (section111Enterprise controlledByRCMOrLocalMunicipalities : Prop) : Prop := section111Enterprise ∧ controlledByRCMOrLocalMunicipalities

/-- C-47.1, s. 111.1. Resolution, notification and 45-day minimum. -/
def mayBeginRegionalPowerOperation (intentResolution eachLocalMunicipalityNotified : Prop) (daysSinceNotification : Nat) : Prop := intentResolution ∧ eachLocalMunicipalityNotified ∧ 45 ≤ daysSinceNotification

/-- C-47.1, s. 111.2. Suretyship authorization and adapted procedural gate. -/
def mayGuaranteeRegionalPowerOperator (regionalMunicipalityParticipates personOperatesSection111Enterprise adaptedSection111_1Satisfied : Prop) : Prop := regionalMunicipalityParticipates ∧ personOperatesSection111Enterprise ∧ adaptedSection111_1Satisfied

/-- C-47.1, s. 111.3. Combined limit based on cost of 100 MW generation equipment and incidental storage. -/
def powerParticipationAndSuretyWithinCap (participation surety benchmarkCost : Nat) : Prop := participation + surety ≤ benchmarkCost

/-- C-47.1, s. 111.4. Central municipality exercises enumerated power as agglomeration power. -/
def centralMunicipalityExercisesPower (municipalityListed wouldExerciseUnder98 powerUnder111Or111_2 : Prop) : Prop := municipalityListed ∧ wouldExerciseUnder98 ∧ powerUnder111Or111_2

/-- C-47.1, s. 112. Location bylaw authority and prior notice regardless of ownership. -/
def parkLocationBylawNoticeGate (determinesRegionalParkLocation requiredPriorNoticeGivenAndPosted : Prop) : Prop := determinesRegionalParkLocation ∧ requiredPriorNoticeGivenAndPosted

/-- C-47.1, s. 113. Agreement gate after commencement of park bylaw. -/
def regionalParkImmovableAgreementAllowed (section112BylawInForce personHoldsRightInParkImmovable : Prop) : Prop := section112BylawInForce ∧ personHoldsRightInParkImmovable

/-- C-47.1, s. 114. Assignment limited to §§116–117. -/
def regionalParkAssignmentGate (withinSections116And117 : Prop) : Prop := withinSections116And117

/-- C-47.1, s. 115. Residual park-road head of bylaw authority in paragraph 9. -/
def regionalParkRoadBylawAllowed (regionalParkPublicRoadUse coveredByHighwaySafetyCodePower : Prop) : Prop := regionalParkPublicRoadUse ∧ ¬ coveredByHighwaySafetyCodePower

/-- C-47.1, s. 116. T-14 exclusion for financed contracted works. -/
def municipalWorksActExcludedForParkEstablishment (coveredOperationContract operatorFinancesWorksUnderContract : Prop) : Prop := coveredOperationContract ∧ operatorFinancesWorksUnderContract

/-- C-47.1, s. 117. T-14 exclusion for financed works under park-operation contract. -/
def municipalWorksActExcludedForParkOperation (coveredParkOperationContract operatorFinancesWorksUnderContract : Prop) : Prop := coveredParkOperationContract ∧ operatorFinancesWorksUnderContract

/-- C-47.1, s. 118. Subsidy or suretyship authority for non-profit park operator. -/
def maySubsidizeOrGuaranteeParkOperator (section117Operator nonprofitBody : Prop) : Prop := section117Operator ∧ nonprofitBody

/-- C-47.1, s. 119. Adapted C-65.01 application in both archive editions dated April 1, 2026. -/
def municipalContractingActAppliesToParkOperator (section117Operator : Prop) : Prop := section117Operator

/-- C-47.1, s. 120. Park agreement authorization for specified entities under C-27.1. -/
def intermunicipalParkAgreementAllowed (rcmLocalMunicipalityOrMetropolitanCommunity municipalCodeProcedureSatisfied : Prop) : Prop := rcmLocalMunicipalityOrMetropolitanCommunity ∧ municipalCodeProcedureSatisfied

end QuebecLaw.MunicipalPowers.Provisions141To175
