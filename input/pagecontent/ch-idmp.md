### Introduction
This chapter provides an overview on the Data Pipeline of medicinal product information in Switzerland and provided an overview on the planned IDMP/FHIR implementations. 

According to the Federal Council’s response to National Council question No. 22.7054, the introduction of IDMP in Switzerland is planned. Please find the summary below:

The introduction of ISO IDMP in Switzerland is planned, with Swissmedic preparing a stepwise implementation plan in coordination with the relevant stakeholders. Patient safety and medicine safety will be fully maintained throughout the rollout. Measures have already been implemented to ensure compatibility with the European Medicines Agency and other authorities regarding relevant medicinal product data. The possibility of exceptions for veterinary, complementary, or herbal medicines is still under review. At present, the Federal Council expects that neither a revision of the Therapeutic Products Act nor adjustments to the corresponding regulations will be necessary.

- **Schweizer Nationalrat - Antwort des Bundesrates zu IDMP vom 07.03.2022:**/ [https://www.parlament.ch/de/ratsbetrieb/suche-curia-vista/geschaeft?AffairId=20227054](https://www.parlament.ch/de/ratsbetrieb/suche-curia-vista/geschaeft?AffairId=20227054){:target="_blank"}

### Stakeholder
Different stakeholders are involved in the implementation of IDMP and FHIR in Switzerland. The main driver for the implementation of IDMP are:
- Swissmedic
- Federal Office of Public Health
- Refdata Foundation

#### Swissmedic 

**Swissmedic** is the Swiss Agency for Therapeutic Products, responsible for the licensing, supervision, and monitoring of medicinal products in Switzerland. It oversees the entire lifecycle of medicines to protect public health and ensure safety, efficacy, and quality.

##### Swissmedic’s Plans to Introduce IDMP

Swissmedic plans to implement the **ISO Identification of Medicinal Products (IDMP)** standards to enable the unique and consistent identification and description of medicinal products, aligning data and terminology across systems. These standards aim to standardize data exchange and improve data quality, interoperability, and regulatory efficiency. Swissmedic will adapt its forms and systems to comply with IDMP and ensure compatibility with European and international regulatory requirements. The initiative is part of broader efforts to transform Swissmedic’s internal platforms and data processes, including coordination with external stakeholders. Meetings with pilot stakeholder groups began in 2019 and continued in 2023 to inform planning and implementation.

##### Swissmedic IDMP Advisory Group

The **Swissmedic IDMP Advisory Group** is a stakeholder forum that supports the practical implementation of IDMP standards. The group brings together regulators, industry representatives, and other stakeholders to:

- Discuss national IDMP initiatives and harmonize data models and dependencies.
- Share perspectives on Swissmedic’s planned IDMP roadmap and requirements.
- Explore synergies with other data and regulatory initiatives and best practices for interoperability.
- Inform the transformation of Swissmedic’s digital platforms, notably the development of a comprehensive portal for structured data processing.

The Advisory Group serves as a collaborative interface between Swissmedic and external partners, ensuring that implementation plans reflect both regulatory needs and stakeholder insights. 

For more information see: [smc-idmp.html](smc-idmp.html)

#### Federal Office of Public Health (FOPH) 

**The Federal Office of Public Health (FOPH)** is the Swiss federal authority responsible for public health policy, disease prevention, health data infrastructure, and digital transformation in the healthcare sector. It develops national standards, promotes interoperability, and ensures secure, legally compliant health data exchange.

##### FOPH's IDMP/FHIR Initiatives

The Federal Office of Public Health (FOPH) plays an important role in advancing the use of structured medicinal product information in Switzerland, particularly in the context of reimbursement and the Specialities List (SL).

Through the development of the [CH-EPL Implementation Guide](https://fhir.ch/ig/ch-epl/), the FOPH has established FHIR-based specifications for the exchange of medicinal product and reimbursement information.

CH-EPL incorporates FHIR R5 medicinal product resources and IDMP-aligned data structures, providing an important technical foundation for the development of CH-IDMP.

While CH-EPL primarily addresses FOPH-specific reimbursement and publication requirements, CH-IDMP aims to provide a common Swiss foundation for medicinal product information across different regulatory and healthcare use cases.

The two initiatives are therefore complementary, with the long-term objective of enabling specialised Implementation Guides such as CH-EPL to build upon reusable CH-IDMP profiles and terminology resources.

##### ePL Project (Electronic Platform for Benefits)

The FOPH's Electronic Platform for Benefits (ePL) project aims to modernise the management and publication of the Swiss Specialities List and other reimbursement-related information.

The project supports structured data publication and exchange through standardised electronic interfaces, including HL7 FHIR.

The CH-EPL Implementation Guide defines the corresponding technical specifications for FOPH-related use cases, particularly the exchange and publication of reimbursement information.

CH-IDMP builds upon relevant technical achievements of CH-EPL but has a broader scope, addressing the representation and exchange of medicinal product information independently of individual reimbursement processes.

For further information, see the [CH-EPL Implementation Guide](https://fhir.ch/ig/ch-epl/).

#### Refdata Foundation
The Refdata Foundation is a non-profit organization that governs and maintains standardized reference data for the life sciences sector. Its mission is to ensure **consistent, high-quality, and internationally aligned data** for medicinal products, substances, and related entities. Through collaboration with regulatory authorities, industry, and stakeholders, the foundation supports **interoperability, compliance with standards like ISO IDMP, and efficient data exchange** across Switzerland and internationally.

##### Key Features of Refdata
- Central repository for **medicinal product and substance data**
- Supports **ISO IDMP standards** (ISO 11615, ISO 11616, ISO 11238, ISO 11239, ISO 11240)
- Facilitates **data exchange** with regulatory authorities, e.g., Swissmedic, EMA
- Ensures **consistent identifiers, naming, and classifications**
- Provides **structured metadata** for regulatory, clinical, and commercial use

##### IDMP User Group within Refdata
The **IDMP User Group** is a dedicated community within Refdata focusing on the adoption and implementation of IDMP standards. Its role includes:
- Guiding the **stepwise implementation of ISO IDMP** in Switzerland
- Aligning with **international regulatory requirements** (EMA, other authorities)
- Defining **best practices for data modeling and quality assurance**
- Discussing potential **exceptions or special cases**, such as veterinary or complementary medicines
- Coordinating with **stakeholders** to ensure smooth integration into existing systems

The IDMP User Group acts as a bridge between **regulatory authorities, data providers, and implementers**, ensuring that Refdata remains compliant, interoperable, and up-to-date with global standards.

### Data Pipeline
CH-IDMP aims to establish a common FHIR-based representation of medicinal product information that can support interoperability across these different organisations and data exchange processes.

The following datapipeline overview illustrates the dataflow of medicinal product data in the Swiss health landscape. The focus of this FHIR-IG is the datacommunication between Swissmedic (2) and the Marketing Authorisation Holder (1).

The red marked lines indicate all communications planned to be moved to FHIR within the next 5 - 10 years. This includes the following Organisations and steps:

1. Marketing Authorisation Holder
1. Swissmedic (Medicines Regulatory Agency, Switzerland)
1. Federal Office of Public Health
1. RefData Foundation
1. Value-added Data Provider
1. Medical Software Provider
1. Healthcare Provider (Hospitals, Medical Office, Pharmacies, Residential Home)
1. Care Receiver (Patient, Care giver)
1. Health Insurance Companies

The exchange of medicinal product information between these stakeholders is currently supported by different technical solutions and data formats.

Several initiatives are working towards increased adoption of structured data exchange using HL7 FHIR and ISO IDMP principles.

These include:

- **Swissmedic:** Activities towards the adoption of IDMP standards for regulatory medicinal product information.
- **FOPH:** Development of FHIR-based interfaces for the publication and exchange of reimbursement-related medicinal product information through CH-EPL.
- **Refdata Foundation:** Initiatives supporting structured medicinal product reference data and its exchange with healthcare stakeholders.
- **CH-IDMP:** Development of a common technical foundation to support interoperability across these initiatives.

The diagram illustrates the broader Swiss medicinal product information ecosystem. It does not imply that all depicted data flows are already implemented using FHIR or that their implementation is within the scope of the current CH-IDMP release.

{% include img.html img="medicinal-product-data-pipeline-ch.png" caption="Fig. 1: Data Pipeline" width="100%" %}

### Usefull Links
- **Schweizer Nationalrat - Antwort des Bundesrates zu IDMP vom 07.03.2022:**/ [https://www.parlament.ch/de/ratsbetrieb/suche-curia-vista/geschaeft?AffairId=20227054](https://www.parlament.ch/de/ratsbetrieb/suche-curia-vista/geschaeft?AffairId=20227054){:target="_blank"}
- **Swissmedic:** [https://www.swissmedic.ch/swissmedic/de/home/services/submissions/idmp.html](https://www.swissmedic.ch/swissmedic/de/home/services/submissions/idmp.html){:target="_blank"}
- **FOPH ePL official project page:** [https://www.bag.admin.ch/de/elektronische-plattform-leistungen-epl](https://www.bag.admin.ch/de/elektronische-plattform-leistungen-epl){:target="_blank"}
- **Refdata Foundation:** [https://www.refdata.ch/de/](https://www.refdata.ch/de/){:target="_blank"}
