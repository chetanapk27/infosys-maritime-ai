# 🚢 FreightQuote AI – Agentic AI for Maritime Freight Pricing and Route Optimization

## 📌 Project Overview

FreightQuote AI is an Agentic AI-powered maritime logistics platform designed to improve freight pricing, shipping route optimization, vessel monitoring, and shipment management.

The platform integrates multiple intelligent AI agents, machine learning models, predictive analytics, and real-time data processing to support smarter maritime logistics decisions.

It provides an integrated solution for freight rate prediction, route planning, weather monitoring, customs compliance, risk assessment, and automated alerts.

## 🎯 Key Features

- **Intelligent Freight Pricing:** Predict freight costs and analyze pricing trends.
- **Route Optimization:** Identify efficient shipping routes and alternative routes.
- **Vessel Tracking:** Monitor vessel movements and shipment progress.
- **Weather Monitoring:** Analyze weather conditions and identify potential shipping risks.
- **Customs Compliance:** Verify shipping documentation and customs requirements.
- **Agentic AI Copilot:** Answer user queries and assist with logistics-related decisions.
- **Digital Twin Simulation:** Perform scenario-based analysis and evaluate operational risks.
- **Automated Alerts:** Generate notifications for important operational events.
- **Reports and Analytics:** Generate reports and analyze logistics performance.

## 🤖 Agentic AI Architecture

The platform uses specialized AI agents to handle different operational tasks.

| Agent | Responsibility |
|-------|----------------|
| Route Agent | Shipping route optimization |
| Weather Agent | Weather monitoring and risk assessment |
| Pricing Agent | Freight price prediction |
| Customs Agent | Customs documentation and compliance |
| Margin Agent | Profit margin analysis |
| Document Agent | Document and PDF report generation |
| Alert Agent | Notifications and automated alerts |

## 🛠️ Technologies Used

| Category | Technologies |
|----------|-------------|
| Programming Language | Python |
| Backend | FastAPI, Uvicorn |
| Machine Learning | Scikit-learn |
| AI Models | Qwen2.5, NLLB-200 |
| AI Framework | LangGraph |
| Data Processing | Pandas, NumPy, SciPy |
| Database | SQLite |
| Visualization | Matplotlib, ECharts, Leaflet |
| Deployment | Docker, Google Colab |
| Other Libraries | Transformers, Sentence Transformers, ReportLab |

## 🐳 Docker Deployment

The application was also containerized and executed using Docker.

### 1. Build Docker Image

```bash
docker build -t freightquote-ai .
```

### 2. Run Docker Container

```bash
docker run -d -p 8000:8000 --name freightquote-ai freightquote-ai
```

### 3. Verify Running Container

```bash
docker ps
```

### 4. Access the Application

Open the following URL in your browser:

```text
http://localhost:8000
```

## 📸 Application Screenshots

The following screenshots demonstrate the user interface and major functionalities of FreightQuote AI.

1. Login
   <img width="1911" height="907" alt="login" src="https://github.com/user-attachments/assets/aa8c48eb-ac00-42c8-b024-2541c8119c7b" />

2. Teach_copilot
   <img width="1912" height="886" alt="Teach_copilot" src="https://github.com/user-attachments/assets/fca3000b-500e-409a-866b-c0ac18182333" />

3. AI_Copilot
 <img width="1876" height="902" alt="AI_Copilot" src="https://github.com/user-attachments/assets/390e930e-4608-4172-86ec-d24680c72ae3" />

4. System_Check
  <img width="1883" height="926" alt="System_Check" src="https://github.com/user-attachments/assets/27c738f3-d4e0-48f6-af05-93d62e7fee3d" />

5. copilot_insights
  <img width="1855" height="921" alt="copilot_insights" src="https://github.com/user-attachments/assets/e0b906b6-ac62-4655-954c-50d06cfa6b7f" />
  
6. Docker
<img width="1898" height="1018" alt="Docker" src="https://github.com/user-attachments/assets/c84c785c-b379-4a88-976d-56ace9a8dd80" />


🚀 Project Outcome
FreightQuote AI demonstrates the integration of Agentic AI, Machine Learning, and modern backend technologies to address challenges in maritime logistics.

The platform aims to simplify freight pricing, improve shipping route decisions, enhance operational visibility, and support intelligent logistics management through automated AI-powered assistance.

👥 Project Collaborators
The project was developed collaboratively, with each team member contributing to different modules, integrations, and functionalities.

| S.No. | Collaborator Name | Role / Responsibility |
|-------|-------------------|-----------------------|
| 1 | Gollapelli Harika | Docker implementation, system integration, and bringing Milestone 4 to its final stage. |
| 2 | Chetana Kulkarni | Docker implementation and identifying 200+ questions that the Copilot initially could not answer, followed by incorporating them into its knowledge base. |
| 3 | Yesaswi Sushma Peela | User Interface (UI) design and development. |
| 4 | Sneha Tripathi | Model fine-tuning and performance improvement. |
| 5 | Alisetti Ranga Triveni | Project presentation (PPT) preparation. |

---

**FreightQuote AI – Intelligent Freight Operations Platform**
