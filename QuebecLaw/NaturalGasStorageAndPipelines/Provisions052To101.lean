namespace QuebecLaw.NaturalGasStorageAndPipelines.Provisions052To101

/-- S-34.1, s. 49.3. -/
def auctionNonAwardPermitted (verifiedEditionApplicability : Prop) (auctionProcessEnded : Prop) : Prop :=
  verifiedEditionApplicability ∧ (auctionProcessEnded)

/-- S-34.1, s. 49.4. -/
def newAuctionRequired (verifiedEditionApplicability : Prop) (noLicenceAwardedWithinSixMonths : Prop) : Prop :=
  verifiedEditionApplicability ∧ (noLicenceAwardedWithinSixMonths)

/-- S-34.1, s. 49.5. -/
def auctionAwardBarFromRevocation
    (verifiedEditionApplicability : Prop) (storageLicenceRevokedInApplicableFiveYears onlyExceptedRevocation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (storageLicenceRevokedInApplicableFiveYears ∧ ¬ onlyExceptedRevocation)

/-- S-34.1, s. 49.6. -/
def auctionIrregularityDoesNotInvalidateAward
    (verifiedEditionApplicability : Prop) (ministerAwarded irregularityIsOneOfListedRegulatoryRequirements : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ministerAwarded ∧ irregularityIsOneOfListedRegulatoryRequirements)

/-- S-34.1, s. 50. -/
def territoryLicenceCountCompliant (verifiedEditionApplicability : Prop) (awardedLicences : Nat) : Prop :=
  verifiedEditionApplicability ∧ (awardedLicences ≤ 1)

/-- S-34.1, s. 51. -/
def agreedStorageConditionIncluded
    (verifiedEditionApplicability : Prop) (conditionAgreed compatibleWithActAndRegulations includedInLicence : Prop) : Prop :=
  verifiedEditionApplicability ∧ (conditionAgreed ∧ compatibleWithActAndRegulations → includedInLicence)

/-- S-34.1, s. 52. -/
def storageConditionsModificationAvailable
    (verifiedEditionApplicability : Prop) (ministerFindsNecessary safetyAndEnvironment reservoirManagement : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ministerFindsNecessary ∧ (safetyAndEnvironment ∨ reservoirManagement))

/-- S-34.1, s. 53. -/
def storageTerritoryCompliant (verifiedEditionApplicability : Prop) (withinSinglePerimeter : Prop) (areaSquareMetres : Nat) : Prop :=
  verifiedEditionApplicability ∧ (withinSinglePerimeter ∧ 2000000 ≤ areaSquareMetres)

/-- S-34.1, s. 54. -/
def storageLicenceInitialTerm (verifiedEditionApplicability : Prop) (years : Nat) : Prop :=
  verifiedEditionApplicability ∧ (years = 20)

/-- S-34.1, s. 55. -/
def storageMonitoringCommitteeEstablishedTimely
    (verifiedEditionApplicability : Prop) (alreadyEstablished established : Prop) (daysAfterAward : Nat) : Prop :=
  verifiedEditionApplicability ∧ (alreadyEstablished ∨ (established ∧ daysAfterAward ≤ 90))

/-- S-34.1, s. 56. -/
def localEconomicBenefitConditionAvailable (verifiedEditionApplicability : Prop) (awardOrRenewal reasonableGrounds : Prop) : Prop :=
  verifiedEditionApplicability ∧ (awardOrRenewal ∧ reasonableGrounds)

/-- S-34.1, s. 57. -/
def storageLicenceRegistrationNoticeCompliant
    (verifiedEditionApplicability : Prop) (privateOrStateLeased : Prop) (daysAfterRegistration : Nat) (writtenToOwnerOrLesseeAndBothMunicipalities prescribedManner : Prop) : Prop :=
  verifiedEditionApplicability ∧ (privateOrStateLeased → daysAfterRegistration ≤ 30 ∧
    writtenToOwnerOrLesseeAndBothMunicipalities ∧ prescribedManner)

/-- S-34.1, s. 58. -/
def privateStorageAccessPermissionRoute
    (verifiedEditionApplicability : Prop) (writtenOwnerOrLesseePermission realRightAcquiredByAgreement : Prop) (daysBeforeAccess : Nat) : Prop :=
  verifiedEditionApplicability ∧ ((writtenOwnerOrLesseePermission ∧ 30 ≤ daysBeforeAccess) ∨ realRightAcquiredByAgreement)

/-- S-34.1, s. 58. Separate written advance notice for work in a municipality. -/
def municipalStorageWorkNoticeCompliant (verifiedEditionApplicability withinMunicipality : Prop)
    (surveyWork : Bool) (daysBeforeWork : Nat)
    (writtenToBothMunicipalities sentToMinister : Prop) : Prop :=
  verifiedEditionApplicability ∧
    (withinMunicipality →
      writtenToBothMunicipalities ∧
        (if surveyWork then 7 ≤ daysBeforeWork ∧ sentToMinister else 30 ≤ daysBeforeWork))

/-- S-34.1, s. 59. -/
def professionalServicesReimbursement
    (verifiedEditionApplicability : Prop) (professionalCosts assessmentValuation reimbursement : Nat) : Prop :=
  verifiedEditionApplicability ∧ (10 * reimbursement = min (10 * professionalCosts) assessmentValuation)

/-- S-34.1, s. 60. -/
def stateLandPossessionApplicationAvailable
    (verifiedEditionApplicability : Prop) (coveredStateLand illegallyPossessed refusesToRelinquish : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredStateLand ∧ illegallyPossessed ∧ refusesToRelinquish)

/-- S-34.1, s. 61. -/
def storageRightSurrenderAuthorized
    (verifiedEditionApplicability : Prop) (licenceHolder ministerAuthorizes prescribedConditionsMet : Prop) : Prop :=
  verifiedEditionApplicability ∧ (licenceHolder ∧ ministerAuthorizes ∧ prescribedConditionsMet)

/-- S-34.1, s. 65. -/
def monthlyStorageReportingCompliant
    (verifiedEditionApplicability : Prop) (reportSent quantityInjectedAndWithdrawnIncluded dutiesOnWithdrawalsPaidAtSending : Prop) : Prop :=
  verifiedEditionApplicability ∧ (reportSent ∧ quantityInjectedAndWithdrawnIncluded ∧ dutiesOnWithdrawalsPaidAtSending)

/-- S-34.1, s. 66. -/
def annualStorageFeePaymentCompliant (verifiedEditionApplicability : Prop) (paidOnLicenceAnniversary ministerialFeePaid : Prop) : Prop :=
  verifiedEditionApplicability ∧ (paidOnLicenceAnniversary ∧ ministerialFeePaid)

/-- S-34.1, s. 67. -/
def annualStorageReportTimely (verifiedEditionApplicability : Prop) (daysAfterAnniversary : Nat) (sentToMinister : Prop) : Prop :=
  verifiedEditionApplicability ∧ (daysAfterAnniversary ≤ 30 ∧ sentToMinister)

/-- S-34.1, s. 72. -/
def surveyAuthorizationRequirementSatisfied
    (verifiedEditionApplicability : Prop) (coveredSurvey regulatoryException holdsAuthorizationForSurvey : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredSurvey ∧ ¬ regulatoryException → holdsAuthorizationForSurvey)

/-- S-34.1, s. 73. -/
def surveyAuthorizationIssuanceEligible
    (verifiedEditionApplicability : Prop) (licenceHolder prescribedConditionsMet prescribedFeePaid : Prop) : Prop :=
  verifiedEditionApplicability ∧ (licenceHolder ∧ prescribedConditionsMet ∧ prescribedFeePaid)

/-- S-34.1, s. 74. -/
def geophysicalAuthorizationEnvironmentalGate
    (verifiedEditionApplicability : Prop) (environmentAuthorizationRequired obtainedBeforeGrant : Prop) : Prop :=
  verifiedEditionApplicability ∧ (environmentAuthorizationRequired → obtainedBeforeGrant)

/-- S-34.1, s. 77. -/
def drillingAuthorizationRequirementSatisfied (verifiedEditionApplicability : Prop) (coveredWork eachAffectedWellAuthorized : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredWork → eachAffectedWellAuthorized)

/-- S-34.1, s. 78. -/
def drillingAuthorizationIssuanceEligible
    (verifiedEditionApplicability : Prop) (licenceHolder prescribedConditionsMet prescribedFeePaid : Prop) : Prop :=
  verifiedEditionApplicability ∧ (licenceHolder ∧ prescribedConditionsMet ∧ prescribedFeePaid)

/-- S-34.1, s. 79. -/
def drillingAuthorizationEnvironmentalGate
    (verifiedEditionApplicability : Prop) (environmentApprovalRequired priorApproval restorationPlanAndGuaranteeApproved : Prop) : Prop :=
  verifiedEditionApplicability ∧ (environmentApprovalRequired → priorApproval ∧ restorationPlanAndGuaranteeApproved)

/-- S-34.1, s. 80. -/
def authorizedWorkStartNoticeCompliant
    (verifiedEditionApplicability : Prop) (withinPrescribedTime describedByPrescribedMethod startDateSentToMinister : Prop) : Prop :=
  verifiedEditionApplicability ∧ (withinPrescribedTime ∧ describedByPrescribedMethod ∧ startDateSentToMinister)

/-- S-34.1, s. 81. -/
def wellLocationDeclarationTimely
    (verifiedEditionApplicability : Prop) (daysAfterWorkBegins : Nat) (landRegisterDeclarationFiled : Prop) : Prop :=
  verifiedEditionApplicability ∧ (daysAfterWorkBegins ≤ 30 ∧ landRegisterDeclarationFiled)

/-- S-34.1, s. 82. -/
def drillingAuthorizationContinuationAvailable
    (verifiedEditionApplicability : Prop) (expiresDuringDrilling drillingContinues : Prop) : Prop :=
  verifiedEditionApplicability ∧ (expiresDuringDrilling ∧ drillingContinues)

/-- S-34.1, s. 83. -/
def afterDrillingDiscontinuanceDuty
    (verifiedEditionApplicability : Prop) (drillingDiscontinued closedUnderApplicableSections completed : Prop) : Prop :=
  verifiedEditionApplicability ∧ (drillingDiscontinued → closedUnderApplicableSections ∨ completed)

/-- S-34.1, s. 84. -/
def completionAuthorizationRequirementSatisfied
    (verifiedEditionApplicability : Prop) (wellToBeCompleted holdsCompletionAuthorization : Prop) : Prop :=
  verifiedEditionApplicability ∧ (wellToBeCompleted → holdsCompletionAuthorization)

/-- S-34.1, s. 85. -/
def completionAuthorizationIssuanceEligible
    (verifiedEditionApplicability : Prop) (licenceHolder prescribedConditionsMet prescribedFeePaid : Prop) : Prop :=
  verifiedEditionApplicability ∧ (licenceHolder ∧ prescribedConditionsMet ∧ prescribedFeePaid)

/-- S-34.1, s. 86. -/
def completionAuthorizationEnvironmentalGate
    (verifiedEditionApplicability : Prop) (environmentAuthorizationRequired obtainedBeforeGrant : Prop) : Prop :=
  verifiedEditionApplicability ∧ (environmentAuthorizationRequired → obtainedBeforeGrant)

/-- S-34.1, s. 90. -/
def wellReconditioningAuthorizationRequired (verifiedEditionApplicability : Prop) (majorMaintenance remedialActions : Prop) : Prop :=
  verifiedEditionApplicability ∧ (majorMaintenance ∨ remedialActions)

/-- S-34.1, s. 91. -/
def reconditioningAuthorizationIssuanceEligible
    (verifiedEditionApplicability : Prop) (licenceHolder prescribedConditionsMet prescribedFeePaid : Prop) : Prop :=
  verifiedEditionApplicability ∧ (licenceHolder ∧ prescribedConditionsMet ∧ prescribedFeePaid)

/-- S-34.1, s. 92. -/
def wellClosureDutySatisfied
    (verifiedEditionApplicability : Prop) (wellWorkOrActivityCeases temporaryOrPermanentClosure priorMinisterAuthorization : Prop) : Prop :=
  verifiedEditionApplicability ∧ (wellWorkOrActivityCeases → temporaryOrPermanentClosure ∧ priorMinisterAuthorization)

/-- S-34.1, s. 93. -/
def ordinaryClosureAuthorizationIssuanceEligible
    (verifiedEditionApplicability : Prop) (licenceHolder prescribedConditionsMet prescribedFeePaid : Prop) : Prop :=
  verifiedEditionApplicability ∧ (licenceHolder ∧ prescribedConditionsMet ∧ prescribedFeePaid)

/-- S-34.1, s. 93.1. -/
def exceptionalClosureAuthorizationAvailable
    (verifiedEditionApplicability : Prop) (jointRecommendations compliedWithPlan reportToMinister engineerSigned statutoryFindingsIncluded governmentConditionsMet : Prop) : Prop :=
  verifiedEditionApplicability ∧ (jointRecommendations ∧
    compliedWithPlan ∧ reportToMinister ∧ engineerSigned ∧ statutoryFindingsIncluded ∧ governmentConditionsMet)

/-- S-34.1, s. 94. -/
def thirdPartyClosureAuthorizationAvailable
    (verifiedEditionApplicability : Prop) (personNotLicenceHolder circumstancesWarrant : Prop) : Prop :=
  verifiedEditionApplicability ∧ (personNotLicenceHolder ∧ circumstancesWarrant)

end QuebecLaw.NaturalGasStorageAndPipelines.Provisions052To101
