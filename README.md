# 🗄️ S2.01 - MySQL Data Structure
This repository contains the architectural design and SQL implementation of three distinct relational database models: an Optical Shop management system, a food delivery service (Pizzeria), and a simplified YouTube clone.

## 📌 Level 1
**1. Cul d'Ampolla (Optics)**
   Designing a system to track suppliers, specialized glasses (frame and lens details), and a client referral network where one customer can recommend another.

**2. Pizzeria**
   A delivery management system that handles products (pizzas, burgers, drinks), categories, local shops, employees (cooks/delivery drivers), and orders with geographical tracking.

## 📌 Level 1 
**1. YouTube Lite**
   A video platform model focusing on user content, channel subscriptions, nested playlists, and a granular registry of "Likes/Dislikes" for both videos and comments.

## ✨ Key Features
- Relational Integrity: Strict use of Primary and Foreign keys to ensure data consistency across complex models.
- Interaction Tracking: Specialized junction tables to log timestamps for social actions (likes, subscriptions).
- Self-Referencing Models: Implementation of recursive relationships (e.g., clients recommending clients).
- Categorization: Multi-level classification for products (Pizzeria) and video tagging (YouTube).

## 🛠 Technologies
- Database Engine: MySQL 8.0+
- Modeling Tool: MySQL Workbench / ER Diagrammer
- Language: SQL (Structured Query Language)

## 🚀 Installation and Execution
**Clone the repository:**

`git clone https://github.com/carlasalmeron/S2.01-MySQL-Data-Structure.git`

**Setup:** Ensure you have a MySQL server running (Local, XAMPP, or Docker).

**Execution:** Open your preferred MySQL client (Workbench, DBeaver, or Terminal) and execute the scripts in the following order:

- optica_schema.sql
- pizzeria_schema.sql
- youtube_schema.sql

**Data Verification:**
Run a simple query to ensure the tables are created:

SQL
SHOW TABLES;

**📸 Demo**
The repository includes `.mwb` files or image exports of the EER Diagrams (Enhanced Entity-Relationship) for each model located in the /diagrams folder.

**🧩 Technical Decisions & Justification**

The "Action Registry" Pattern (YouTube)
Instead of using simple counters for Likes, I implemented Interaction Tables. This allows the system to:

- Prevent a user from liking a video twice (Unique Composite Key). 
- Store the exact DATETIME of the interaction as required by the business logic.

Geography-Based Ordering (Pizzeria)
The Pizzeria model separates "Stores" from "Orders." This ensures that even if a customer moves, the historical record of which specific shop fulfilled a past order remains intact for accounting and logistics.

Lens Specification (Optics)
The schema treats the left and right lenses as distinct attributes within the Glasses entity. This prevents data loss for patients with different prescriptions in each eye, a critical requirement for a medical-retail hybrid database.