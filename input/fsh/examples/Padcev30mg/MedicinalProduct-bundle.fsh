// MP-6829103
Instance: 52ae1101-1e39-4280-b6dc-b505d7501b2b
InstanceOf: CHIDMPBundle
Usage: #example
Title: "Padcev 30 mg, Pulver für ein Konzentrat zur Herstellung einer Infusionslösung (Bundle)"
Description: "Padcev 30 mg, Pulver für ein Konzentrat zur Herstellung einer Infusionslösung: Example of a Bundle"

// Medicinal Product.MPID

* type = #collection
* language = #de-CH
* entry[0]
  * insert bundleEntry(MedicinalProductDefinition, Padcev-30mg-Powder)
* entry[+]
  * insert bundleEntry(DocumentReference, DocRef-FI-Padcev)
* entry[+]
  * insert bundleEntry(RegulatedAuthorization, MA-6829104)
* entry[+]
  * insert bundleEntry(PackagedProductDefinition, PMP-Enfortumabum-vedotinum-30-Powder)
* entry[+]
  * insert bundleEntry(RegulatedAuthorization, MA-68291002)
* entry[+]
  * insert bundleEntry(ManufacturedItemDefinition, MI-Enfortumabum-vedotinum-30-Powder) 
* entry[+]
  * insert bundleEntry(AdministrableProductDefinition, PhP-Enfortumabum-vedotinum-30-Solution)
* entry[+]
  * insert bundleEntry(Ingredient, EnfortumabumVedotinum30)
* entry[+]
  * insert bundleEntry(Ingredient, Histidinum)
* entry[+]
  * insert bundleEntry(Ingredient, HistidiniHydrochloridumMonohydricum)
* entry[+]
  * insert bundleEntry(Ingredient, TrehalosumDihydricum)
* entry[+]
  * insert bundleEntry(Ingredient, Polysorbatum20)
* entry[+]
  * insert bundleEntry(Ingredient, AquaAdIniectabile)
* entry[+]
  * insert bundleEntry(ClinicalUseDefinition, IND-10057352)
* entry[+]
  * insert bundleEntry(Organization, holder-Astellas-Pharma-AG)
* entry[+]
  * insert bundleEntry(Organization, regulator-SMC)