### Introduction

The CH-IDMP initiative aims to support the adoption and harmonisation of Identification of Medicinal Products (IDMP) standards in Switzerland through the development of a common HL7 FHIR R5-based technical foundation.

The initiative originated from a collaborative knowledge-building and pilot project involving Astellas and the Refdata Foundation. Their pioneering contributions helped establish a practical basis for exploring the implementation of IDMP standards in the Swiss healthcare and regulatory environment.

Building upon these initial activities, CH-IDMP has evolved into a broader collaborative initiative involving stakeholders from regulatory authorities, pharmaceutical companies, reference data organisations, and the Swiss FHIR community.

The project aims to facilitate interoperable, structured medicinal product information exchange while supporting both current pilot activities and future regulatory and healthcare use cases.

### Background and Governance

The development of CH-IDMP represents a collaborative effort among Swiss stakeholders to advance the adoption and harmonisation of Identification of Medicinal Products (IDMP) standards in Switzerland.

#### Project Background and Origins

An important technical foundation for this work was established through the development of the [CH-EPL Implementation Guide](https://fhir.ch/ig/ch-epl/), led by the Swiss Federal Office of Public Health (FOPH). CH-EPL introduced a substantial set of FHIR profiles and supporting artefacts relevant to medicinal product information and successfully completed an initial ballot process.

Recognising the value of this existing work, the IDMP User Group of the Refdata Foundation initiated the development of CH-IDMP by reusing and adapting relevant components of CH-EPL. This pragmatic approach enabled the project to build upon an established technical foundation, avoid duplication of effort, and accelerate progress towards a harmonised Swiss implementation of IDMP.

#### Governance and Collaboration

The Refdata Foundation, through its IDMP User Group, currently provides interim coordination of the CH-IDMP initiative, bringing together expertise and contributions from stakeholders across the Swiss healthcare and regulatory ecosystem.

Swissmedic, as the Swiss authority responsible for the authorisation and supervision of therapeutic products, is a key stakeholder in the development and long-term evolution of CH-IDMP. The initiative is intended to support a future governance framework in which Swissmedic can assume a leading role, in alignment with its regulatory responsibilities and in collaboration with the participating organisations.

The development of CH-IDMP reflects the commitment and valuable contributions of all participating stakeholders, including the FOPH, Swissmedic, the Refdata Foundation, Astellas, and the wider Swiss FHIR and IDMP communities. Their combined efforts provide an important foundation for establishing a coherent, interoperable, and sustainable approach to medicinal product information in Switzerland.

#### Relationship to CH-EPL and Future Architecture

The initial version of CH-IDMP was derived from the CH-EPL Implementation Guide developed under the leadership of the FOPH.

As CH-EPL already contained many of the FHIR profiles and supporting artefacts required for representing medicinal product information according to IDMP principles, these components were reused and adapted as the starting point for CH-IDMP.

This approach represents an initial development strategy rather than the intended long-term architecture.

The strategic objective is to establish CH-IDMP as the common Swiss FHIR foundation for medicinal product information, with specialised Implementation Guides, including CH-EPL, building upon and extending this foundation for their respective use cases.

The transition towards this architecture will be coordinated among the participating stakeholders, with particular attention to compatibility, continuity, and the preservation of existing investments.

### Swiss IDMP Pilot Project

The initial Swiss IDMP pilot project provides an opportunity to evaluate the practical implementation of IDMP standards using HL7 FHIR R5.

The pilot explores the structured representation and exchange of medicinal product information, including data preparation, transformation, validation, and exchange between participating organisations.

The following sections illustrate the data elements, information flows, and FHIR exchange structures considered within the pilot project.

These illustrations reflect the pilot-specific implementation context and do not necessarily represent the full scope or future architecture of CH-IDMP.

#### Data Element Counting

The following illustration provides an overview of the number of data elements considered within the pilot project and their distribution along the information flow from the Marketing Authorisation Holder to the participating data processing organisations.

The pilot uses HL7 FHIR-based structures for the representation and exchange of medicinal product information.

{% include img.html img="Dataelements-IDMP-CH.png" caption="Fig. 1: Data Elements in the Swiss IDMP Pilot" width="100%" %}

#### Data Pipeline

The following diagram illustrates the envisaged information flow within the Swiss IDMP pilot project, starting with the Marketing Authorisation Holder and continuing through the participating data processing and reference data organisations.

The diagram also illustrates potential connections with Swissmedic and the Federal Office of Public Health (FOPH), reflecting the broader regulatory and healthcare information landscape.

Swissmedic participates in the initiative in an advisory capacity, contributing its regulatory perspective and supporting alignment with broader Swiss IDMP activities. Direct integration with Swissmedic's regulatory systems is not part of the initial pilot scope.

The data flows shown in the diagram represent the pilot-specific implementation approach and should not be interpreted as a complete or already operational national IDMP infrastructure.

{% include img.html img="Dataflow-IDMP-CH.png" caption="Fig. 2: Data Pipeline of the Swiss IDMP Pilot" width="100%" %}

#### FHIR Bundle Structure

FHIR provides the Bundle resource for grouping related resources into a single exchange unit.

Depending on the intended use case, different Bundle types may be applied. A FHIR document uses a Bundle with `type = document` and requires a Composition resource as its first entry.

For other exchange scenarios, such as collections of related medicinal product resources, a Bundle with `type = collection` may be used.

The following illustration provides a conceptual overview of the relationships between the medicinal product resources exchanged within the Swiss IDMP pilot.

{% include img.html img="Bundle-Authorised-Medicinal-Product.png" caption="Fig. 3: FHIR Bundle Structure for Authorised Medicinal Products" width="100%" %}