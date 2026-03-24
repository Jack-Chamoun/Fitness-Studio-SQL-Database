# 🏋️ Fitness Studio Database Schema

A structured database schema for a fitness studio, developed as a hands-on project to advance my knowledge of SQL, database architecture, and relational data modeling.

---

## Overview

This project models the core data structure of a fitness studio, including:

- Members and personal data
- Trainers and qualifications
- Membership plans (tarifs)
- Body measurements tracking
- Inventory management (equipment & nutrition)
- Relationships between people and purchased goods

The schema is implemented using SQL with a focus on relational integrity, normalization, and practical use cases.

---

## Database Structure

### Main Entities

- **person** – Stores personal and contact information
- **vereinsmitglied** – Represents gym members linked to a tariff
- **trainer** – Contains trainer-specific information
- **tarif** – Membership plans and pricing
- **messung** – Tracks member measurements over time

### Inventory System

- **ware** – General product table
- **ausruestung** – Equipment items
- **verpflegung** – Consumable products (e.g. drinks, food)
- **lagerplatz** – Storage tracking
- **perwar** – Relationship between persons and products

---

## Relationships

- One **person** can be a **member** or a **trainer**
- Members are assigned a **tarif**
- Measurements are linked to members
- Products (**ware**) are specialized into equipment and nutrition
- Many-to-many relationship between persons and products

---

## Security

This project uses **Row-Level Security (RLS)**:

- RLS is enabled on all tables
- Public read access is allowed via policies
- Designed to demonstrate secure database practices

---

## Technologies

- SQL (PostgreSQL)
- Relational Database Design
- Row-Level Security (RLS)

---

## Purpose

This project was created to:

- Practice advanced SQL features
- Understand relational schema design
- Work with constraints, keys, and normalization
- Explore database security concepts like RLS

---

## Notes

- This is a learning project and not intended for production use
- Schema names and attributes are partly in German

---

## Feedback

Feel free to open issues or suggest improvements!