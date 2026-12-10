namespace QuebecLaw.JamesBayLandRegime.Provisions091To135

/-- R-13.1, s. 88. Accessibility restriction on permit outcrops. -/
def accessibleOutcropPermitZone (easilyAccessibleToCreeBeneficiaries : Prop) : Prop := easilyAccessibleToCreeBeneficiaries

/-- R-13.1, s. 89. Ministerial cancellation gate. -/
def mayCancelSoapstonePermit (section83Permit competingMiningTitleRegistered thirtyDayNoticeGiven : Prop) : Prop := section83Permit ∧ competingMiningTitleRegistered ∧ thirtyDayNoticeGiven

/-- R-13.1, s. 90. Category II planning duty. -/
def categoryIIForestPlanCompliant (takesHuntingFishingAndTrappingIntoAccount : Prop) : Prop := takesHuntingFishingAndTrappingIntoAccount

/-- R-13.1, s. 91. Access, staying and construction right subject to beneficiary rights. -/
def categoryIIAccessRight (beneficiaryRightsRespected compatibleRight statutoryDuty : Prop) : Prop := beneficiaryRightsRespected ∧ (compatibleRight ∨ statutoryDuty)

/-- R-13.1, s. 92. Ministerial authorization gate and insubstantial-field exception. -/
def requiresCategoryIIAuthorization (listedActivity substantialFieldOperations : Prop) : Prop := listedActivity ∧ substantialFieldOperations

/-- R-13.1, s. 93. Southern residual State-land rule. -/
def categoryIIIStateLand (southOfParallel outsideIAndIANAndII grantedInFullOwnership : Prop) : Prop := southOfParallel ∧ outsideIAndIANAndII ∧ ¬ grantedInFullOwnership

/-- R-13.1, s. 94. Paragraph a historical ownership branch. -/
def lettersPatentCategoryIII (withinCategoryIPerimeter ownershipCededBeforeCutoff : Prop) : Prop := withinCategoryIPerimeter ∧ ownershipCededBeforeCutoff

/-- R-13.1, s. 95. Equal municipal service terms for section 94(a) titleholders. -/
def creeAreaServices (section94aTitle allApplicableRightsRespected : Prop) : Prop := section94aTitle ∧ allApplicableRightsRespected

/-- R-13.1, s. 95.1. Equal municipal service terms for section 94(i) titleholders. -/
def naskapiAreaServices (section94iTitle allApplicableRightsRespected : Prop) : Prop := section94iTitle ∧ allApplicableRightsRespected

/-- R-13.1, s. 96. Transfer on expiry. -/
def mustTransferCategoryIEnclave (section94bLand rightsIncludingRenewalExpired : Prop) : Prop := section94bLand ∧ rightsIncludingRenewalExpired

/-- R-13.1, s. 96.1. Transfer on expiry. -/
def mustTransferNaskapiEnclave (section94jLand rightsIncludingRenewalExpired : Prop) : Prop := section94jLand ∧ rightsIncludingRenewalExpired

/-- R-13.1, s. 97. Transfer gate. -/
def transferDisusedCategoryIEnclave (section94dLand governmentDeterminesUseNoLongerRequired : Prop) : Prop := section94dLand ∧ governmentDeterminesUseNoLongerRequired

/-- R-13.1, s. 97.1. Transfer gate. -/
def transferDisusedNaskapiEnclave (section94kLand governmentDeterminesUseNoLongerRequired : Prop) : Prop := section94kLand ∧ governmentDeterminesUseNoLongerRequired

/-- R-13.1, s. 98. Category II reclassification after reversion. -/
def reclassifyRevertedLand (section94fLand revertedGovernmentRights : Prop) : Prop := section94fLand ∧ revertedGovernmentRights

/-- R-13.1, s. 99. Category II reclassification after government determination. -/
def reclassifyDisusedLand (section94gLand governmentDeterminesUseNoLongerRequired : Prop) : Prop := section94gLand ∧ governmentDeterminesUseNoLongerRequired

