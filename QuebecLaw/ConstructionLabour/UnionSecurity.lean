namespace QuebecLaw.ConstructionLabour

/-- R-20, s. 108. A union security clause is prohibited when its effect is to
deprive an employee of the right to belong to the representative association of their choice. -/
def constructionUnionSecurityClauseProhibited
    (unionSecurityClause deprivesEmployeeOfChoiceOfRepresentativeAssociation : Bool) : Bool :=
  unionSecurityClause && deprivesEmployeeOfChoiceOfRepresentativeAssociation

end QuebecLaw.ConstructionLabour
