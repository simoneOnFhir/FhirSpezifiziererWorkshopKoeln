Alias: $PlanetExtension = http://fhir.ufp/StructureDefinition/planet

Profile: MeinPatientenProfil
Parent: Patient
Title: "Mein Patienten-Profil"
Description: "Dies ist ein Profil einer Patientenressource für die Übung der Spezifiziererschulung"
* insert Metadaten
* name 1..3 MS
  * given MS
  * family 1.. MS   
* birthDate MS
* address 1.. MS
* address only MeineAdresse
* contact.address only MeineAdresse


Profile: MeineAdresse
Parent: Address
Title: "Meine Adress-Profil"
Description: "Profil mit einheitlichen Constraints für den Datentyp 'Address'"
* insert Metadaten
* use MS
* line 1.. MS
  * ^short = "Adresszeile"
* postalCode 1.. MS
  * ^short = "Postleitzahl"
  * ^comment = "Wichtig für Statistik"
* city 1.. MS
  * ^comment = "Stadt ist wichtig, weil sonst Brief nicht ankommt"
* extension contains $PlanetExtension named planet 1..1 MS and Quadrant named quadrant 1..1 MS
* extension[planet]
  * ^comment = "Angabe zum Planeten ist wichtig für Poststelle"
  * ^short = "Planet der Adresse"


Instance: BeispielPatient1
InstanceOf: MeinPatientenProfil
Description: "Dies ist ein Beispielpatient mit Minimaldaten"
* name[+]
  * family = "Geburtsname"
* name[+]
  * family = "Heckmann"
  * given = "Simone"
* gender = #female  
* address
  * line = "Milchstr. 42"
  * postalCode = "12345"
  * city = "Spöck"  
  * extension[planet].valueString = "Erde"
  * extension[quadrant].valueCode = #alpha


CodeSystem: QuadrantenDerMilchstrasse
Title: "Quadranten der Milchstraße"
Description: "Terminologie zur Codierung der Quadranten der Milchstraße"
* insert Metadaten
* #alpha "Alpha-Quadrant" "Alpha-Quadrant der Milchstraße"
* #beta "Beta-Quadrant" "Beta-Quadrant der Milchstraße"
* #gamma "Gamma-Quadrant" "Gamma-Quadrant der Milchstraße"
* #delta "Delta-Quadrant" "Delta-Quadrant der Milchstraße"  

ValueSet: QuadrantenValueSet
* insert Metadaten
* include codes from system QuadrantenDerMilchstrasse

Extension: Quadrant
Context: Address
* value[x] only code
* value[x] from QuadrantenValueSet (required)

RuleSet: Metadaten
* ^purpose = "Dies ist ein Test"
* ^copyright = "Jeder kann machen, was er will"