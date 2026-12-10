Netflix DevSecOps CI/CD Project

<p align="center">
<img src="./public/assets/DevSecOps.png" alt="Netflix DevSecOps Project Banner" width="100%">
</p>

<p align="center">
<strong>A containerized Netflix-inspired streaming application with a DevSecOps-oriented repository and CI/CD architecture.</strong>
</p>

<p align="center">
<img src="https://img.shields.io/badge/React-Frontend-blue?logo=react" alt="React">
<img src="https://img.shields.io/badge/TypeScript-Language-blue?logo=typescript" alt="TypeScript">
<img src="https://img.shields.io/badge/Docker-Containerization-blue?logo=docker" alt="Docker">
<img src="https://img.shields.io/badge/Kubernetes-Orchestration-326CE5?logo=kubernetes" alt="Kubernetes">
<img src="https://img.shields.io/badge/Jenkins-CI%2FCD-D24939?logo=jenkins" alt="Jenkins">
<img src="https://img.shields.io/badge/Terraform-IaC-844FBA?logo=terraform" alt="Terraform">
</p>

Project Overview

Netflix DevSecOps CI/CD is a project built around a Netflix-inspired movie streaming interface using React, TypeScript, and Vite.

The repository is organized to demonstrate how a frontend application can be packaged using Docker and integrated into a broader DevSecOps workflow.

The project repository includes application source code, container configuration, Kubernetes manifests, Jenkins-related resources, Terraform configurations, ArgoCD resources, monitoring configurations, and security-related documentation.

The goal is to establish a structured foundation for exploring modern DevOps and DevSecOps practices, including automation, containerization, infrastructure as code, security validation, and deployment orchestration.

Application Screenshots
Home Page

!Netflix Home Page

Movie Details

!Movie Details

Genre Browsing

!Genre Browsing

Movie Browsing Interface

!Movie Browsing

Video Player

!Video Player

Architecture Overview

The following diagram represents the intended DevSecOps workflow and the relationship between the tools organized in this repository.

mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[Jenkins CI/CD]
    C --> D[Application Build]
    D --> E[Security Validation]
    E --> F[Docker Image]
    F --> G[Container Registry]
    G --> H[Kubernetes]
    H --> I[Application Deployment]
    J[Terraform] --> H
    K[ArgoCD] --> H
    H --> L[Prometheus]
    L --> M[Grafana]


Note: This diagram illustrates the intended workflow. Individual integrations and deployment stages should be considered implemented only after they have been configured and validated.

Technology Stack
Category	Technologies
Frontend	React, TypeScript
Build Tool	Vite
UI	Material UI
State Management	Redux Toolkit
Containerization	Docker
Web Server	Nginx
CI/CD	Jenkins
Orchestration	Kubernetes
GitOps	ArgoCD
Infrastructure as Code	Terraform
Monitoring	Prometheus, Grafana
Security	DevSecOps security tooling
Version Control	Git, GitHub
Repository Structure
text
Netflix-DevSecOps-CICD/
│
├── argocd/                 # GitOps configuration
├── docs/                   # Project documentation
├── Jenkins/                # Jenkins pipeline resources
├── Kubernetes/             # Kubernetes manifests
├── monitoring/             # Monitoring configurations
├── security/               # Security-related resources
├── terraform/              # Infrastructure as Code
│
├── public/
│   └── assets/             # Application images and screenshots
│
├── src/                    # React application source code
│   ├── components/
│   ├── hooks/
│   ├── layouts/
│   ├── pages/
│   ├── providers/
│   ├── routes/
│   ├── store/
│   └── utils/
│
├── .dockerignore
├── .env.example
├── .gitignore
├── Dockerfile
├── nginx.conf
├── index.html
├── package.json
├── package-lock.json
├── pipeline.txt
├── README.md
├── tsconfig.json
└── vite.config.ts

DevSecOps Pipeline Overview

The repository is structured around the following DevSecOps concepts.

1. Source Code Management
Git for version control.
GitHub for source code hosting.
Organized project structure for maintainability.
2. Continuous Integration

Jenkins is included as the intended CI/CD orchestration tool.

The pipeline can be organized around:

Source code checkout.
Dependency installation.
Application build.
Build validation.
3. Security Integration

Security validation is an important part of the DevSecOps approach.

Potential integration areas include:

Static application security testing (SAST).
Dependency vulnerability scanning.
Container image vulnerability scanning.
Infrastructure configuration scanning.
4. Containerization