/-- R-13.1, s. 100. Development entitlement. -/
def mayDevelopCategoryIII (statutoryOrDulyAuthorizedActor compliesWithApplicableLaw : Prop) : Prop := statutoryOrDulyAuthorizedActor ∧ compliesWithApplicableLaw

/-- R-13.1, s. 101. River authority subject to general laws. -/
def categoryIIIRiverAuthority (listedOrStatutorilyAuthorizedEntity categoryIIIRiver applicableGeneralLawSatisfied : Prop) : Prop := listedOrStatutorilyAuthorizedEntity ∧ categoryIIIRiver ∧ applicableGeneralLawSatisfied

/-- R-13.1, s. 102. Category I and IA-N level rule and benefit exception. -/
def riverLevelWithinStatutoryLimit (aboveHistoricMaximum qualifyingDirectBenefitService : Prop) : Prop := ¬ aboveHistoricMaximum ∨ qualifyingDirectBenefitService

/-- R-13.1, s. 103. Agreement priority over §§101–102 for covered project. -/
def agreementPrecedesRiverRules (listedAgreementProvision coveredProject : Prop) : Prop := listedAgreementProvision ∧ coveredProject

/-- R-13.1, s. 104. No expropriation or land-use consent under this Act for §101 action. -/
def riverAuthorityDoesNotRequireLandConsent (withinSection101 : Prop) : Prop := withinSection101

/-- R-13.1, s. 105. Priority over the identified beneficiary rights and guarantees. -/
def categoryIIIDevelopmentPriority (dulyEntitledDeveloper applicableLawsSatisfied : Prop) : Prop := dulyEntitledDeveloper ∧ applicableLawsSatisfied

/-- R-13.1, s. 106. Cross-application to verified Cree or Naskapi beneficiaries. -/
def soapstoneAdaptation (isCreeBeneficiary : Bool) : String × String := if isCreeBeneficiary then ("83", "89") else ("191.62", "191.68")

/-- R-13.1, s. 107. Access open to all subject to State-land law. -/
def categoryIIIGeneralAccess (compliesWithStateLandRules : Prop) : Prop := compliesWithStateLandRules

/-- R-13.1, s. 108. Territorial application and exclusions. -/
def northernTitleApplies (northernCategoryIToIII fortGeorgeSouthernCategoryI greatWhaleExcluded categoryIBNOrIIN : Prop) : Prop := (northernCategoryIToIII ∨ fortGeorgeSouthernCategoryI) ∧ ¬ greatWhaleExcluded ∧ ¬ categoryIBNOrIIN

/-- R-13.1, s. 109. Area entitlement includes Special Category I lands. -/
def categoryIEntitlementTenthsKmSquared : Nat := 81517

/-- R-13.1, s. 110. Government transfer by letters patent. -/
def mustTransferInuitCategoryILand (categoryILand qualifyingLandholdingCorporation : Prop) : Prop := categoryILand ∧ qualifyingLandholdingCorporation

/-- R-13.1, s. 111. Territorial exclusion. -/
def excludedFromRegionalGovernment (fortGeorgeCorporationLand : Prop) : Prop := fortGeorgeCorporationLand

/-- R-13.1, s. 112. Temporary transfer deed duration. -/
def temporaryDeedStillInForce (qualifyingTemporaryDeed finalDeedIssued : Prop) : Prop := qualifyingTemporaryDeed ∧ ¬ finalDeedIssued

/-- R-13.1, s. 113. Final transfer trigger. -/
def finalDeedTransferRequired (section110Land delimitationAndDocumentsComplete : Prop) : Prop := section110Land ∧ delimitationAndDocumentsComplete

/-- R-13.1, s. 114. Government amendment duty for §§112–113 descriptions. -/
def mustUpdateTerritorialDescription (coveredDescription landRegimeApplied : Prop) : Prop := coveredDescription ∧ landRegimeApplied

