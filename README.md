# Rearhalls
---
Eine kleine Tech-Demo für Mechaniken eines Horror-Spiels

## Programmübersicht
---
Die Leistungsziele können an folgenden Orten überprüft werden:

| **Leistungsziel** | **Wo im Programm?**                                                              | **Wie umgesetzt?**                                                                                                                                                                                                                                                                                                                                                          |
| ----------------- | -------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Konstruktor       | z.B. Player.gd, Lighter.gd, Hand.gd, World.gd usw.                               | Einstellung des Anfangszustands, Verifizierung der Abhängigkeiten (Notiz: `_ready()` ist in der Theorie kein Konstruktor, ist aber in Godot von der Nutzung her äquivalent)                                                                                                                                                                                                 |
| Datenstrukturen   | Hand.gd, Hotbar.gd, World.gd                                                     | Dynamische Arrays wurden verwendet, um Referenzen auf untergeordnete / verwaltete Objekte zu halten                                                                                                                                                                                                                                                                         |
| GUI-Interaktion   | Player.gd, Lighter.gd, Hand.gd                                                   | Benutzer-Steuerungen werden in graphische Änderungen in der Welt übersetzt oder für die Benutzung durch andere graphische Komponenten bereitgestellt/weitergeleitet                                                                                                                                                                                                         |
| MVC               | z.B. Player.gd, Head.gd, Hand.gd, Hotbar.gd, HotbarSlot.gd, BloodOverlay.gd usw. | Der Spieler nimmt Benutzer-Inputs auf und fasst diese in einem Zustand zusammen. Basierend auf diesem Zustand updatet der Spieler die Bewegung und gibt Befehle an den Kopf weiter, welcher die Auf-und-ab-Bewegungen der Hand und der Kamera steuert. Die Hand nimmt den User-Input entgegen, welchen sie an das jetzige Item oder an die Benutzeroberfläche weiterleitet. |

## Deklarationen
---
Alle Dateien im `addons`-Ordner sind von einer dritten Partei. Für den Rest des Projekts ist von einer vollständigen Eigenleistung auszugehen, und wo die Leistung einer dritten Partei vorhanden ist, ist diese immer kreditiert. KI ist in diesem Teil des Projekts ebenfalls nicht benutzt worden.

KI-Unterstützung wurde in dieser `README` verwendet, um die Orthographie zu korrigieren.

Der Prototyp ist inspiriert von:
https://store.steampowered.com/app/1130620/Chillas_Art_Aka_Manto_%E8%B5%A4%E3%83%9E%E3%83%B3%E3%83%88/
https://puppetcombo.itch.io/nun-massacre