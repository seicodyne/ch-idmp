Profile: CHIDMPClinicalUseDefinitionIndication
Parent: ClinicalUseDefinition
Id: ch-idmp-clinicalusedefinition-indication
Title: "CH IDMP ClinicalUseDefinition Indication"
Description: "Profile of the ClinicalUseDefinition resource for representing an indication."
* . ^short = "CH IDMP ClinicalUseDefinition Indication"

// Clinical particulars
* type = #indication
//* type. ^short = "indication | contraindication | interaction | undesirable-effect"
//* type obeys idmp-cud-1

* subject only Reference(CHIDMPMedicinalProductDefinition)

// Therapeutic Indication
* indication 1..

// Indication as "Disease/Symptom/Procedure"
* indication.diseaseSymptomProcedure.concept 0..
* indication.diseaseSymptomProcedure.concept.coding 0..
* indication.diseaseSymptomProcedure.concept.coding ^slicing.discriminator[+].type = #value
* indication.diseaseSymptomProcedure.concept.coding ^slicing.discriminator[=].path = "system"
* indication.diseaseSymptomProcedure.concept.coding ^slicing.rules = #open
* indication.diseaseSymptomProcedure.concept.coding contains 
    MedDRA 0..1
* indication.diseaseSymptomProcedure.concept.coding[MedDRA].system 1..
* indication.diseaseSymptomProcedure.concept.coding[MedDRA].system = $mdr (exactly)
* indication.diseaseSymptomProcedure.concept.coding[MedDRA].code 1..

// Comorbidity
* indication.comorbidity.concept 1..
* indication.comorbidity.concept.coding 1..
* indication.comorbidity.concept.coding ^slicing.discriminator[+].type = #value
* indication.comorbidity.concept.coding ^slicing.discriminator[=].path = "system"
* indication.comorbidity.concept.coding ^slicing.rules = #open
* indication.comorbidity.concept.coding contains 
    MedDRA 0..1
* indication.comorbidity.concept.coding[MedDRA].system 1..
* indication.comorbidity.concept.coding[MedDRA].system = $mdr (exactly)
* indication.comorbidity.concept.coding[MedDRA].code 1..

// Intended effect 
* indication.intendedEffect from EMAIntendedEffectVS (required)

// Indication and comorbidity codings are sliced by code system.
// MedDRA is used for the defined slices, while open slicing allows
// additional terminology systems, such as SNOMED CT, where applicable (e.g. used by FOPH).