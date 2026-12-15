All significant changes to this FHIR implementation guide will be documented on this page.

### Fixes from HL7 Ballot on fhir-idmp issues (October - December 2026)

#### Fixes 15.12.2026
- [#11](https://github.com/seicodyne/ch-idmp/issues/11) / [#21](https://github.com/seicodyne/ch-idmp/issues/21): Further adjustments to SNOMED CT aliases and version references in the marketing status terminology
- [#20](https://github.com/seicodyne/ch-idmp/issues/20): PackagedProductDefinition - Marketing status restricted to Refdata terminology
- [#32](https://github.com/seicodyne/ch-idmp/issues/32): MedicinalProductDefinition - Further refinement of the marketing status binding, removal of SMC and Refdata coding slices, and exclusive use of Refdata terminology
- [#33](https://github.com/seicodyne/ch-idmp/issues/33): Holder and regulator references constrained to the CH IDMP Organization profile
- Updated medicinal product and packaged medicinal product examples to reflect the revised marketing status model
- Updated the Bundle profile and bundle examples to support standalone CH IDMP Organization instances
- Updated Organization examples and their descriptions
- [#34](https://github.com/seicodyne/ch-idmp/issues/34): CH SMC Substance - Alignment with the official UNII CodeSystem URI and correction of the content mode to fragment

#### Fixes 29.10.2026
- [#11](https://github.com/seicodyne/ch-idmp/issues/11) / [#21](https://github.com/seicodyne/ch-idmp/issues/21): Further adjustments to SNOMED CT aliases and version references in the marketing status terminology
- [#20](https://github.com/seicodyne/ch-idmp/issues/20): PackagedProductDefinition - Marketing status restricted to Refdata terminology
- [#32](https://github.com/seicodyne/ch-idmp/issues/32): MedicinalProductDefinition - Further refinement of the marketing status binding, removal of SMC and Refdata coding slices, and exclusive use of Refdata terminology
- [#33](https://github.com/seicodyne/ch-idmp/issues/33): Holder and regulator references constrained to the CH IDMP Organization profile
- Updated medicinal product and packaged medicinal product examples to reflect the revised marketing status model
- Updated the Bundle profile and bundle examples to support standalone CH IDMP Organization instances
- Updated Organization examples and their descriptions

#### Fixes 15.10.2026
- [#21](https://https://github.com/seicodyne/ch-idmp/issues/21): SNOMED CT issues
- [#22](https://https://github.com/seicodyne/ch-idmp/issues/22): Ingredients in AdministrableProductDefinition
- [#28](https://https://github.com/seicodyne/ch-idmp/issues/28): Profiles - Titles
- [#35](https://https://github.com/seicodyne/ch-idmp/issues/35): Artifacts: several CodeSystems, ValueSets and examples share the same title 
- [#39](https://github.com/seicodyne/ch-idmp/issues/39): Profiles - Identifier slicing, removal of unused NamingSystems and aliases, dependency updates and FSH cleanups

#### Fixes 14.10.2026
- [#11](https://https://github.com/seicodyne/ch-idmp/issues/11): Incorrect SNOMED-CT
- [#12](https://https://github.com/seicodyne/ch-idmp/issues/12): Changelog link is displayed twice on the home page
- [#15](https://https://github.com/seicodyne/ch-idmp/issues/15): Typo in the substance text code 86FCX28PTU
- [#18](https://https://github.com/seicodyne/ch-idmp/issues/18): EMA LocID systems
- [#19](https://https://github.com/seicodyne/ch-idmp/issues/19): Issues in NamingSystems
- [#23](https://https://github.com/seicodyne/ch-idmp/issues/23): Many artifact left from CH-EPL
- [#25](https://https://github.com/seicodyne/ch-idmp/issues/25): Clarify the relation with CH-EPL
- [#27](https://https://github.com/seicodyne/ch-idmp/issues/27): Home - STU Note
- [#30](https://https://github.com/seicodyne/ch-idmp/issues/30): GLN Identifier - Constraints 
- [#31](https://https://github.com/seicodyne/ch-idmp/issues/31): Swiss IDMP Implementation
- [#32](https://https://github.com/seicodyne/ch-idmp/issues/32): MedicinalProductDefinition: marketing status value set bound to status instead of marketingStatus.status
- [#36](https://https://github.com/seicodyne/ch-idmp/issues/36): GLN Identifier
- [#37](https://https://github.com/seicodyne/ch-idmp/issues/37): Home: wrong link to the Swissmedic page, missing full-ig.zip, SubstanceDefinition listed without a profile
- [#38](https://https://github.com/seicodyne/ch-idmp/issues/38): Indication IND-10079528: MedDRA code contains the instance id prefix

### Refdata DSTU 1: Updates from new version of Swissmedic [Business Implementation Guide V2.0](https://www.swissmedic.ch/dam/swissmedic/en/dokumente/e-gov/handbook-smc-idmp-implementation-guide.pdf.download.pdf/SMC-IDMP-IG-V2.0.pdf)  (March 2026)

#### Update Profiles
- Chapter 2.1.1: Regulatory Authorisation Type
- Chapter 2.2.3: Marketing Status start date
- Chapter 2.2.4: Marketing Status end date
- Chapter 4.3: Package Item (Container)
- Chapter 4.3.1: Package Item (Container) Type
- Chapter 4.3.2: Package item reference(s)
- Chapter 4.3.3: Manufactured Item reference(s)
- Chapter 5.2.3: Substance reference strength
- Chapter 5.2.3.1: Reference substance
- Chapter 5.2.3.3: Reference strength (Presentation)
- Chapter 5.2.3.4: Reference strength (Concentration)
- Chapter 6.1: Pharmaceutical Product description

#### Update Examples
- PADCEV20
- PADCEV30
- XOSPATA
- COMPREHENSIVE (Full Example Product)

#### Update Identifier
- Chapter 1.1.1: MPID
- Chapter 4.1.1: PCID
- Chapter 2.3 and 2.4: Swiss Location Identifier / Partner Identifier