namespace QuebecLaw.PrivateInternationalLaw

/-- Special-purpose Québec rules retain their application under article 3076. -/
def article3076SpecialQuebecRuleTakesPrecedence
    (quebecRuleInForce applicableByParticularObject : Bool) : Bool :=
  quebecRuleInForce && applicableByParticularObject

def article3077TerritorialUnitTreatedAsState (hasDistinctLegislativeJurisdiction : Bool) : Bool :=
  hasDistinctLegislativeJurisdiction

inductive PersonalLegalSystemBasis where
  | prescribedByStatesRules
  | mostCloselyConnected
  deriving Repr, DecidableEq

/-- Applies where several systems in the designated State govern different categories of people.
The closest-connection branch assumes the absence of applicable designation rules in that State. -/
def article3077PersonalLegalSystemBasis (stateRulesDesignateSystem : Bool) :
    PersonalLegalSystemBasis :=
  if stateRulesDesignateSystem then .prescribedByStatesRules else .mostCloselyConnected

inductive CharacterizationLaw where
  | forumLegalSystem
  | lawOfPropertySitus
  deriving Repr, DecidableEq

def article3078LawForCharacterization (characterizingPropertyAsMovableOrImmovable : Bool) :
    CharacterizationLaw :=
  if characterizingPropertyAsMovableOrImmovable then .lawOfPropertySitus else .forumLegalSystem

def article3078MayConsiderForeignLaw
    (institutionUnknownOrKnownUnderDifferentNameOrContent : Bool) : Bool :=
  institutionUnknownOrKnownUnderDifferentNameOrContent

/-- The decision remains discretionary and considers the provision's purpose and
the consequences of applying it. This predicate checks the statutory gateway. -/
def article3079MayGiveEffectToForeignMandatoryProvision
    (provisionMandatory otherStateCloselyConnected legitimateManifestlyPreponderantInterestsRequire :
      Bool) : Bool :=
  provisionMandatory && otherStateCloselyConnected && legitimateManifestlyPreponderantInterestsRequire

inductive DesignatedForeignRuleKind where
  | internalLaw
  | conflictOfLaws
  deriving Repr, DecidableEq

/-- When Book Ten designates foreign law, the reference excludes renvoi. -/
def article3080IncludedInReference (kind : DesignatedForeignRuleKind) : Bool :=
  kind == .internalLaw

def article3081ForeignProvisionExcluded
    (applicationManifestlyIncompatibleWithInternationalPublicOrder : Bool) : Bool :=
  applicationManifestlyIncompatibleWithInternationalPublicOrder

def article3082BookTenDesignationDisplaced
    (lawDesignatedByBookTen designatedInJuridicalAct
      clearlyOnlyRemotelyConnected clearlyMuchMoreCloselyConnectedToOtherState : Bool) :
    Bool :=
  lawDesignatedByBookTen && !designatedInJuridicalAct && clearlyOnlyRemotelyConnected &&
    clearlyMuchMoreCloselyConnectedToOtherState

end QuebecLaw.PrivateInternationalLaw