Docker packages the frontend application into a container image.

The project uses a multi-stage Docker build:

Node.js Alpine for the frontend build.
Nginx unprivileged image for serving production assets.
5. Container Orchestration

Kubernetes manifests are provided in the Kubernetes/ directory for application deployment and service configuration.

6. GitOps

ArgoCD resources are organized under argocd/ for documenting and preparing a GitOps-based deployment workflow.

7. Monitoring

The monitoring/ directory provides a foundation for Prometheus and Grafana monitoring configurations.

Installation and Local Setup
Prerequisites

Install the following:

Git
Node.js 22 or compatible version
npm
Docker Desktop
Step 1: Clone the Repository
bash
git clone https://github.com/Vishnuka14434/Netflix-DevSecOps-CICD.git

cd Netflix-DevSecOps-CICD

Step 2: Install Dependencies
bash
npm ci

Step 3: Configure Environment Variables

Create a local environment file:

PowerShell:

powershell
Copy-Item .env.example .env


Configure the TMDB API key and API endpoint using the variable names defined in .env.example.

The application uses:

env
VITE_APP_TMDB_V3_API_KEY=your_tmdb_api_key
VITE_APP_API_ENDPOINT_URL=https://api.themoviedb.org/3


Obtain your API credentials from The Movie Database (TMDB).

Step 4: Start the Development Server
bash
npm run dev


Open the local URL displayed in your terminal.

Step 5: Build the Application
bash
npm run build


The production build is generated in the dist/ directory.

Docker Setup

The application uses a multi-stage Dockerfile and an unprivileged Nginx production image.

Build the Docker Image
powershell
docker build `
  --build-arg VITE_APP_TMDB_V3_API_KEY=your_tmdb_api_key `
  -t netflix-clone:local .

Run the Container
powershell
docker run -d `
  --name netflix-test `
  -p 8080:8080 `
  netflix-clone:local

Verify the Application

Open:

text
http://localhost:8080


Check the health endpoint:

powershell
Invoke-WebRequest http://localhost:8080/healthz -UseBasicParsing


Expected response:

text
StatusCode: 200
Content: healthy

Container Management

Check running containers:

bash
docker ps


View container logs:

bash
docker logs netflix-test


Stop the container:

bash
docker stop netflix-test


Remove the container:

bash
docker rm netflix-test

Security Considerations

Security is an important consideration throughout the project.

Use .gitignore to prevent accidental commits of environment files and credentials.
Never commit private API keys, passwords, certificates, or cloud credentials.
Use multi-stage Docker builds to separate build dependencies from the production image.
Use an unprivileged Nginx container.
Review dependencies for known vulnerabilities.
Scan container images before deploying them.
Review Kubernetes security contexts and resource permissions.
Store sensitive deployment credentials in appropriate secret-management systems.

Important: Vite variables prefixed with VITE_ are included in client-side application assets. The TMDB API key used by this frontend must therefore be treated as publicly accessible. Never put private credentials or privileged secrets in frontend environment variables.

Project Status

This repository currently contains:

React frontend application.
Docker multi-stage build configuration.
Nginx production server configuration.
Kubernetes deployment and service manifests.
Jenkins-related resources.
Terraform configuration resources.
ArgoCD resources.
Monitoring and security directories.
Project documentation and screenshots.

The Docker image has been built successfully and the local container has been tested using HTTP and the /healthz endpoint.

Additional infrastructure, security integrations, and automated deployment workflows should be validated separately before being described as operational.

Future Improvements
Automated Jenkins CI/CD pipeline.
Integrated SAST and dependency scanning.
Automated Docker image security scanning.
Container registry integration.
Kubernetes deployment automation.
ArgoCD GitOps synchronization.
Prometheus and Grafana monitoring.
Improved infrastructure security and secrets management.
References
React Documentation
Docker Documentation
Kubernetes Documentation
Jenkins Documentation
Terraform Documentation
ArgoCD Documentation
Prometheus Documentation
Grafana Documentation
Acknowledgements

The Netflix-inspired frontend is based on an open-source learning project. Netflix is a trademark of Netflix, Inc. This project is intended for educational and portfolio purposes and is not affiliated with or endorsed by Netflix.

The original project demonstration and learning reference:

YouTube Project Tutorial

<p align="center">
**Built for learning and exploring DevSecOps practices.**
</p>
