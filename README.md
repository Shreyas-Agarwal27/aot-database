# Attack on Titan (AoT) Database System

This repository contains a comprehensive database system designed for the "Mini World" of *Attack on Titan* (Paradis Island). It was developed as part of the **CS4.301 Data and Applications** coursework.

The system acts as the strategic brain of the Scout Regiment, digitizing and analyzing intelligence regarding Titan sightings, soldier performance metrics, expedition logs, and equipment status.

## Team: SQLetons
- Shreyas Agarwal
- Vishesh Singhal
- Chaitanya Soni

---

## Project Overview

The project was completed in four consecutive phases:

1. **Phase 1: Project Proposal & Requirements** (`Phase 1.pdf`)
   - Idea formulation and database requirement specifications. Defining the entities, relationships, constraints, and planned queries.
2. **Phase 2: ER Diagram** (`Phase 2.pdf`)
   - Conceptual design of the database. Identifying entities, weak entities, attributes, and relationships mapping the complex world of Paradis Island.
3. **Phase 3: Relational Model Conversion** (`Phase 3.pdf`)
   - Translating the conceptual ER diagram into a formal relational model and normalizing it sequentially through 1NF, 2NF, and 3NF.
4. **Phase 4: Implementation** (`phase4/`)
   - Physical database creation using MySQL, populated with realistic sample data, and interfaced via a Python-based CLI application.

---

## Database Schema

The database (`aot_db`) consists of carefully normalized tables that represent the core aspects of the AoT universe:

- **Wall_District**: Information about districts within the Walls (Wall Maria, Wall Rose, Wall Sina).
- **Soldier**: Details of military personnel, including their regiment, rank, status, and stationed district.
- **Titan**: Superclass tracking height and encounter locations. Subclasses include `Pure_Titan`, `Abnormal_Titan`, and `Titan_Shifters`.
- **Expedition**: Records of scouting missions outside the walls, complete with start/end dates and objectives.
- **Equipment**: ODG gear and weapons assigned to specific soldiers.
- **Relational Tables**: `Kills`, `Engages`, `Encounters`, `Participation`, `Sighting_Log`, and `Casualty_Record` to track complex interactions between soldiers, titans, and expeditions.

---

## Getting Started

### Prerequisites
- MySQL Server (v8.0+)
- Python 3.x
- `mysql-connector-python` package

### Setup Instructions

1. **Clone the repository and navigate to the implementation phase:**
   ```bash
   cd phase4
   ```

2. **Initialize the Database Schema:**
   Log into MySQL and execute the schema file to build the `aot_db` database and its tables.
   ```bash
   mysql -u <username> -p < schema.sql
   ```

3. **Populate with Initial Data:**
   Load the mock data representing soldiers, titans, districts, and expedition records.
   ```bash
   mysql -u <username> -p aot_db < populate.sql
   ```

4. **Install Python Dependencies:**
   ```bash
   pip install mysql-connector-python
   ```

5. **Run the Application:**
   ```bash
   python main_app.py
   ```
   *You will be prompted to enter your MySQL username and password to establish the connection.*

---

## Application Features

The Python application provides an interactive Command Line Interface (CLI) to perform essential database operations:

**Read Operations:**
- List Soldiers by Regiment
- View Titan Shifter Details (including abilities)
- List Expedition Encounters
- Check District Capacity
- View Soldier Equipment

**Insert Operations:**
- Recruit New Soldier
- Add New Expedition

**Update Operations:**
- Update Soldier Status (Alive, Deceased, MIA, etc.)
- Update District Population

**Delete Operations:**
- Discharge Soldier
- Delete Expedition
