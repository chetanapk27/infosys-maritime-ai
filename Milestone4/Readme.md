# FreightQuote AI – Intelligent Freight Operations Platform

## 1. Project Overview

FreightQuote AI is an AI-assisted freight operations platform designed to simplify and support logistics and freight management activities. It brings multiple freight-related tools together in a centralized web application.

The platform provides features for route analysis, freight quotations, carrier operations, weather-risk monitoring, customs-related activities, and operational reporting. It also includes an **AI Copilot** that helps users find answers to freight and logistics-related questions using a curated knowledge base.

The main objective is to provide a centralized platform that improves access to freight information, supports operational decision-making, and reduces the effort involved in handling routine freight-related queries.

## 2. Key Features

### AI Copilot

The AI Copilot acts as a knowledge assistant for freight and logistics operations.

- Answers questions related to shipping, Incoterms, customs, documentation, and container operations.
- Uses a curated question-answer dataset and freight-domain knowledge base.
- Applies BM25-based retrieval and Retrieval-Augmented Generation (RAG) to find relevant information.
- Distinguishes between related freight concepts, such as demurrage and detention.
- Avoids generating unsupported live freight rates when verified real-time data is unavailable.

### Freight Operations Modules

The platform includes different modules to support freight operations:

| Module               | Purpose                                        |
| -------------------- | ---------------------------------------------- |
| Route AI Agent       | Supports freight route analysis.               |
| Spot Quotes Agent    | Supports freight quotation workflows.          |
| Carriers Agent       | Provides carrier-related functionality.        |
| Weather Risk Agent   | Supports weather-risk monitoring.              |
| Margin Agent         | Supports freight margin analysis.              |
| Customs Agent        | Supports customs-related operations.           |
| Digital Twin         | Provides a digital view of freight operations. |
| Approvals            | Supports operational approval workflows.       |
| Reports and Insights | Presents operational reports and insights.     |
| Notifications        | Displays relevant operational notifications.   |
| Command Center       | Provides a centralized operational view.       |

### Authentication and Dashboard

- User login and authentication.
- Role-Based Access Control (RBAC).
- Centralized dashboard with module navigation.
- Responsive user interface.
- Light and dark themes.

## 3. AI Copilot – Knowledge and Retrieval Workflow

The AI Copilot uses freight-specific knowledge to provide relevant answers to user queries.

Its knowledge system includes:

- **Teaching Dataset:** 270 curated question-answer examples covering freight-related topics and application-specific questions.
- **Knowledge Base:** A document containing additional freight-domain information.
- **Knowledge Import:** A script that imports the teaching data into the application's persistent knowledge store.
- **Retrieval System:** BM25 and RAG-based retrieval to identify relevant information for a user's question.
- **Regression Testing:** Test cases that check whether important questions return appropriate answers.

**Important:** The current implementation uses retrieval-based knowledge tuning. It does not update the underlying neural-network model weights.

## 4. Technology Stack

| Category         | Technologies                   |
| ---------------- | ------------------------------ |
| Backend          | Python, FastAPI                |
| Frontend         | HTML, CSS, JavaScript          |
| Database         | SQLite                         |
| Authentication   | JWT, Role-Based Access Control |
| Data Processing  | NumPy, Pandas                  |
| AI and Retrieval | BM25, RAG, Scikit-learn        |
| Visualization    | ECharts, Leaflet               |
| Deployment       | Docker, Docker Compose         |

## 5. My Contribution

Contributed to the Copilot knowledge integration, Docker configuration and deployment, and application testing as part of the team.

- Prepared and integrated the freight-domain teaching dataset and knowledge base, and worked on improving Copilot retrieval.
- Configured the Dockerfile and Docker Compose setup, built the application image, and ran the application locally.
- Integrated updated frontend files provided by a teammate and performed application and Copilot testing.

## 6. Project Setup and Installation

### Prerequisites

Install the following before running the application:

- Docker Desktop
- Docker Compose
- Git

### Step 1: Clone the Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

### Step 2: Navigate to the Project Folder

```bash
cd FreightQuote_AI_Corrected_Files
```

### Step 3: Build and Start the Application

```bash
docker compose up -d --build
```

This command builds the Docker image and starts the application services.

### Step 4: Verify the Container Status

```bash
docker compose ps
```

To view application logs:

```bash
docker compose logs -f
```

### Step 5: Access the Application

Open the following address in your browser:

```text
http://localhost:8000
```

## 7. Initialize Copilot Knowledge

After starting the application, initialize the Copilot teaching data and knowledge base using:

```bash
docker compose exec freightquote python fine_tune_copilot.py
```

This script imports the curated question-answer examples into the persistent teaching store and integrates the knowledge into the retrieval system.

## 8. Run Copilot Regression Tests

Execute the following command to test the Copilot retrieval functionality:

```bash
docker compose exec freightquote python fine_tune_tests.py
```

The regression tests cover:

- Bill of Lading information retrieval.
- Demurrage and detention definitions.
- Difference between demurrage and detention.
- HS code-related questions.
- Freight-domain question matching.
- Handling requests for unavailable live freight rates.

## 9. Limitations

- Real-time freight rates require integration with verified freight-rate data sources.
- Live carrier schedules and shipment tracking depend on external data integrations.
- The knowledge base primarily provides predefined freight-domain information.
- Operational recommendations should be verified before being used for actual freight decisions.

## 10. Future Enhancements

- Integration with real-time freight-rate APIs.
- Live shipment and carrier tracking.
- Improved route optimization capabilities.
- Expansion of the freight-domain knowledge base.
- Enhanced predictive analytics and operational risk monitoring.

## Project Information

- **Project Name:** FreightQuote AI
- **Project Type:** Team Project
- **Domain:** Freight Operations, Logistics and AI-Assisted Decision Support
- **Deployment:** Docker and Docker Compose

---

**FreightQuote AI – Intelligent Freight Operations Platform**
