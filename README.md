# 🚢 FreightQuote AI
### Agentic AI for Maritime Freight Pricing and Route Optimization

FreightQuote AI is an AI-powered maritime freight management and decision-support platform designed to simplify freight pricing, optimize shipping routes, monitor vessels, evaluate operational risks, and support intelligent logistics decisions.

The platform combines **Agentic AI, Machine Learning, Large Language Models (LLMs), Retrieval-Augmented Generation (RAG), Digital Twin Simulation, and predictive analytics** to provide intelligent solutions for maritime logistics operations.

It integrates specialized AI agents, an intelligent Copilot, automated knowledge retrieval, freight simulators, and operational analytics into a unified platform.

---

## 📌 Problem Statement

Maritime freight operations involve several interconnected activities, including freight pricing, route planning, weather monitoring, carrier selection, customs verification, and shipment management.

Handling these operations manually can result in:

- Unpredictable freight pricing and operational costs.
- Shipping delays due to weather and route disruptions.
- Difficulty in identifying suitable alternative carriers.
- Customs documentation errors and clearance delays.
- Limited visibility into operational risks.
- Difficulty retrieving relevant maritime information from multiple documents and websites.

FreightQuote AI addresses these challenges through intelligent automation, specialized AI agents, machine learning, simulation, and knowledge-assisted decision-making.

---

## 🎯 Project Objectives

- Automate maritime freight quotation and pricing analysis.
- Optimize shipping routes while considering geographical constraints.
- Monitor weather conditions and operational disruptions.
- Evaluate carrier performance and shipment risks.
- Assist with customs documentation and compliance.
- Provide intelligent freight insights through an AI Copilot.
- Build a searchable maritime knowledge base using RAG.
- Evaluate operational scenarios through Digital Twin and Monte Carlo simulation.
- Improve operational efficiency through automated alerts and decision support.

---

## ✨ Key Features

### 1. 🗺️ Maritime Route Optimization

- Identifies feasible sea routes between origin and destination ports.
- Uses Dijkstra's algorithm for route calculation.
- Considers geographical constraints, canals, and maritime passages.
- Supports alternative route identification.
- Evaluates route distance and operational impact.

### 2. 💰 AI-Based Freight Pricing

- Predicts base freight rates using a Random Forest Regressor.
- Considers cargo weight, route distance, and operational factors.
- Calculates additional charges such as fuel surcharges and port fees.
- Supports freight quotation and cost analysis.

### 3. 🚢 Multi-Agent Architecture

The platform uses LangGraph to coordinate specialized AI agents.

The seven quote-processing agents include:

| Agent | Responsibility |
|---|---|
| Route Agent | Maritime route identification and optimization |
| Weather Agent | Weather monitoring and risk assessment |
| Pricing Agent | Freight rate prediction and cost calculation |
| Customs Agent | Customs requirements and documentation verification |
| Margin Agent | Profitability and margin analysis |
| Document Agent | Shipment document generation |
| Alert Agent | Operational alerts and notifications |

The platform also includes five fleet-monitoring watchers that monitor operational conditions and identify situations requiring attention.

### 4. 🌦️ Weather Intelligence

- Retrieves weather and marine information using Open-Meteo APIs.
- Evaluates wind speed, wave height, and other weather conditions.
- Identifies potential weather-related shipping risks.
- Supports alternative route planning during high-risk conditions.

### 5. 📋 Customs and Documentation Management

- Evaluates customs requirements.
- Checks HS codes and required shipment documents.
- Identifies missing documentation.
- Highlights potential customs-related delays and risks.

### 6. 🧠 AI Copilot

The AI Copilot allows users to interact with the platform using natural language.

It supports:

- Operational data queries.
- SQL-based question answering.
- Document-based question answering.
- Knowledge-base retrieval.
- Contextual explanations using LLMs.
- Multilingual question processing.

### 7. 📚 Retrieval-Augmented Generation (RAG)

The platform includes a separate RAG Knowledge Base Builder that prepares maritime information for the AI Copilot.

Its capabilities include:

- Website crawling and PDF discovery.
- Document downloading and text extraction.
- Text chunking and embedding generation.
- FAISS-based vector retrieval.
- BM25-based keyword retrieval.
- Reciprocal Rank Fusion (RRF).
- Cross-encoder reranking.
- Retrieval evaluation.
- Knowledge-base export and integration.

The hybrid retrieval approach combines semantic and keyword-based search to improve the relevance of retrieved information.

### 8. 🔬 Digital Twin and Scenario Simulation

- Creates isolated operational scenarios.
- Evaluates hypothetical changes without directly modifying live operational data.
- Compares baseline and modified outcomes.
- Supports operational risk evaluation.
- Uses Monte Carlo simulation for uncertainty analysis.

### 9. 📊 Enhanced Freight Simulators

The platform includes five major simulators:

| Simulator | Purpose |
|---|---|
| Route Simulator | Evaluates route disruptions and alternative routes |
| Quote Simulator | Analyzes freight pricing and profitability |
| Carrier Simulator | Evaluates carrier capacity loss and shipment reassignment |
| Weather Simulator | Simulates weather disruptions and associated costs |
| Customs Simulator | Evaluates customs delays and documentation-related impacts |

The simulators support scenario-based analysis and uncertainty estimation.

### 10. 🔐 Authentication and Security

- User registration and login.
- Secure password hashing.
- JWT-based authentication.
- OTP-based password reset through email.
- User profile management.
- Role-Based Access Control (RBAC).
- Permission-based access to application functionality.

### 11. 📈 Analytics and Reporting

- Operational dashboards and KPIs.
- Data visualization.
- Freight performance analysis.
- PDF report generation.
- CSV exports.
- Operational monitoring and audit records.

### 12. 🌐 Multilingual Support

- NLLB-200 translation model.
- Language detection.
- Multilingual question processing.
- Translation support for Copilot interactions.

---

## 🤖 AI Copilot Architecture

The Copilot combines structured database retrieval and document-based knowledge retrieval.

It supports three execution configurations:

| Mode | Description |
|---|---|
| FULL | Full AI model configuration |
| LITE | Lightweight model configuration |
| OFF | Disables LLM inference while retaining available SQL, RAG, and taught-answer functionality |

The system uses different retrieval and response mechanisms depending on the user's query and the configured execution mode.

### Hybrid RAG Workflow

```text
User Question
      |
      v
Query Processing
      |
      v
+---------------------+
| Hybrid Retrieval    |
+---------------------+
      |
      +------------------+
      |                  |
      v                  v
   BM25 Search       FAISS Search
      |                  |
      +--------+---------+
               |
               v
       Reciprocal Rank
          Fusion
               |
               v
       Cross-Encoder
          Reranking
               |
               v
      Relevant Context
               |
               v
         LLM Response
               |
               v
         Final Answer
```

---

## 🛠️ Technology Stack

| Category | Technologies |
|---|---|
| Programming Language | Python |
| Backend | FastAPI, Uvicorn |
| Frontend | HTML, CSS, JavaScript |
| Database | SQLite |
| Agent Framework | LangGraph |
| Machine Learning | Scikit-learn |
| Data Processing | Pandas, NumPy, SciPy |
| Language Model | Qwen2.5-Instruct |
| Translation | NLLB-200 |
| Vector Search | FAISS |
| Keyword Retrieval | BM25 |
| Retrieval Fusion | Reciprocal Rank Fusion |
| Reranking | Cross-Encoder |
| Embeddings | Multilingual Sentence Transformers |
| Simulation | Monte Carlo Simulation, Digital Twin |
| Authentication | JWT, bcrypt / PBKDF2 |
| Visualization | Apache ECharts, Plotly, Leaflet |
| PDF Processing | PyMuPDF, pdfplumber, ReportLab |
| Deployment | Docker, Docker Compose |
| Development | Google Colab, Jupyter Notebook |

---

## 🏗️ System Architecture

The application follows a modular architecture.

1. **Frontend Layer:** Provides interactive dashboards and user interfaces.
2. **Backend Layer:** FastAPI handles API requests, application logic, and authentication.
3. **Database Layer:** SQLite stores operational information and application records.
4. **Agent Layer:** LangGraph coordinates specialized agents.
5. **Machine Learning Layer:** Supports freight pricing, congestion analysis, and anomaly detection.
6. **RAG Layer:** Provides hybrid document retrieval and knowledge-based question answering.
7. **Simulation Layer:** Supports Monte Carlo analysis and Digital Twin scenarios.
8. **Infrastructure Layer:** Docker and Docker Compose support containerized execution.

---

## 📂 Project Structure

The project is organized around two primary notebooks and a Docker deployment configuration.

```text

Milestone4/
│
├── Code/
│   ├── .env.example
│   ├── Dockerfile
│   ├── FreightQuote_AI_Knowledge_Base.txt
│   ├── README.md
│   ├── README_CORRECTIONS.md
│   ├── README_FINE_TUNING.md
│   ├── README_NETWORK_ACCESS.md
│   ├── docker-compose.gpu.yml
│   ├── docker-compose.yml
│   ├── entrypoint.sh
│   ├── freightquote_copilot_teaching_270.csv
│   ├── requirements.txt
    └── FreightQuote_AI_Main
│
├── Screenshots/
│
├── Milestone4_Presentation.pptx
│
└── Readme.md

```

The main application notebook generates the backend, frontend, database, agent, simulation, and Copilot modules.

---

## 🐳 Docker Deployment

The application supports containerized execution using Docker.

### Docker Components

- Dockerfile for application image creation.
- Docker Compose for service management.
- GPU Docker Compose configuration.
- Entrypoint script for application initialization.
- Environment configuration through `.env.example`.
- Requirements file for dependency installation.

### 1. Clone the Repository

```bash
git clone https://github.com/chetanapk27/infosys-maritime-ai
```

