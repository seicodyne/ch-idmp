### Introduction

The CH-IDMP Implementation Guide defines a harmonised FHIR R5 representation of medicinal product information in Switzerland, based on the ISO Identification of Medicinal Products (IDMP) standards.

The objective of CH-IDMP is to establish a common technical foundation for the structured representation and exchange of medicinal product data among regulatory authorities, pharmaceutical companies, reference data providers, healthcare organisations, and other stakeholders.

CH-IDMP provides reusable FHIR profiles, extensions, terminology bindings, and examples to support consistent and interoperable implementations across the Swiss healthcare and regulatory ecosystem.

The Implementation Guide is being developed through a collaborative initiative coordinated by the IDMP User Group of the Refdata Foundation. Its initial application is intended to support the planned Swiss IDMP pilot project.

The development of CH-IDMP builds upon existing Swiss FHIR initiatives, particularly CH-EPL, while establishing a foundation for broader IDMP use cases.

For further information about the origins, governance, and intended future architecture of CH-IDMP, see [Background and Governance](project.html#background-and-governance).

#### FHIR Resources for IDMP

CH-IDMP is based on HL7 FHIR R5, which provides a comprehensive set of resources for the structured representation of medicinal product information aligned with ISO IDMP.

The following FHIR resources provide the main building blocks for CH-IDMP:

- [MedicinalProductDefinition](https://hl7.org/fhir/R5/medicinalproductdefinition.html) – Identification and description of medicinal products.
- [RegulatedAuthorization](https://hl7.org/fhir/R5/regulatedauthorization.html) – Regulatory authorisations and related information.
- [PackagedProductDefinition](https://hl7.org/fhir/R5/packagedproductdefinition.html) – Packaging and packaged medicinal product information.
- [ManufacturedItemDefinition](https://hl7.org/fhir/R5/manufactureditemdefinition.html) – Manufactured items and their characteristics.
- [AdministrableProductDefinition](https://hl7.org/fhir/R5/administrableproductdefinition.html) – Pharmaceutical products as intended for administration.
- [Ingredient](https://hl7.org/fhir/R5/ingredient.html) – Active and other ingredients of medicinal products.
- [ClinicalUseDefinition](https://hl7.org/fhir/R5/clinicalusedefinition.html) – Clinical indications, contraindications, interactions, and other clinical uses.

CH-IDMP defines Swiss-specific profiles and constraints based on these resources to support consistent medicinal product data exchange.
Substances are currently represented through coded concepts in `Ingredient.substance.code`. A dedicated `SubstanceDefinition` profile is not part of the current CH-IDMP release.
For the technical definitions, see the [Artifacts](artifacts.html) section.

### Documentation

This Implementation Guide defines FHIR R5 profiles, extensions, terminology resources, and implementation guidance for the structured representation and exchange of medicinal product information in Switzerland.

It provides a common technical foundation for Swiss IDMP implementations, including the Swiss IDMP pilot project and future regulatory and healthcare use cases.

The documentation includes:

#### The IDMP implementations

- **[Project Description](project.html):** Project background, objectives, governance, and pilot activities.
- **[Swissmedic IDMP Implementation](smc-idmp.html): Overview of the IDMP implementation by Swissmedic for Switzerland
- **[EMA IDMP Implementation](ema-idmp.html): Introduction of the IDMP implementation by the European Medicines Agency for the European Union.
- **[Swissmedic IDMP Implementation](idmp.html): Introduction of the IDMP implementation by Swissmedic for Switzerland
- **[Artifacts](artifacts.html): FHIR profiles, extensions, terminology resources, and examples.

#### The related projects and standards

- **[FOPH ePL](https://fhir.ch/ig/ch-epl/index.html): Description and summary of the scope ePL project of FOPH (Federal Office of Public Health) 
- **[HL7 FHIR Standard](fhir.html): Short description and explanation of the FHIR standard.
- **[ISO IDMP Standard (ISO 11615)](idmp.html): Introduction into the IDMP standard of ISO.
- **[IDMP and FHIR](fhir-idmp.html): Explanation on how IDMP is represented using FHIR.


<div markdown="1" class="stu-note">
This Implementation Guide underwent an informative ballot by HL7 Switzerland from August 4, 2026, to September 30, 2026. Feedback and change proposals can be submitted through the "Propose a change" link in the footer.

See the [Changelog](changelog.html) for significant changes and the status of open and closed issues.

</div>

**Download**: You can download this implementation guide in the [npm format](https://confluence.hl7.org/display/FHIR/NPM+Package+Specification) from [here](package.tgz).

<!--  **Download**: You can download this implementation guide as an HTML ZIP]from [here](full-ig.zip). -->

### Collaboration

This guide is the product of collaborative work undertaken with participants from:

* [Refdata Foundation Switzerland](https://www.refdata.ch)
* [Astellas Pharma AG Switzerland](https://www.astellas.com/ch/de/)
* [HCI Solutions AG](https://www.hcisolutions.ch)
* [Swiss FHIR Implementers Community](https://www.fhir.ch)
* [HL7 Switzerland](https://www.hl7.ch)
* [eHealth Suisse](https://www.e-health-suisse.ch/startseite.html)
* [Swissmedic](https://www.swissmedic.ch)
* [Federal Office of Public Health](https://www.bag.admin.ch)

### IP Statements

This document is licensed under Creative Commons "No Rights Reserved" ([CC0](https://creativecommons.org/publicdomain/zero/1.0/)).

HL7®, HEALTH LEVEL SEVEN®, FHIR® and the FHIR <img src="icon-fhir-16.png" style="float: none; margin: 0px; padding: 0px; vertical-align: bottom"/>&reg; are trademarks owned by Health Level Seven International, registered with the United States Patent and Trademark Office.

{% include ip-statements.xhtml %}

### Cross Version Analysis

{% include cross-version-analysis.html %}

### Dependency Table

{% include dependency-table.xhtml %}

CH-IDMP currently has no dependency on CH Core because the published CH Core Implementation Guide is based on FHIR R4, whereas CH-IDMP uses FHIR R5. FHIR R5 provides the medicinal product definition resources required for the IDMP representation used in CH-IDMP.

### Globals Table

{% include globals-table.xhtml %}
