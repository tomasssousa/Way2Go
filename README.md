# Development Report of _Way2Go_

Welcome to the documentation page of our app, _Way2Go_!

This software development report, created in accordance with the requirements of the LEIC-ES-2024-25 course, provides the reader with important details about the app we are developing, _Way2Go_, from a high-level overview to low-level implementation decisions. It is organized according to the following activities.

* [Bussiness Modeling](#Modelo-de-Negócio) 
  * [Product Vision](#Product-Vision)
  * [Functionalities and Assumptions](#Functionalities-and-Assumptions)
  * [Elevator Pitch](#Elevator-pitch)
* [Requirements](#Requirements)
  * [User stories](#User-stories)
  * [Domain Model](#Domain-Model)
* [Architecture and Design](#Architecture-and-Design)
  * [Logical Architecture](#Logical-Architecture)
  * [Physical Architecture](#Physical-Architecture)
  * [Vertical Prototype](#Vertical-Prototype)
* [Project Management](#Project-Management)
  * [Sprint 0](#Sprint-0)
  * [Sprint 1](#Sprint-1)
  * [Sprint 2](#Sprint-2)
  * [Sprint 3](#Sprint-3)
  * [Sprint 4](#Sprint-4)
  * [Final Release](#Final-Release)

If necessary, contact us through the means provided bellow!

Thank you!

* Name: Gonçalo Diogo Gomes França; Email: up202305533@g.uporto.pt
* Name: Gustavo Luís Almeida Geraço Lourenço; Email: up202306578@g.uporto.pt
* Name: José Eduardo de Oliveira Silveira; Email: up202200040@g.uporto.pt
* Name: Joyce Offman da Costa; Email: up202209734@g.uporto.pt
* Name: Tomás Silva Sousa; Email: up202303524@g.uporto.pt

---
## Bussiness Modeling

A business model in the field of software development involves defining the product vision, identifying market gaps, aligning them with user expectations, and establishing the foundations for efficient strategic planning and execution.

### Product Vision

Our goal with this app is to make navigating public transportation effortless and enjoyable. With a simple and user-friendly interface, we help users find the best transport options quickly, turning every journey into a smooth experience.

### Features and Assumptions

Filtering system – This system will allow users to specify their current location, their desired destination, and their preferred means of transport.

Schedule availability – Based on the filtering performed by the previous feature, the application provides transport schedules and access points to these transport services. Eventually, we may also offer the routes of these transport options.

We assume that, in order to implement these features, it will be necessary to use some open-source APIs, which we have not yet researched!

### Elevator Pitch

Have you ever imagined never wasting time looking for transport schedules and access points again? Our app is here to revolutionize the way we approach transportation by bringing together various transport options into a single interface and offering a practical filtering system. Simply enter your starting point, your desired destination, and your preferred means of transport, and we will show you the best schedules and the nearest access points!

Whether you want to improve your daily routine or simply find the most convenient option to get around, we take care of finding the best solution for you!

Interested? Start using our app today!

## Requirements

### User Stories

1º As a user, I want to check the schedule of my transport, so that I can arrive in time;

2º As a regular user, I want to save the schedules and transports that I frequently use, so that I can access them quickly without having to search every time;

3º As a regular user, I want to be able to filter the type of transportation the app shows me, so that I am able to search for the information i am looking for in a easier way;

4º As a user, I want to see the traffic, so that I can choose the best transport for my needs;

5º As a user, I want to be able to view in real time my transport, so that I can manage my time better;

6º As a user, I want to be able to plan my ride, so that I know the fastest way to get to my destination;

7º As a user, I want to create an account, so that I can synchronize the app across all my devices;

### Domain Model

The domain of our application is based on the concepts presented below and the relationships established between them.

Based on the filtering system of our application, the **user** can add various stops to their favorites. The relationship class **Time** consists of the time at which the user usually accesses transports at that certain stop.

The **Stop** class is related not only to the **User** class, as previously mentioned, but also to the **Transport** class, where only one type of transport operates per stop, though a single way of transport may pass through multiple stops. It is also related to the **Line** class, with a **Time** relationship class that represents the time at which a stop is accessed by a transport. Lastly, it is related to the **Timetable** class, as each stop has its own schedules, which may vary based on different days of the week and the different lines that pass through that stop.

The **Line** class is also related to the **Transport** class in the same way that **Transport** is related to **Stop**. Additionally, it is related to the **Timetable** class, based on the fact that each timetable corresponds to only one line, but each line can have multiple timetables.

The **Timetable** class has "times" as an atribute, based on the fact that a timetable is made out of multiple times.

![domainmodel](docs/domainmodel.png)

## Architecture and Design

### Logical Architecture

The application's logical structure is outlined below and is divided into two main sections: one focusing on the app and its features, and the other detailing the external services that will be utilized to fetch and manage public transport data. 

In the external services section, the app will integrate **OpenStreetMap** to enable users to visualize bus stops, metro stations, and other relevant locations on demand. Additionally, **GTFS (General Transit Feed Specification)** will be used to retrieve real-time public transportation data for Porto. Finally, **Firebase** will serve as the backend to manage the dataset and all the information displayed to users, ensuring efficient data handling and seamless user experience.

![logicalarchitecture](docs/logicalarchitecture.png)

### Physical Architecture

In the leftmost block we have the application and the platform in which it will run. The upper right block is a representation of the external data that our application will be using, accompanied by the language that we believe is more likely to ve used by the various data sources. The final block indicates the ui of our application and its presentation, with the associated language being flutter.

![physicalarchitecture](docs/physicalarchitecture.png)


### User Interface Mockups
To ensure a smooth user experience, we have designed mockups that ilustrate the main screens and functionality of the Way2Go app. These mockups represent the key user interations, helping to vizualize the flow and design before implementation.
Scope of the prototype
The prototype will implement : A simple UI for users to input their starting point and destination, a basic filtring system to choose transport type( bus, metro,etc), integration with OpenStreetMap to display stops on map, fetching static transport 

![Way2Go](docs/Way2go.png)

### Vertical Prototype
A Vertical Prototype is a functional slice of the system that coveres all layers, from UI to backend, demostrating a core feature of application. For Way2Go, the Vertical Prototype will focus on searching for transport schedules and vizualizing stops.
Scope of the prototype 
simple UI for users to input their starting point and destination a basic filtering system to choose tranport type (bus, metro, etc), Integration with OpenStreetMap to display stops on a map,Fetching static transport schedule data (GTFS integration in a later stage). Firebase backend to store user preferences (e.g., favorite routes).

## Project Management

### Sprint 0

This Sprint introduced us to various ways of team and project management. 

Sprint Review: We defined the Scrum board and built all the diagrams that describe our app, including mockups, the prototype, and clear user stories that will help us structure our project moving forward.

### Sprint 1

This was our backlog at the beggining of sprint 1.

![sprint1begginingbacklog](docs/sprint1begginingbacklog.jpeg)

Before starting this sprint we worked on its planning. Our main goal was to focus on showing timetables and work on user stories related to that topic. 

Sprint Review: We finished the API implementation and the parsing of the data given by the API. We didn't have time to display that data nor to save the schedules as favourites. 

This was our backlog at the end of sprint 1.

![sprint1endingbacklog](docs/sprint1endingbacklog.png)

### Sprint 2

This was our backlog at the beggining of sprint 2.

![sprint2begginingbacklog](docs/sprint2begginingbacklog.png)

Before starting this sprint we worked on its planning. Our main goal was to focus on finishing what we didn't do in the previous sprint, filtering system and work on user stories related to those topics. 

Sprint Review: We have narrowed down the subsets we work on, determined the queries to access our Firebase database, and worked on displaying the timetables dynamically. We have not yet managed to display the filtered data nor have we managed to save it.

This was our backlog at the end of sprint 2.

![sprint2endingbacklog](docs/sprint2endingbacklog.png)

### Sprint 3

This was our backlog at the beggining of sprint 3.

![sprint3begginingbacklog](docs/sprint3begginingbacklog.png)

Before starting this sprint we worked on its planning. Our main goal was to focus on finally showing the timetable of a specific timetable on a new page and storing the user's favorite trips on a new tab. 

Sprint Review: We have implemented queries to access the database, a new timetable screen that shows the timetable of a specific trip, ordered by the transports' arrival time and a new system that lets the user save his favorite trips on a new favorites screen.

This was our backlog at the end of sprint 3.

![sprint3endingbacklog](docs/sprint3endingbacklog.png)

### Final Release

For the final released, we just fixed some bugs pointed out by the teacher and did other minor changes. Just a general cleanup.

We also prepared the pitch and the demo to present at class.

## Sprint Retrospectives

### Sprint 0

What went well: Collaborated effectively as a team, maintained clear and consistent communication and ensured all members were aligned with the project’s goals.

What went wrong: Task estimation was not accurate and some tasks took longer than expected, affecting our initial timeline.

What we will do to improve on the next sprints: Refine our task estimation process (break tasks into smaller, more manageable pieces and consider complexity more carefully when estimating time) and allocate time more efficiently to maintain consistent progress.

### Sprint 1

What went well: Completed some tasks despite a busy academic schedule.

What went wrong: Did not complete as much as planned due to other tests and projects, communication among team members was not optimal, task estimation issues continued and flutter skills were still lacking.

What we will do to improve on the next sprints: Improve communication through more frequent and focused team check-ins, continue working on Flutter skills by dedicating time to practice and learning and reassess and refine estimation strategies based on our availability and task complexity.

### Sprint 2

What went well: Made significant improvements in Flutter development skills, communication between group members improved and tasks were distributed more efficiently and clearly from the start.

What went wrong: Still struggled with accurately estimating effort based on the time available.

What we will do to improve on the next sprints: Focus on mastering time and effort estimation (use lessons learned from previous sprints and apply improved estimation methods in the final sprint to demonstrate progress).

### Sprint 3

What went well: Successfully completed the planned tasks within the sprint timeline. Major functionalities of the application are working.

What went wrong: Completing the tasks still took more time than expected

What we would do to improve if there was another sprint: Focus on finishing and polishing the main functionalities to ensure they are stable and well-tested before adding new features, Improve task management and communication between members to avoid duplicated efforts.

