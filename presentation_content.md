# Presentation Content: Real-Time IoT Data Pipeline

## Slide 1: Title Slide
**Project Title:** Real-Time IoT Data Pipeline
**Presenter's Name:** [Your Name]
**Date:** [Date of Presentation]

---

## Slide 2: Project Idea
**Problem:**
Industrial IoT environments generate massive amounts of sensor data (temperature, humidity, status) that is often siloed or processed in batches, leading to delayed insights and missed critical alerts. Operators need a way to monitor device health in real-time to prevent failures.

**Proposed Solution:**
An end-to-end data pipeline that simulates realistic IoT sensor telemetry, ingests it via high-throughput messaging (Kafka), and processes it through two parallel paths: a real-time streaming path for immediate alerting and a batch path for historical analysis and reporting.

**Unique Value Proposition:**
- **Hybrid Architecture:** Combines the low-latency benefits of streaming for alerts with the depth of batch processing for trend analysis.
- **End-to-End Simulation:** Includes a configurable sensor generator to simulate realistic industrial scenarios without needing physical hardware.
- **Scalable Design:** Built on containerized infrastructure (Docker) that can scale from a local laptop to a cloud cluster.

---

## Slide 3: Project Wireframe
**Dashboard Overview (Streamlit):**
The user interface is a web-based dashboard designed for clarity and rapid decision-making.

**Key Interface Elements:**
1.  **Header Metrics:** Real-time summary cards showing active devices, total alerts, and average system temperature.
2.  **Live Trends:** Interactive line charts plotting Temperature and Humidity over time for selected devices.
3.  **Alerts Panel:** A dedicated section highlighting recent threshold violations (e.g., "High Temp on Device 5") with timestamps.
4.  **Historical Data Table:** A sortable, filterable view of hourly aggregated data for deep-dive analysis.

**User Journey:**
1.  **Onboarding:** User launches the dashboard URL; system auto-connects to the data source.
2.  **Monitoring:** User views the "Live Trends" to spot anomalies.
3.  **Action:** Upon seeing an alert in the "Alerts Panel", the user drills down into the specific device's history to investigate.

---

## Slide 4: End Users + Features
**Primary User Personas:**
1.  **Industrial Operators:** Responsible for the day-to-day health of machinery. They need immediate alerts to prevent downtime.
2.  **Data Analysts:** Interested in long-term trends and efficiency. They use the historical data to optimize operations.
3.  **System Administrators:** Manage the infrastructure. They rely on the modular Docker setup for easy deployment.

**Key Features & Solutions:**
-   **Real-Time Alerting:** Solves the "delayed reaction" problem for Operators by notifying them instantly when thresholds are breached (e.g., Temp > 50°C).
-   **Automated ETL:** Solves the "manual data prep" problem for Analysts by automatically cleaning and aggregating raw logs into ready-to-analyze Parquet files.
-   **Data Visualization:** Solves the "data overload" problem by presenting complex telemetry in intuitive, interactive charts.

---

## Slide 5: Data Structure
**Database Architecture:**
-   **Type:** Hybrid approach using **MySQL** (for relational metadata and scalable storage) and **Parquet** (for efficient columnar storage of time-series data).
-   **Key Entities:**
    -   `Raw Events`: The immutable log of all incoming sensor data.
    -   `Cleaned Events`: Validated data with duplicates and errors removed.
    -   `Hourly Aggregates`: Summarized metrics (Avg/Min/Max) per device per hour.

**Data Flow:**
1.  **Collection:** `Sensor Generator` creates JSON objects (Device ID, Timestamp, Temp, Humidity, Status).
2.  **Ingestion:** Data is pushed to a **Kafka** topic (`iot.raw`) or written to local JSONL files.
3.  **Processing:**
    -   **Stream:** Checks for threshold violations in real-time.
    -   **Batch:** Loads JSONL, cleanses data, calculates aggregates, and saves to MySQL/Parquet.
4.  **Access:** The Dashboard reads the optimized Parquet files for fast rendering.

---

## Slide 6: Programming Languages + Frameworks
**Core Languages:**
-   **Python (3.11):** The primary language for the generator, ETL logic, streaming processor, and dashboard.
-   **SQL:** Used for data querying, filtering, and aggregation within the ETL pipeline.

**Frameworks & Tools:**
-   **Streamlit:** For building the interactive web dashboard.
-   **Pandas:** For high-performance data manipulation and batch processing.
-   **Apache Kafka:** For reliable, high-throughput real-time data ingestion.
-   **Docker & Docker Compose:** For containerizing all services (Broker, Zookeeper, App) into a single deployable unit.
-   **Plotly/Matplotlib:** For rendering dynamic charts.

---

## Slide 7: Live Application + Test
**Current State:**
-   **Production Environment:** Deployed on an **Azure Virtual Machine** (Ubuntu 22.04) for 24/7 availability.
-   **Containerization:** Fully dockerized stack (Kafka, Zookeeper, ETL, App) managed via Docker Compose.
-   **Access:**
    -   **Public Cloud:** Accessible via Azure Public IP on port 8501.
    -   **Local/Demo:** Tunneling via **Ngrok** for secure local demonstrations.

**Testing Phases:**
-   **Unit Testing:** Verified individual components like the data generator (ensuring valid JSON output) and ETL functions.
-   **Integration Testing:** Validated the end-to-end flow from "Generator -> Kafka -> Dashboard" to ensure data consistency.
-   **User Testing:** Simulated operator workflows to tune alert thresholds and dashboard layout for maximum usability.

---

## Slide 8: Deliverables
**Reports & Documentation:**
-   **Project Final Report:** A comprehensive document detailing architecture, implementation, and performance metrics.
-   **Milestone Guides:** Step-by-step documentation for Environment Setup, Data Simulation, Batch ETL, and Streaming.
-   **User Manual:** Instructions for launching and navigating the dashboard.
-   **Deployment Guide:** Instructions for Azure VM setup and local Ngrok tunneling.

**Timeline:**
-   **Milestone 1:** Generator & Ingestion (Completed)
-   **Milestone 2:** Batch ETL Pipeline (Completed)
-   **Milestone 3:** Streaming & Alerting (Completed)
-   **Milestone 4:** Dashboard & Final Polish (Completed)

**Final Products:**
-   Working Source Code Repository (GitHub).
-   Live Demo / Docker Compose Stack.
-   Dataset of simulated industrial sensor telemetry.

---

## Slide 9: Project Team + Roles
**Team Members:**
1.  **[Member Name]** - *Project Manager*
    -   Managed project timeline and team coordination.
2.  **[Member Name]** - *DevOps Engineer*
    -   Handled Azure deployment and Docker setup.
3.  **[Member Name]** - *Backend Developer*
    -   Built the Kafka streaming system.
4.  **[Member Name]** - *Data Engineer*
    -   Developed the SQL database and ETL pipeline.
5.  **[Member Name]** - *Frontend Developer*
    -   Created the interactive Streamlit dashboard.
6.  **[Member Name]** - *QA Specialist*
    -   Tested the system and simulated sensor data.

**Collaboration:**
-   **Agile Methodology:** Weekly sprints and daily stand-ups to track progress.
-   **Tools:** GitHub for version control, Slack/Discord for communication, and Trello/Jira for task management.

---

## Slide 10: Thank You
**Contact Information:**
-   Email: [Your Email]
-   LinkedIn: [Your Profile Link]
-   GitHub: [Your Repository Link]

**Q&A:**
We are now open for any questions or feedback regarding the Real-Time IoT Data Pipeline.
