Profile: MeinPatientenProfil
Parent: Patient
Title: "Mein Patienten-Profil"
Description: "Dies ist ein Profil einer Patientenressource für die Übung der Spezifiziererschulung"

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
* use MS
* line 1.. MS
* postalCode 1.. MS
* city 1.. MS

