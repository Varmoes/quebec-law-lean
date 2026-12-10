namespace QuebecLaw.QuebecRightsAndPrerogatives.Provisions001To015

/-- E-20.2, s. 1. -/
def quebecPeopleSelfDeterminationRecognition (verifiedApplicableVersion : Prop)
    (recognizesQuebecPeopleAsHolderOfSelfDeterminationAndEqualRights : Prop) : Prop :=
  verifiedApplicableVersion ∧ (recognizesQuebecPeopleAsHolderOfSelfDeterminationAndEqualRights)

/-- E-20.2, s. 2. -/
def quebecPeopleChoiceOfRegimeAndStatus (verifiedApplicableVersion : Prop)
    (acknowledgesInalienableFreeChoiceOfRegimeAndLegalStatus : Prop) : Prop :=
  verifiedApplicableVersion ∧ (acknowledgesInalienableFreeChoiceOfRegimeAndLegalStatus)

/-- E-20.2, s. 3. -/
def politicalStatusChoiceProcedureGate (verifiedApplicableVersion : Prop)
    (conditionOrModeHasEffect determinedByQuebecPeopleThroughOwnPoliticalInstitutions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (conditionOrModeHasEffect → determinedByQuebecPeopleThroughOwnPoliticalInstitutions)

/-- E-20.2, s. 4. -/
def referendumWinningOption (verifiedApplicableVersion : Prop)
    (consultationUnderReferendumAct : Prop) (optionValidVotes totalValidVotes : Nat) : Prop :=
  verifiedApplicableVersion ∧ (consultationUnderReferendumAct ∧ optionValidVotes ≤ totalValidVotes ∧ totalValidVotes / 2 + 1 ≤ optionValidVotes)

/-- E-20.2, s. 5. -/
def democraticExpressionAndElectorQualification (verifiedApplicableVersion : Prop)
    (assemblyMembersElectedByUniversalSecretEqualBallot qualifyingReferendumsUnderReferendumAct electorQualificationsUnderElectionAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (assemblyMembersElectedByUniversalSecretEqualBallot ∧ qualifyingReferendumsUnderReferendumAct ∧ electorQualificationsUnderElectionAct)

/-- E-20.2, s. 6. -/
def constitutionalPrerogativeProtectionDuty (verifiedApplicableVersion : Prop)
    (withinAssignedConstitutionalJurisdiction prerogativeEstablishedToQuebecsAdvantage governmentUpholdsAndDefends : Prop) : Prop :=
  verifiedApplicableVersion ∧ (withinAssignedConstitutionalJurisdiction ∧ prerogativeEstablishedToQuebecsAdvantage → governmentUpholdsAndDefends)

/-- E-20.2, s. 7. -/
def internationalAgreementBindingPrerequisites (verifiedApplicableVersion : Prop)
    (withinQuebecConstitutionalJurisdiction agreementBindingOnQuebec consentFormallyExpressedByAssembly consentFormallyExpressedByGovernment compliesWithApplicableLegislation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (withinQuebecConstitutionalJurisdiction ∧ agreementBindingOnQuebec → compliesWithApplicableLegislation ∧ (consentFormallyExpressedByAssembly ∨ consentFormallyExpressedByGovernment))

/-- E-20.2, s. 8. -/
def frenchLanguageStatutoryStatusAndPromotion (verifiedApplicableVersion : Prop)
    (recognizesFrenchAsOfficialLanguage promotesQualityAndInfluence respectsLongEstablishedEnglishSpeakingRights : Prop) : Prop :=
  verifiedApplicableVersion ∧ (recognizesFrenchAsOfficialLanguage ∧ promotesQualityAndInfluence ∧ respectsLongEstablishedEnglishSpeakingRights)

/-- E-20.2, s. 8.1. -/
def quebecNationalIntegrationModelSource (verifiedApplicableVersion : Prop)
    (sourceChapter : String) : Prop :=
  verifiedApplicableVersion ∧ (sourceChapter = "I-14.02")

/-- E-20.2, s. 9. -/
def territorialAlterationConsent (verifiedApplicableVersion : Prop)
    (territoryOrBoundaryAltered nationalAssemblyConsented : Prop) : Prop :=
  verifiedApplicableVersion ∧ (territoryOrBoundaryAltered → nationalAssemblyConsented)

/-- E-20.2, s. 10. -/
def territorialAdministrationDelegationGate (verifiedApplicableVersion : Prop)
    (delegationToAdministerQuebecTerritory localOrRegionalMandatedEntity authorizedByLaw : Prop) : Prop :=
  verifiedApplicableVersion ∧ (delegationToAdministerQuebecTerritory → localOrRegionalMandatedEntity ∧ authorizedByLaw)

/-- E-20.2, s. 11. -/
def indigenousAndTreatyRightsRecognition (verifiedApplicableVersion : Prop)
    (inExerciseOfQuebecConstitutionalJurisdiction existingAboriginalOrTreatyRightOfQuebecIndigenousNation recognizesRight : Prop) : Prop :=
  verifiedApplicableVersion ∧ (inExerciseOfQuebecConstitutionalJurisdiction ∧ existingAboriginalOrTreatyRightOfQuebecIndigenousNation → recognizesRight)

/-- E-20.2, s. 12. -/
def indigenousRelationsAndDevelopmentUndertaking (verifiedApplicableVersion : Prop)
    (promotesHarmoniousRelations fostersDevelopmentAndEconomicSocialCulturalImprovement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (promotesHarmoniousRelations ∧ fostersDevelopmentAndEconomicSocialCulturalImprovement)

/-- E-20.2, s. 13. -/
def externalParliamentOrGovernmentConstraintBar (verifiedApplicableVersion : Prop)
    (actorIsOtherParliamentOrGovernment diminishesAssemblyPowersAuthoritySovereigntyOrLegitimacy constrainsDemocraticWill : Prop) : Prop :=
  verifiedApplicableVersion ∧ (actorIsOtherParliamentOrGovernment → ¬ (diminishesAssemblyPowersAuthoritySovereigntyOrLegitimacy ∨ constrainsDemocraticWill))

end QuebecLaw.QuebecRightsAndPrerogatives.Provisions001To015