/-- R-13.1, s. 115. Historical lease or occupation permit branch. -/
def categoryIHistoricLeaseOrPermit (withinPerimeter grantedBefore19751111 : Prop) : Prop := withinPerimeter ∧ grantedBefore19751111

/-- R-13.1, s. 116. Category I alienation restriction. -/
def categoryISaleOrCessionAllowed (transfereeIsState : Prop) : Prop := transfereeIsState

/-- R-13.1, s. 117. Category I immunity from seizure. -/
def categoryISeizable : Prop := False

/-- R-13.1, s. 118. Transfer purpose. -/
def categoryITransferPurposeSatisfied (forInuitCommunityPurposes : Prop) : Prop := forInuitCommunityPurposes

/-- R-13.1, s. 119. Exemption from enumerated property, business, school and water taxes. -/
def categoryIVacantTaxExemption (vacantCategoryILand heldByInuitLandholdingCorporation : Prop) : Prop := vacantCategoryILand ∧ heldByInuitLandholdingCorporation

/-- R-13.1, s. 120. Exceptions to minimum area. -/
def categoryIBelowFloorAllowed (corporationConsent canadaExpropriation noSection124Replacement section122Case : Prop) : Prop := corporationConsent ∨ canadaExpropriation ∨ noSection124Replacement ∨ section122Case

/-- R-13.1, s. 121. Prior consultation with government and Makivik Corporation. -/
def categoryIOccupationRequiresConsultation (occupantOutsideExemptClasses regionalOrProvincialProject : Prop) : Prop := occupantOutsideExemptClasses ∧ regionalOrProvincialProject

/-- R-13.1, s. 122. Allocation trigger for qualifying service. -/
def categoryICommunityServiceAllocation (required coveredService suitableStateLandAvailable : Prop) : Prop := required ∧ coveredService ∧ ¬ suitableStateLandAvailable

/-- R-13.1, s. 123. Servitude expropriation limit. -/
def categoryIServitudeTakingPermitted (authorizedEntity requiredForListedService : Prop) : Prop := authorizedEntity ∧ requiredForListedService

/-- R-13.1, s. 124. Mandatory full-ownership taking branch. -/
def categoryIFullTakingRequired (authorizedEntity listedService effectivelyWithdrawsBeneficiaryUseAndEnjoyment : Prop) : Prop := authorizedEntity ∧ listedService ∧ effectivelyWithdrawsBeneficiaryUseAndEnjoyment

/-- R-13.1, s. 125. Expropriation Act applies subject to priority of conflicting chapter provision. -/
def expropriationActApplies (underSection123Or124 chapterConflict : Prop) : Prop := underSection123Or124 ∧ ¬ chapterConflict

/-- R-13.1, s. 126. Enumerated service classes. -/
def categoryIExpropriationService (infrastructure localService publicUtility transmission similarEstablishedByLaw : Prop) : Prop := infrastructure ∨ localService ∨ publicUtility ∨ transmission ∨ similarEstablishedByLaw

/-- R-13.1, s. 127. Minimum distance and farthest feasible placement requirements. -/
def transmissionPlacementRule (atLeastEightKmFromVillageCentre farAsPossible : Prop) : Prop := atLeastEightKmFromVillageCentre ∧ farAsPossible

/-- R-13.1, s. 128. Monetary entitlement of interested Inuit landholding corporation. -/
def servitudeMoneyCompensationEntitlement (section123Taking covered126NonTransmissionOr138Service : Prop) : Prop := section123Taking ∧ covered126NonTransmissionOr138Service

/-- R-13.1, s. 129. Corporation choice of equal land area, money or mixture. -/
def fullTakingCompensationChoice (section124Taking covered126NonTransmissionOr138Service : Prop) : Prop := section124Taking ∧ covered126NonTransmissionOr138Service

end QuebecLaw.JamesBayLandRegime.Provisions091To135
