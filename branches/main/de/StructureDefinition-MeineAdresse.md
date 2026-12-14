# Meine Adress-Profil - Dies ist mein Übungs-IG v0.1.0

## Datentyp-Profil: Meine Adress-Profil 

**Usages:**

* Use this DataType Profile: [Mein Patienten-Profil](StructureDefinition-MeinPatientenProfil.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/de.gefyra.uebungen|current/StructureDefinition/StructureDefinition-MeineAdresse.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Address](http://hl7.org/fhir/R4/datatypes.html#Address) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Address](http://hl7.org/fhir/R4/datatypes.html#Address) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [Address](http://hl7.org/fhir/R4/datatypes.html#Address) 

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Address](http://hl7.org/fhir/R4/datatypes.html#Address) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-MeineAdresse.csv), [Excel](../StructureDefinition-MeineAdresse.xlsx), [Schematron](../StructureDefinition-MeineAdresse.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "MeineAdresse",
  "url" : "http://gefyra.de/fhir/uebungen/StructureDefinition/MeineAdresse",
  "version" : "0.1.0",
  "name" : "MeineAdresse",
  "title" : "Meine Adress-Profil",
  "status" : "draft",
  "date" : "2026-12-14T11:44:06+00:00",
  "publisher" : "Gefyra GmbH",
  "contact" : [{
    "name" : "Gefyra GmbH",
    "telecom" : [{
      "system" : "url",
      "value" : "https://gefyra.de/"
    }]
  }],
  "description" : "Profil mit einheitlichen Constraints für den Datentyp 'Address'",
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
  },
  {
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  },
  {
    "identity" : "servd",
    "uri" : "http://www.omg.org/spec/ServD/1.0/",
    "name" : "ServD"
  },
  {
    "identity" : "vcard",
    "uri" : "http://w3.org/vcard",
    "name" : "vCard Mapping"
  }],
  "kind" : "complex-type",
  "abstract" : false,
  "type" : "Address",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Address",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Address.use",
      "path" : "Address.use",
      "mustSupport" : true
    },
    {
      "id" : "Address.line",
      "path" : "Address.line",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Address.city",
      "path" : "Address.city",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Address.postalCode",
      "path" : "Address.postalCode",
      "min" : 1,
      "mustSupport" : true
    }]
  }
}

```
