# Representation and devolution to spouses and descendants

[Successions](README.md) · [Coverage home](../../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Lean definitions and checked examples | Publisher date FR / EN |
|---|---|---|---|
| CCQ-1991, art. 661 | Representation without upper depth limit in the direct descending line, including competition with children and cases where all children predeceased or are unworthy. | `article661RepresentationPermitted`, checked a distant descendant and competition. | `19990401` / `19990401` |
| CCQ-1991, art. 662 | Ascendants cannot take by representation. A nearer ascendant excludes a more distant one in the same line. | `article662NearerAscendantExcludes`, `article662RepresentationForAscendantPermitted`; checked exclusion within and across lines. | `19990401` / `19990401` |
| CCQ-1991, art. 663 | Representation among privileged collaterals for a sibling's first-degree descendants, with or without competition, and among ordinary collaterals for more remote descendants of siblings of equal or unequal degrees. | `article663RepresentationDepthQualifies`, checked first and second degrees measured from sibling. | `19990401` / `19990401` |
| CCQ-1991, art. 664 | Renunciation of current succession by proposed represented person bars representation. Renunciation of represented person's succession by representative poses no bar under this provision. | `article664RenunciationAllowsRepresentation`, checked distinction between successions. | `19990401` / `19990401` |
| CCQ-1991, art. 665 | Partition by roots and successive branches, then equal sharing by heads within terminal branch. Computes fractional share along a classified path. | `article665ShareAlongRootPath`, checked a nested branch and a zero-count path. | `19990401` / `19990401` |
| CCQ-1991, art. 666 | Surviving spouse and descendants take one-third and two-thirds respectively. | `article666Shares`, checked both shares. | `19990401` / `19990401` |
| CCQ-1991, art. 667 | Descendants take whole succession when no qualifying spouse. | `article667DescendantsShare`, checked entire share. | `19990401` / `19990401` |
| CCQ-1991, art. 668 | Equal sharing per head when descendants all inherit in same degree in their own right. Sharing by roots when there is representation. | `article668PartitionMethod`, checked both methods. | `19990401` / `19990401` |
| CCQ-1991, art. 669 | Absent representation, closest-degree descendants exclude more remote descendants. | `article669CloserDescendantExcludes`, checked representation exception. | `19990401` / `19990401` |
| CCQ-1991, art. 670 | Parents as privileged ascendants. Siblings and their first-degree descendants as privileged collaterals. | `article670PrivilegedClass`, checked parent, first-degree sibling descendant and a more remote one. | `20220608` / `20220608` |

## Remaining work

Establish family relationships, spouse status, actual degrees, worthiness and effective renunciation. Integrate general conditions of representation and determine who competes, which family branches are eligible and how the rules operate in a complete pedigree. The arithmetic model uses counts on one independently verified path and does not construct or validate the full distribution tree. Apply these shares to actual estate values and coordinate with other devolution rules. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:661)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:661)
· [Model](../../../QuebecLaw/Successions/RepresentationAndDescendants.lean)
· [Examples](../../../QuebecLaw/Successions/RepresentationAndDescendantsExamples.lean)
