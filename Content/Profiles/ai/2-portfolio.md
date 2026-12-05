# Portfolio

## Projektübersicht

- **AI & Agents**
  - [Trusted Agent Platform](#trusted-agent-platform)
    Security- und Compliance-Layer für Agent Skills und MCP-Server
  - [Berechtigungskonzept für KI-Agenten](#berechtigungskonzept-für-ki-agenten-bei-einer-deutschen-versicherung)
    Agent-Governance und Policy as Code bei einer Versicherung (Azure und GCP)
  - [MCP Gateway bei einer Bank](#api-management-bei-einer-deutschen-bank)
    API-Anbindung für KI-Agenten
  - [24/7-Betrieb mit KI-Prognosen](#api-gateway-betrieb-mit-ki-gestützter-fehlererkennung)
    KI-gestützte Fehlererkennung im Third-Level-Support

- **Cloud & API-Management**
  - [API-Proxy bei einer Bank](#api-management-bei-einer-deutschen-bank)
    Apigee X auf Azure und GCP, inklusive MCP Gateway

- **POS & Observability**
  - [EDEKA - Observability PoC](#observability-edeka-poc)
    Integration der Gebit-Kassenlösung für EDEKA
  - [EDEKA - Kassensoftware Integration](#edeka-pos-integration)
    Integration der Gebit-Kassenlösung für EDEKA

- **IoT**
  - [regenfass.eu](#regenfasseu) IoT Smart-Home-Eigenprodukt
    - [CoffeeBin](#coffeebin) Datenvisualisierung und Analytics
    - [Digitaler Agenturkicker](#digitaler-agenturkicker) IoT Multichannel

- **App-Entwicklung**
  - [Flughafen Leipzig/Halle Nachbarschaftsportal](#lej-nachbarn-app) App-Entwicklung
  - [Tap!Tap!](#tap-tap) App-Entwicklung
  - [CamFight](#camfight) Mobile Web App

- **Webentwicklung**
  - [kieks.me](#kieksme) Consulting- und Freelance-GbR
  - [AIDA board portal](#aida-board-portal) Gästeportal für AIDA Cruises
  - [dynamo-dresden.de](#dynamo-dresdende) High-Performance-Webanwendung
  - [Blugento](#blugento) Docker, Marketing-Automation, AWS

- **Desktop** (PWA)
  - [KiTa Tagesplaner](#kita-tagesplaner) PWA-App

- **CI/CD**
  - [Universal Mucis - Shop-Manager](#universal-music--shop-manager) Schulungen, Docker, CI/CD, Cloud (AWS, Azure)
  - [Flughafen Leipzig/Halle Nachbarschaftsportal](#lej-nachbarn-app) App-Entwicklung

- **[Weitere Projekte](#weitere-projekte)**
  - [Bashlight](#bashlight) Kommandozeilen-Erweiterung

---

## AI & Agents

<!-- TODO(AI): Weitere AI-Projekte (Agent-Consulting bei Thinkport, Kunden,
     Technologien) ergänzen, sobald geliefert. -->

### Trusted Agent Platform

<!-- TODO(AI): Zeitraum (Start/Live-Gang), Einsatzort und messbares Ergebnis
     ergänzen. Belegt: Konzept (Confluence) und Aussage von André, dass die
     Plattform live ist. Der geplante Talk zu Skill Security hat noch keinen
     Termin und bleibt unerwähnt. -->

Als Grundlage für den sicheren Einsatz von KI-Agenten in regulierten Branchen
habe ich eine **Trusted Agent Platform** konzipiert: ein Security- und
Compliance-Layer für **Agent Skills und MCP-Server**. Die Plattform ist live.

**Meine Aufgaben:** Konzeption und fachliche Ausarbeitung.

### Berechtigungskonzept für KI-Agenten bei einer deutschen Versicherung

#### 11/2026 – heute

<!-- TODO(AI): Rolle und Ergebnis ergänzen (Confluence-Stand: Entwurf
     bzw. in Arbeit, nichts als umgesetzt darstellen). Herstellernamen der
     Governance-Produkte (Airia, SailPoint, Netskope, Aembit) nur nach
     Freigabe durch André nennen; bis dahin generisch formuliert. -->

Für eine Versicherung in Deutschland konzipiere ich die **Governance und
Autorisierung von KI-Agenten**: Welche Rechte erhalten Agenten in den Systemen
des Unternehmens, und wie bleibt ihr Handeln kontrollierbar? Zielplattformen
sind **Azure und GCP** mit einem einheitlichen API- und MCP-Gateway.

**Meine Aufgaben:**

- Entscheidungsgrundlage für Agent-Governance und -Autorisierung (Agent-Inventar,
  Lebenszyklus, Laufzeit-Policies bei Tool- und MCP-Aufrufen, Human-in-the-Loop,
  Audit-Nachweise) im Vergleich einer Komplettplattform mit einem Ansatz aus
  Berechtigungsmanagement plus Gateway
- Policy-as-Code-Konzept mit zentralem Policy Decision Point; die Gateways
  setzen die Entscheidungen durch, Regeln liegen versioniert als Code vor
- Gateway-Konzept auf Azure (APIM) und GCP (Apigee Hybrid), ausgerollt mit
  Terraform
- Sicherheitsarchitektur für Agentic Coding (Ist-Stand und Zielbild)

| Technologische Highlights  |                                           |
|----------------------------|-------------------------------------------|
| OPA, Cedar, AuthZEN        | Policy as Code, Policy Decision Point     |
| Azure API Management       | API- und MCP-Gateway auf Azure            |
| Apigee Hybrid              | API- und MCP-Gateway auf GKE/AKS          |
| Azure AI Foundry, Vertex AI | KI- und Agentenplattformen               |
| Terraform                  | Infrastructure as Code                    |

### API-Gateway-Betrieb mit KI-gestützter Fehlererkennung

#### 11/2024 – 07/2025

Sicherstellung des 24/7-Betriebs des zentralen API-Gateways im
Third-Level-Support für einen Kunden der Lebensmittelbranche. Log-Analyse und
KI-gestützte Prognosen dienten der frühzeitigen Fehlererkennung.

**Meine Aufgaben:** Autoscaling und Betrieb der Kubernetes-Workloads mit KEDA,
Überwachung der Solace-Topics und Incident Management, Log-Analyse und
KI-gestützte Prognosen, telefonischer Ansprechpartner für die Zentrallager.

| Technologische Highlights |                           |
|---------------------------|---------------------------|
| Kubernetes, KEDA          | Autoscaling und Betrieb   |
| Solace                    | Messaging, Topic-Monitoring |
| AI/Prognose-Tools         | Frühzeitige Fehlererkennung |

## Cloud & API-Management

### API-Management bei einer deutschen Bank

#### 08/2025 – heute

Für eine Bank in Deutschland richte ich eine neue API-Management-Schicht auf Basis
von **Apigee X** ein, als API-Proxy auf **Azure** und **GCP**. Die Anforderungen an
IT-Sicherheit, Performance und Compliance sind hoch. Cloud-Prototypen auf beiden
Plattformen dienen der Bewertung der besten Zielplattform.

**Meine Aufgaben:** Aufbau und Konfiguration der API-Management-Schicht unter
Einhaltung der regulatorischen und sicherheitsrelevanten Vorgaben,
Cloud-Prototypen auf Azure und GCP, Automatisierung der Infrastruktur mit
Terraform (Infrastructure as Code), Last- und Performancetests mit Locust,
Aufbau eines **MCP Gateways**, über das KI-Agenten APIs der Bank nutzen können.

| Technologische Highlights |                                        |
|---------------------------|----------------------------------------|
| Apigee X                  | API-Management und API-Proxy           |
| Azure, GCP                | Prototypen zur Plattformbewertung      |
| Terraform                 | Infrastructure as Code                 |
| Locust                    | Last- und Performancetests             |
| MCP Gateway               | Anbindung von APIs an KI-Agenten       |

<!-- TODO(AI): MCP Gateway: Details und Ergebnis ergänzen (welche APIs, welche
     Agenten, Zeitraum des MCP-Teils, Stand). Bisher belegt: nur "MCP Gateway". -->

## Consulting

### KiTa Tagesplaner

#### 2020 - 2021

![KiTa Tagesplaner](Media/Portfolio/kita-tagesplaner.png)

Erzieherinnen und Erziehern soll ein Werkzeug an die Hand gegeben werden, um
den Tagesablauf in der Kita mit Bildern zu beschreiben. Die Bilder können per
Drag-and-Drop ausgewählt und sortiert werden. Zusätzliche Textfelder können
eingefügt werden.

Die **Technologie-Highlights** sind _Vue.js_ im Frontend mit _jspdf_ für die
Erstellung von PDFs. Es handelt sich um eine einseitige Anwendung, die ohne
Internetverbindung genutzt werden kann und auf Desktop-Geräten installierbar
ist. Die Anwendung erkennt den bevorzugten Lichtmodus des Systems und ändert
das Styling in den _Dunkelmodus_, wenn dieser aktiviert ist. Sie verwendet
benutzerdefinierte Eigenschaften. Für das Backend habe ich auch eine _REST-API_
mit _OpenAPI_ erstellt. [fastify](https://www.fastify.io/) war meine Wahl für
das Framework.

**Meine Aufgaben:** Full-Stack-Entwicklung, Projektmanagement,
Softwarearchitektur, Kundenbetreuung.

| Technik-Highlights                 |                                              |
|------------------------------------|----------------------------------------------|
| [Vue.js][vue.js]                   | Mobile App mit der Vuetify-Komponentenbibliothek |
| [fastify][fastify]                 | Backend-Framework für Node.js                |
| [jspdf][jspdf]                     | PDF-Erzeugung                                |
| [OpenAPI][openapi]                 | REST-API-Generierung und Dokumentation       |
| [Heroku][heroku]                   | Bereitstellung einer REST‑API                |

| Links                              |                                                                  |
|------------------------------------|------------------------------------------------------------------|
| App                                | <https://kita-tagesplaner.onrender.com>                          |
| Repository der App                 | <https://github.com/NULLzuEINS/kindergarten-day-planner-app>     |
| Repository des Services            | <https://github.com/NULLzuEINS/kindergarten-day-planner-service> |

## Projektleitung

### Observability EDEKA PoC

#### 2023

EDEKA möchte mehr Transparenz in seine Prozesse bringen. Viele Microservices
laufen in einem Orchester ohne Dirigenten. Mit der Observability-Plattform
wird es möglich, die Prozesse zu überwachen und bei Bedarf zu
intervenieren. In diesem PoC galt es, den Nachweis der Machbarkeit zu liefern,
dass OpenTelemetry im SAP‑Kontext eingesetzt werden kann.

**Meine Aufgaben** waren die Team- und Projektleitung. Ich habe die
Softwarearchitektur entwickelt und die Installation der Software auf den
Demonstrationsservern durchgeführt.

Die **Technologie-Highlights** sind _OpenTelemetry_ zur Überwachung der
Prozesse, _Jaeger_ zur Visualisierung der Traces und _Prometheus_ zur
Überwachung der Systeme sowie die Visualisierung von Traces, Metriken und Logs
in [DataDog][datadog].

| Technologische Highlights          |                |
|------------------------------------|----------------|
| [OpenTelemetry][opentelemetry]     | Im SAP‑Kontext |
| [Jaeger][jaeger]                   | Tracing        |
| [Prometheus][prometheus]           | Monitoring     |
| [DataDog][datadog]                 | Observability  |

### kieks.me

#### 2025 – heute

**[kieks.me][kieksme]** ist eine Consulting- und Freelance-GbR für
Web-Entwicklung, SaaS-Websites, Corporate Design und Landing Pages,
die ich 2025 mitgegründet habe.

**Meine Aufgaben:** Mitgründer, Softwarearchitektur, Full-Stack-Entwicklung.

| Technologische Highlights |                           |
|---------------------------|---------------------------|
| [TypeScript][typescript]  | Frontend & Backend        |
| [Vue.js][vue.js]          | Frontend-Entwicklung      |
| [Node.js][nodejs]         | Backend-Entwicklung       |

| Links   |                         |
|---------|-------------------------|
| Website | <https://kieks.me/>     |

---

### AIDA board portal

#### 2013-2016

![AIDA Bordportal](Media/Portfolio/aida-bordportal.png)

Das AIDA‑Bordportal ist auf AIDA‑Schiffen installiert und dient Gästen und
Besatzung zur Orientierung und zur Buchung von Ausflügen und Restaurantplätzen.
Es ist optimiert für TV, Mobile und spezielle Displays in den Gängen.

**Meine Aufgaben** waren die Team- und Projektleitung, die Installation der
Software auf dem Schiff und die Erstellung eines Demosystems.

Die **Technologie-Highlights** sind die Unterstützung von _Low‑Power‑Hardware_
(LG TV), _Kartenleser_ zum Einloggen in Benutzerkonten, Bedienung über
_Fernbedienung_, Erstellung und Aktualisierung einer Chrome‑Erweiterung aus der
Ferne, _verschiedene APIs_ auf dem Schiff (Restaurants, Ausflüge,
Terminbuchungen …)

| Technologische Highlights          |                                    |
|------------------------------------|------------------------------------|
| [Docker-Registry][docker-registry] | auf GitLab                         |
| [Docker Compose][docker-compose]   | für verschiedene Environments      |
| [AWS ECS][aws-ecs]                 | für das Container‑Deployment       |
| [AWS EC2][aws-ec2]                 | für das Container‑Deployment       |
| [AWS EFS][aws-efs]                 | zum verteilten Speichern von Daten |
| [AWS RDS][aws-rds]                 | zum Datenbank‑Deployment           |
| [Concourse CI][concourse-ci]       | als Pipeline‑Tool für CI/CD        |

| Links |                                    |
|-------|------------------------------------|
| Demo  | (nicht öffentlich verfügbar)       |

### dynamo-dresden.de

#### 2014 - 2015

![Dynamo Dresden Website](Media/Portfolio/dynamo-dresden.png)

Als technischer Leiter war ich für die Planung verantwortlich. Ich war Teil
des Pitches. Außerdem war ich verantwortlich für Lasttests und
Leistungsverbesserungen.

| Technologische Highlights                |                         |
|------------------------------------------|-------------------------|
| [Varnish][varnish]                       | Reverse Proxy           |
| [Edge Side Includes][edge-side-includes] | Edge Side Includes      |
| [Load Testing][jmeter]                   | Lasttests mit JMeter    |
| [TYPO3][typo3]                           | TYPO3 CMS               |

| Links                                                     |                                                              |
|:----------------------------------------------------------|--------------------------------------------------------------|
| Website                                                   | <https://www.dynamo-dresden.de>                              |
| Chrome Extensions Dynamo                                  | <https://chrome.google.com/webstore/search/dynamo%20dresden> |

## Softwareentwicklung

### EDEKA POS Integration

#### 2023 - `now()`

Der Kunde beauftragte die Gebit mit der Integration der Kassenlösung in die
EDEKA‑Infrastruktur und beauftragte Thinkport als technischen Dienstleister.

Die **Technologie-Highlights** sind **Flutter** für die App‑Entwicklung,
**Java** für die Backend‑Entwicklung und **Docker** für die Bereitstellung der
Anwendung. **OpenTelemetry** wird für die Observability eingesetzt.

| Technologische Highlights      |                              |
|--------------------------------|------------------------------|
| [Flutter][flutter]             | Frontend‑Entwicklung         |
| [Java][java]                   | Backend‑Entwicklung          |
| [Kubernetes][kubernetes]       | Bereitstellung der Anwendung |
| [OpenTelemetry][opentelemetry] | Observability                |

### LEJ Nachbarn App

#### 2022

![LEJ Nachbarn App](Media/Portfolio/lejn-store-ios.png)

Der Kunde Flughafen Leipzig/Halle suchte eine Möglichkeit, mit seinen direkten
Nachbarn auf digitalem Weg ins Gespräch zu kommen. Mein Part war die Umsetzung
der App‑Variante. **React Native** zeigt hier seine Stärken, da die App für
iOS und Android entwickelt werden konnte und somit die Kosten für die
Entwicklung deutlich gesenkt werden konnten.

Durch das Senden von Push‑Benachrichtigungen können die Nutzer über neue
Nachrichten informiert werden. Die App ist in der Lage, die Benachrichtigungen
auch im Hintergrund zu empfangen und zu verarbeiten.

**Technologie-Highlights:** Ich habe _React Native_ mit [Expo][expo]
verwendet, um die App zu erstellen. Ich habe viel über die Richtlinien und
Anforderungen des _Google Play Store_ gelernt.

![LEJN Pipeline](Media/Portfolio/lejn-pipeline.png)

Teil des Projektes war die Erstellung einer CI/CD‑Pipeline. Die Pipeline habe
ich mit GitLab CI erstellt. Sie enthält die folgenden Schritte:

1. Build der App
2. Testen der App
3. Deployment der App auf Expo _(Bereitstellung einer Review‑App bei Merge‑Requests)_
4. Deployment der App auf Google Play Store
5. Deployment der App auf Apple App Store

| Technologische Highlights              |                                  |
|----------------------------------------|----------------------------------|
| [React Native][react-native]           | auf GitLab                       |
| [Expo][expo]                           | zur App‑Entwicklung im Browser   |
| [Google Play Store][google-play-store] | Veröffentlichung der Anwendung   |
| Push‑Benachrichtigungen                | Push‑Benachrichtigungen mit Expo |

| Links             |                                                                        |
|-------------------|------------------------------------------------------------------------|
| Google Play Store | <https://play.google.com/store/apps/details?id=com.netresearch.portal> |
| Apple AppStore    | <https://apps.apple.com/de/app/lej-nachbarn/id1620877158?uo=4>         |

### Tap! Tap

#### 2020

![Tap! Tap! Play store](Media/Portfolio/tap-tap.png)

Dies ist ein **React Native** Game‑Experiment. Ein Bildschirm – zwei Spieler.
Mit jedem Klick auf den Button wird der Button größer und der Button des
Gegners kleiner. Man gewinnt, wenn der eigene Button die gesamte Spielfläche
abdeckt. Inspiriert wurde ich von einem Spiel, das wir in der Schule auf
unseren Taschenrechnern gespielt haben.

**Technologie-Highlights:** Ich habe _React Native_ mit [Expo][expo]
verwendet, um die App zu erstellen. Ich habe viel über die
Richtlinien/Anforderungen des _Google Play Store_ gelernt.

| Technologische Highlights              |                                |
|----------------------------------------|--------------------------------|
| [React Native][react-native]           | auf GitLab                     |
| [Expo][expo]                           | zur App‑Entwicklung im Browser |
| [Google Play Store][google-play-store] | Veröffentlichung der Anwendung |

| Links             |                                                                          |
|-------------------|--------------------------------------------------------------------------|
| Website           | <https://taptap.andrelademann.de>                                        |
| Repository        | <https://github.com/vergissberlin/tap-tap->                              |
| Google Play Store | <https://play.google.com/store/apps/details?id=com.vergissberlin.taptap> |

### Bashlight

![Bashlight](Media/Portfolio/bashlight.png)

Eine Erweiterung der Kommandozeilen‑Eingabeaufforderung, die unter anderem den
Git‑Zweig und den Git‑Status anzeigt. Inzwischen gibt es andere,
bessere Open‑Source‑Projekte zu diesem Thema. Aus diesem Grund habe ich das
Projekt archiviert.

| Technologische Highlights |                                    |
|---------------------------|------------------------------------|
| [bash scripting][bash]    | Prompt, Git, Testing, Auto‑Update  |

| Links         |                                              |
|---------------|----------------------------------------------|
| Dokumentation | <http://vergissberlin.github.io/bashlight/>  |
| Repository    | <https://github.com/vergissberlin/bashlight> |

### regenfass.eu

#### 2024 – heute

**regenfass.eu** ist ein IoT-Eigenprodukt für Smart-Home-Anwendungen. Das
Produkt verbindet Hardware-Sensoren mit einer Cloud-basierten Datenplattform
zur Überwachung und Steuerung von Smart-Home-Komponenten.

**Meine Aufgaben:** Produktentwicklung, Softwarearchitektur, IoT-Integration,
Dokumentation.

| Technologische Highlights      |                              |
|--------------------------------|------------------------------|
| IoT / Mikrocontroller          | Hardware-Integration         |
| [OpenTelemetry][opentelemetry] | Observability                |

| Links         |                              |
|---------------|------------------------------|
| Dokumentation | <https://docs.regenfass.eu/> |

---

### CoffeeBin

#### 2020

![img.png](Media/Portfolio/coffee-bin-nodered.png)

Big‑Data‑Applikation zur Erfassung von Kaffee‑Trink‑Daten bei
[Netresearch DTT GmbH][netresearch]. Die Daten werden in einer zeitbasierten
Datenbank gespeichert.
Das Interessante daran ist, welche Schlüsse man aus den zunächst banal
erscheinenden Daten ziehen kann. Setzt man die Daten in Beziehung zu anderen
Daten wie der Anzahl der Tickets in JIRA, lässt sich so eventuell ein
Stresslevel ablesen. Mit dem Fachgebiet der Datenanalyse beschäftige ich mich
vor allem in meiner Freizeit.

**Technologische Highlights:** Neben der Entwicklung in C++ zur Erfassung der
Daten kam hier Node‑RED zur Steuerung und Verarbeitung der Datenströme zum
Einsatz. Die Speicherung erfolgt in der zeitbasierten Datenbank InfluxDB und
die Visualisierung mit Grafana.

![Camp Fight Prototyp](Media/Portfolio/coffee-bin.png)

| Technologische Highlights         |                                                                                                      |
|-----------------------------------|------------------------------------------------------------------------------------------------------|
| [Tasmota][tasmota]                | C++ zur Erfassung der Daten                                                                          |
| [Node‑RED][node-red]              | zur Steuerung von Events und Versenden von Nachrichten an Twitter und den firmeninternen Slack‑Chat |
| [InfluxDB][influxdb]              | zeitbasierte Speicherung der Daten                                                                   |
| [Grafana][grafana]                | zur Visualisierung der Daten                                                                         |

### CamFight

#### 2017

![Camp Fight Prototyp](Media/Portfolio/cam-fight.png)

Web‑App erstellt für ein Team‑Event. Es handelt sich um eine digitalisierte Form
einer [Fotorallye](http://www.games-wiki.org/wiki/Photo_rally/). Die
Teilnehmenden werden nach dem Zufallsprinzip einem Team zugewiesen und müssen
innerhalb einer bestimmten Zeit Aufgaben lösen. Das Ergebnis jeder Aufgabe ist
immer ein Foto, das am Ende zur Siegerermittlung dient. Entstanden als
F&E‑Projekt innerhalb einer Woche.

Das Besondere dabei war, dass wir zu zweit nur vier Tage Zeit hatten, um die App
zu realisieren. **Rapid Prototyping** mit Papierprototypen und Figma direkt mit
dem Kunden. **Meine Aufgaben waren** die Erstellung der App, des Frontends, das
Projektmanagement, die Softwarearchitektur und der Kundensupport.

**Technologische Highlights** waren Vue.js im Frontend mit Vuetify als
Komponentenbibliothek, surge.sh als statischer Dateiserver mit Travis CI für die
Deployment‑Automatisierung, eine REST‑API mit PHP‑Backend und Postman als
Dokumentationstool sowie Amazon S3 für Benutzer‑Uploads. Die App war auf
mobilen Geräten installierbar. Derzeit wird sie nicht aktiv weiterentwickelt.

| Technologische Highlights        |                                                   |
|----------------------------------|---------------------------------------------------|
| [Heroku][heroku]                 | Deployment der REST‑API                           |
| [Vue.js][vue.js]                 | Mobile App mit der Vuetify‑Komponentenbibliothek  |
| [Vuetify][vuetify]               | Komponentenbibliothek für Vue.js                  |
| [AWS S3][aws-s3]                 | Zum Upload der Fotos durch die Nutzer             |
| [Travis CI][travis-ci]           | als Pipeline‑Tool für CI/CD                       |
| [Postman][postman]               | API‑Dokumentation                                 |

| Links                            |                                              |
|----------------------------------|----------------------------------------------|
| App                              | <https://cam-fight.surge.sh>                 |
| Repository                       | <https://github.com/vergissberlin/cam-fight> |
| Prototype                        | <https://marvelapp.com/prototype/ahg35jj>    |

### Digitaler Agenturkicker

#### 2015 - 2016

![Digitaler Agenturkicker PiBall Header](Media/Portfolio/piball-header.png)

![Digitaler Agenturkicker PiBall](Media/Portfolio/piball.png)

Die Digitalisierung des Agentur‑Kickers ist ein _Multichannel‑Experiment_,
das im Rahmen meiner Research‑&‑Development‑Zeit bei der [Netresearch DTT
GmbH][netresearch] entstanden ist. Ziel war es, möglichst viele Ausspielkanäle
mit einer zentralen Datenbasis zu bedienen. Zusätzliche Herausforderungen waren
hier die Hardwarekomponenten und das Flottenmanagement mit Belana für
„dockerisierte“ Anwendungen. Im Rahmen der Entwicklung habe ich mich mit vielen
neuen Technologien auseinandergesetzt, was mir große Freude bereitete. Das
Projekt unterstreicht mein starkes Interesse an der Entwicklung von Software und
Hardware.

| Technologische Highlights                                 |                                                                                                                                                                    |
|-----------------------------------------------------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| [Docker][docker]                                          | auf einer ARM‑Architektur                                                                                                                                          |
| [Vue.js][vue.js]                                          | Mobile App mit der Vuetify‑Komponentenbibliothek                                                                                                                  |
| [Python][python]                                          | zum Ansprechen von Hardware‑Komponenten                                                                                                                            |
| [Google Firebase][google-firebase]                        | zur Authentifizierung und Nutzung der Echtzeit‑Datenbank                                                                                                           |
| [Google Chrome Extension][google-chrome-extension-piball] | zur Anzeige der Ergebnisse direkt im Browser und zum Auslösen von Benachrichtigungen. Verfügbar im [Chrome Web Store][google-chrome-extension-piball].            |
| [Ionic Framework][ionic-framework]                        | zur Erstellung einer nativen App für iOS und Android                                                                                                               |
| [Belana.io][belana.io]                                    | Flottenmanagement der dockerisierten Anwendung                                                                                                                    |
| [Node‑RED][node-red]                                      | zur Steuerung von Events und Versenden von Nachrichten an Twitter und den firmeninternen Slack‑Chat                                                               |

[google-chrome-extension-piball]: https://chrome.google.com/webstore/detail/piball/ejahllipniehmpdjkfjmhhadeeamdebh?authuser=1&gclid=Cj0KCQiAqvaNBhDLARIsAH1Pq53cYjAiaEGVxuANGCggDpF6nSdgcij-7fla8VVSs3KuESNg-YiemskaAgZREALw_wcB

| Links                                                     |                                                      |
|-----------------------------------------------------------|------------------------------------------------------|
| Präsentation                                              | <https://prezi.com/khpva--2yv25/foosball/?present=1> |
| GitHub Repository                                         | <https://github.com/vergissberlin/piball>            |
| Web interface                                             | <https://vivid-fire-2266.web.app>                    |

### Blugento

#### 2017 - 2018

![blugento](Media/Portfolio/blugento.png)

Blugento ist ein Verwaltungssystem für Docker‑Anwendungen. Hiermit ist es
möglich, auf entfernten Servern Docker‑Images zu starten, zu konfigurieren,
anzupassen, zu aktualisieren und zu stoppen. Durch die eingebaute Web‑Konsole
ist es auch möglich, das System aus der Ferne zu debuggen.

Environments können durch die Nutzer verwaltet werden. Die Server können in der
Cloud oder lokal aufgesetzt werden. Durch ein
Benutzer‑Rechte‑System ist es möglich, auch Kunden Zugriff auf die Anwendung zu
gewähren. Mit _blugento_ können im Handumdrehen Demo‑Instanzen
hochgefahren sowie Systeme für den Live‑Betrieb verwaltet werden.

| Technologische Highlights                                 |                                                                         |
|-----------------------------------------------------------|-------------------------------------------------------------------------|
| [Docker‑API][docker]                                      | Starten und Stoppen von Anwendungen auf Remote‑Systemen                 |
| [Docker‑Registry][docker-registry]                        | selbst gehostet auf GitLab                                             |
| [Docker Compose][docker-compose]                          | für verschiedene Environments                                           |
| [Concourse CI][concourse-ci]                              | als Pipeline‑Tool für CI/CD                                             |
| [GraphQL][graphql]                                        | mit [Apollo.js][apollojs] zur Bereitstellung nutzerbasierter Daten      |
| [Travis CI][travis-ci]                                    | als Pipeline‑Tool für CI/CD                                             |
| [Vue.js][vue.js]                                          | Mobile App mit der Vuetify‑Komponentenbibliothek                        |
| [Autopilot Marketing Automation][autopilot]               | Marketing‑Automatisierung und Nutzerunterstützung                        |
| [Hubspot Marketing Automation][hubspot]                   | Marketing‑Funnel für Beta‑Tester                                        |
| [Sphinx][sphinx]                                          | Bereitstellung einer Dokumentation                                      |

| Links                                                     |                            |
|-----------------------------------------------------------|----------------------------|
| Website                                                   | <https://blugento.com>     |
| App                                                       | <https://app.blugento.com> |

## DevOps

### Universal Music – Shop Manager

#### 2018-2019

![Universal Music](Media/Portfolio/umg.png)

Mit der entwickelten Software ist es dem Kunden UMG möglich, umgehend neue
Magento‑Webshops für seine Klienten aufzusetzen und zu gestalten, ohne dafür
Entwickler beauftragen zu müssen.

Innerhalb eines internationalen Teams (Australien, USA, Indien) war ich für das
Release‑Management des von mir verwalteten Docker‑Basis‑Images für die
[UMG][umg]‑Shops verantwortlich. Ich stellte dem Kunden und dem Team eine
eigene Version des Images mit einer eigenen Softwarebasis bereit. Diese Software
basiert auf [Docker Compose][docker-compose] und wurde mit einer eigenen
Docker‑Registry verwaltet. Die stetige Weiterentwicklung des dabei verwendeten
Docker‑Images gehörte zu meinen Aufgaben.

Ich gab dem Team und dem Kunden Schulungen zur Verwendung der entwickelten
Software.

| Technologische Highlights          |                                    |
|------------------------------------|------------------------------------|
| [Docker‑Registry][docker-registry] | auf GitLab                         |
| [Docker Compose][docker-compose]   | für verschiedene Environments      |
| [AWS ECS][aws-ecs]                 | für das Container‑Deployment       |
| [AWS EC2][aws-ec2]                 | für das Container‑Deployment       |
| [AWS EFS][aws-efs]                 | zum verteilten Speichern von Daten |
| [AWS RDS][aws-rds]                 | zum Datenbank‑Deployment           |
| [Concourse CI][concourse-ci]       | als Pipeline‑Tool für CI/CD        |

| Links                              |                                  |
|------------------------------------|----------------------------------|
| Universal Music Group              | <https://www.universalmusic.com> |

## Weitere Projekte

… auf die ich stolz bin.

| Projekt                  |                                                   |
|:-------------------------|:--------------------------------------------------|
| Node‑RED mjml            | Node‑RED‑Node zur Gestaltung von E‑Mail‑Templates |
| Node‑RED say             | Node‑RED‑Node zur Ausgabe von Sprachnachrichten   |

[apollojs]: https://www.apollographql.com/

[autopilot]: https://www.autopilot.io/

[aws-ecs]: https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ECS_Basics.html

[aws-ec2]: https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-types.html

[aws-efs]: https://docs.aws.amazon.com/efs/latest/ug/

[aws-rds]: https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_MySQL.html

[aws-s3]: https://aws.amazon.com/s3/

[bash]: https://www.gnu.org/software/bash/

[belana.io]: https://belana.io/

[concourse-ci]: https://docs.concourse.ci/

[docker]: https://www.docker.com/

[docker-compose]: https://docs.docker.com/compose/

[docker-registry]: https://docs.docker.com/registry/

[edge-side-includes]: https://en.wikipedia.org/wiki/Edge_Side_Includes

[expo]: https://expo.dev/

[fastify]: https://www.fastify.io/

[google-firebase]: https://firebase.google.com/

[google-play-store]: https://play.google.com/store/apps/details?id=com.example.taptap

[graphql]: https://graphql.org/

[grafana]: https://grafana.com/

[heroku]: https://dashboard.heroku.com/apps/camfight-app

[hubspot]: https://www.hubspot.com/

[kubernetes]: https://kubernetes.io/

[influxdb]: https://influxdb.com/

[ionic-framework]: https://ionicframework.com/

[jmeter]: https://jmeter.apache.org/

[jspdf]: https://parall.ax/products/jspdf

[netresearch]: https://www.netresearch.de/

[node-red]: https://nodered.org/

[openapi]: https://swagger.io/specification/

[postman]: https://www.getpostman.com/

[python]: https://www.python.org/

[react-native]: https://reactnative.dev/

[sphinx]: https://www.sphinx-doc.org/

[tasmota]: https://tasmota.github.io/docs/

[travis-ci]: https://travis-ci.org/

[typo3]: https://typo3.org/

[umg]: https://www.universalmusic.com/

[vue.js]: https://vuejs.org/

[varnish]: https://www.varnish-cache.org/

[vuetify]: https://vuetifyjs.com/

[datadog]: https://www.datadoghq.com/

[opentelemetry]: https://opentelemetry.io/

[jaeger]: https://www.jaegertracing.io/

[prometheus]: https://prometheus.io/

[kieksme]: https://kieks.me/

[typescript]: https://www.typescriptlang.org/

[nodejs]: https://nodejs.org/
