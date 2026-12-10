namespace QuebecLaw.HistoricalSharedServices.Provisions075To111

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableHistoricalEditionVerified : Prop

/-- Section 98. Centre succeeds to specified functions and related rights and obligations with government air service exclusion. -/
def sharedServicesCentreSucceedsToCoveredFunctions (c : Context) (functionWithinStatutoryPredecessorClasses governmentAirServiceFunction : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (functionWithinStatutoryPredecessorClasses ∧ ¬ governmentAirServiceFunction)

/-- Section 99. Conditional power to transfer previously held records, documents or property needed for Centre functions. -/
def governmentMayTransferHistoricalMaterial (c : Context) (recordDocumentOrProperty inListedOfficialsPossessionBefore6December2005 neededForSection5Functions withinTransferTerms : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (recordDocumentOrProperty ∧ inListedOfficialsPossessionBefore6December2005 ∧ neededForSection5Functions ∧ withinTransferTerms)

/-- Section 100. Centre succeeds as party without continuance of suit for covered functions. -/
def sharedServicesCentreSucceedsAsParty (c : Context) (listedPredecessorWasParty proceedingConcernsSection98Functions : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (listedPredecessorWasParty ∧ proceedingConcernsSection98Functions)

/-- Section 101. Government air service fund succeeds to the Fonds des services gouvernementaux to extent provided by order. -/
def airServiceFundSuccessionApplies (c : Context) (orderUnderSection101Applies withinSuccessionExtentSpecifiedByOrder : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (orderUnderSection101Applies ∧ withinSuccessionExtentSpecifiedByOrder)

/-- Section 102. Government information fund assets and liabilities transfer to Centre. -/
def governmentInformationFundAssetOrLiabilityTransfers (c : Context) (assetOrLiabilityOfFundEstablishedByOrder1130_96 : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (assetOrLiabilityOfFundEstablishedByOrder1130_96)

/-- Section 103. Reference to General Purchasing Director redirects to Centre absent contrary context. -/
def purchasingDirectorReferenceRedirected (c : Context) (referenceInCoveredInstrument contraryContext : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (referenceInCoveredInstrument ∧ ¬ contraryContext)

/-- Section 104. Existing compulsory purchasing or disposal service users continue to use Centre services until exempted. -/
def centreUseRemainsRequired (c : Context) (subjectToQualifyingDutyOn6December2005 withinSameExtent exemptedByOrder : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (subjectToQualifyingDutyOn6December2005 ∧ withinSameExtent ∧ ¬ exemptedByOrder)

/-- Section 105. Gazette regulation made by Order 1259-97 deemed made under Centre Act section 44. -/
def gazetteRegulationDeemedUnderSection44 (c : Context) (orderNumber orderYear : Nat) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (orderNumber = 1259 ∧ orderYear = 1997)

/-- Section 106. Automatic employee transfer if Conseil du trésor makes decision before December 6, 2006. -/
def staffTransferOccurs (c : Context) (assignedToSection98Functions treasuryBoardDecisionBefore6December2006 : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (assignedToSection98Functions ∧ treasuryBoardDecisionBefore6December2006)

/-- Section 107. Initial-year funding from the Consolidated Revenue Fund to extent set by Government. -/
def initialYearFundingAuthorized (c : Context) (forActPurposes forFiscalYear2005To2006 withinGovernmentDetermination : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (forActPurposes ∧ forFiscalYear2005To2006 ∧ withinGovernmentDetermination)

/-- Section 108. Thirty-day tabling deadlines measured from receipt or resumption. -/
def independentReportTablingTimely (c : Context) (independentReport receivedByTreasuryBoardChair assemblySitting tabledWithin30DaysOfReceipt tabledWithin30DaysOfResumption : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (independentReport ∧ receivedByTreasuryBoardChair ∧ ((assemblySitting ∧ tabledWithin30DaysOfReceipt) ∨ (¬ assemblySitting ∧ tabledWithin30DaysOfResumption)))

/-- Section 109. Chair of Conseil du trésor administers Act in archived version. -/
def chairResponsibleForAdministration (c : Context) (chairOfTreasuryBoard : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (chairOfTreasuryBoard)

end QuebecLaw.HistoricalSharedServices.Provisions075To111