### 2. Navigate to the Milestone 4 Directory

```bash
cd infosys-maritime-ai/Milestone4
```

### 3. Configure Environment Variables

```bash
cp .env.example .env
```

Configure the required environment variables.

### 4. Build and Start the Application

```bash
docker compose up -d --build
```

### 5. Verify Running Containers

```bash
docker compose ps
```

### 6. View Application Logs

```bash
docker compose logs -f
```

### 7. Stop the Application

```bash
docker compose down
```

The application can be accessed through the configured local application endpoint.

### Copilot Execution Modes

The Docker deployment supports FULL, LITE, and OFF configurations depending on the available hardware and environment configuration.

---

## 🧪 Knowledge Base Enhancement

An important part of the Copilot improvement process involved identifying questions that the system could not initially answer correctly.

More than **200 additional questions** were identified and incorporated into the Copilot knowledge base through the Teach Copilot functionality.

This helped expand the available question-answer knowledge and improve the Copilot's ability to respond to logistics-related queries.

The knowledge-base resources include:

- `rag.py`
- `kb_pack.py`
- `kb_docs.json`
- `taught_questions.csv`

---

## 📸 Application Screenshots

Add screenshots of the actual application modules in this section.

| Module | Screenshot |
|---|---|
| Main Dashboard | <img width="1911" height="907" alt="login" src="https://github.com/user-attachments/assets/e5dc23d6-514b-4ce8-a77a-50d9d0955d5d" /> |
| Profile | <img width="1877" height="890" alt="My_Profile" src="https://github.com/user-attachments/assets/3940ffa2-4c7b-4ad0-aa69-7a2736b28a00" /> |
| Freight Quotation | <img width="1902" height="910" alt="spot_quotes" src="https://github.com/user-attachments/assets/6c5c37c1-7d84-4bee-8264-4c34d230215e" /> |
| Route Optimization | <img width="1882" height="912" alt="Route_AI" src="https://github.com/user-attachments/assets/49f6d609-2c24-412d-bd9b-b9b846a9858c" /> |
| Customs | <img width="1877" height="920" alt="customs" src="https://github.com/user-attachments/assets/30e90ef9-cfb2-4c37-b1ee-5806f47c6832" /> |
| AI Copilot | <img width="1876" height="902" alt="AI_Copilot" src="https://github.com/user-attachments/assets/4fb8477c-5aa7-468a-b12c-5341c305eb39" /> |
| System Check  |<img width="1883" height="926" alt="System_Check" src="https://github.com/user-attachments/assets/130e5077-e668-4f9d-ab7d-15875f09a9f9" /> |
| Digital Twin | <img width="1872" height="881" alt="Digitaltwin" src="https://github.com/user-attachments/assets/d47c9105-f10d-4053-b7df-c225efcdb7f3" /> |
| Docker Deployment | <img width="1898" height="1018" alt="Docker" src="https://github.com/user-attachments/assets/0a6409c0-e9f4-4529-94e6-725608401709" /> |

---

## 👩‍💻 My Contributions

My contributions to FreightQuote AI focused on backend integration, AI Copilot knowledge enhancement, RAG functionality, and containerization.

### 1. Docker Implementation

- Contributed to Docker implementation and application containerization.
- Worked on running and validating the application through Docker.
- Verified the containerized application and its available functionality.

### 2. AI Copilot Knowledge Enhancement

- Identified more than 200 questions that the Copilot could not initially answer.
- Worked on incorporating these questions into the knowledge base.
- Contributed to expanding the Copilot's available knowledge.

### 3. RAG and Retrieval Integration

- Worked with hybrid retrieval involving FAISS and BM25.
- Contributed to knowledge-base integration and retrieval functionality.
- Worked with reranking and retrieval evaluation components.

### 4. Copilot Configuration and Validation

- Worked with FULL, LITE, and OFF Copilot configurations.
- Validated the OFF configuration in the Docker environment.
- Verified that SQL and RAG-related functionality remained available in OFF mode.

### 5. Backend and Authentication Development

- Worked on user signup and login APIs.
- Implemented password hashing and JWT authentication.
- Implemented OTP-based password reset through email.
- Developed profile management and account update functionality.

---

## 🔮 Future Enhancements

- Integration with additional real-time maritime data sources.
- Improved freight price prediction using larger historical datasets.
- More advanced maritime route optimization.
- Expanded maritime knowledge-base coverage.
- Improved retrieval accuracy and Copilot response quality.
- Enhanced AI agent collaboration.
- Advanced operational risk prediction and analytics.
- Production-grade deployment and monitoring.

---

## 🙏 Acknowledgements

I sincerely thank **Infosys Springboard** for providing the opportunity to work on FreightQuote AI as part of the Infosys Springboard 7.0 internship program.

I also express my gratitude to our project mentor, **Mohamedsipli M.**, for the guidance, feedback, and support throughout the project.

---

### 🚢 FreightQuote AI – Building Smarter Maritime Logistics with Agentic AI

