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

## Architecture and Design

### Logical Architecture

The application's logical structure is outlined below and is divided into two main sections: one focusing on the app and its features, and the other detailing the external services that will be utilized to fetch and manage public transport data. 

In the external services section, the app will integrate **OpenStreetMap** to enable users to visualize bus stops, metro stations, and other relevant locations on demand. Additionally, **GTFS (General Transit Feed Specification)** will be used to retrieve real-time public transportation data for Porto. Finally, **Firebase** will serve as the backend to manage the dataset and all the information displayed to users, ensuring efficient data handling and seamless user experience.

![image](https://github.com/user-attachments/assets/b49738f9-6db9-4133-b06a-cb51361c3bf1)



### Physical Architecture

### Vertical Prototype

## Project Management

### Sprint 0

### Sprint 1

### Sprint 2

### Sprint 3

### Sprint 4

### Final Release
