<div align="center">

Netflix DevSecOps CI/CD Project
Building a Secure, Containerized Streaming Application with DevSecOps Practices

<p>
<img src="public/assets/DevSecOps.png" alt="Netflix DevSecOps Project Banner" width="100%">
</p>

![GitHub](https://img.shields.io/badge/GitHub-Repository-181717?style=for-the-badge&logo=github) ![Docker](https://img.shields.io/badge/Docker-Containerization-2496ED?style=for-the-badge&logo=docker&logoColor=white) ![React](https://img.shields.io/badge/React-Frontend-61DAFB?style=for-the-badge&logo=react&logoColor=black) ![Kubernetes](https://img.shields.io/badge/Kubernetes-Orchestration-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white) ![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

A Netflix-inspired streaming application organized around modern DevSecOps, containerization, CI/CD, infrastructure automation, and cloud-native technologies.

</div>

📌 Table of Contents

Project Overview
Project Objectives
Application Screenshots
System Architecture
DevSecOps Pipeline
Technology Stack
Repository Structure
Prerequisites
Local Installation
Docker Setup
Application Verification
Security Considerations
Project Status
Future Enhancements
References
Acknowledgements

🚀 Project Overview

Netflix DevSecOps CI/CD is a DevSecOps-oriented project built around a Netflix-inspired movie streaming application.

The frontend application is developed using React and TypeScript, with Vite as the build tool. It integrates with The Movie Database (TMDB) API to retrieve movie information and display a streaming-platform-style interface.

The repository is organized to provide a foundation for implementing modern DevOps and DevSecOps practices, including:

Source code management using Git and GitHub.
Application containerization using Docker.
Production asset serving using Nginx.
CI/CD pipeline resources using Jenkins.
Container orchestration resources using Kubernetes.
Infrastructure as Code using Terraform.
GitOps resources using ArgoCD.
Monitoring resources using Prometheus and Grafana.
Security-related documentation and configurations.

The primary objective is to demonstrate how an application can be structured, containerized, and prepared for integration into a secure software delivery workflow.

Project scope: This repository is being prepared as a DevSecOps learning and portfolio project. The application has been successfully built into a Docker image and tested locally. The presence of Jenkins, Kubernetes, Terraform, ArgoCD, monitoring, and security resources does not imply that every integration or production deployment is operational.
🎯 Project Objectives

The main objectives of this project are:

Develop and organize a modern React-based streaming application.
Create a reproducible application build using Node.js and npm.
Containerize the application using a multi-stage Dockerfile.
Serve production assets through an unprivileged Nginx container.
Prepare repository resources for CI/CD automation.
Organize Kubernetes manifests for container orchestration.
Explore Infrastructure as Code using Terraform.
Establish a foundation for GitOps-based deployment using ArgoCD.
Incorporate security considerations throughout the software delivery lifecycle.
Document the architecture, technologies, and deployment procedures.
🖥️ Application Screenshots

The following screenshots demonstrate the frontend application's interface and major components.

1. Home Page

<p align="center">
<img src="public/assets/home-page.png" alt="Netflix application home page" width="100%">
</p>

<p align="center">
<em>Main landing page featuring the movie browsing interface.</em>
</p>

2. Movie Details

<p align="center">
<img src="public/assets/detail-modal.png" alt="Movie details interface" width="100%">
</p>

<p align="center">
<em>Movie details and information modal.</em>
</p>

3. Genre Browsing

<p align="center">
<img src="public/assets/grid-genre.png" alt="Movie genre browsing interface" width="100%">
</p>

<p align="center">
<em>Browse movies through genre-based categories.</em>
</p>

4. Video Browsing Interface

<p align="center">
<img src="public/assets/mini-portal.png" alt="Movie browsing interface" width="100%">
</p>

<p align="center">
<em>Interactive movie browsing and preview interface.</em>
</p>

5. Video Player

<p align="center">
<img src="public/assets/watch.png" alt="Video player interface" width="100%">
</p>

<p align="center">
<em>Video playback interface.</em>
</p>

🏗️ System Architecture

The following architecture illustrates the intended DevSecOps workflow and how the technologies in this repository can fit together.

<p align="center">
<img src="public/assets/DevSecOps.png" alt="DevSecOps architecture overview" width="100%">
</p>

Architecture Workflow
mermaid
flowchart TD
    A[Developer] --> B[Git and GitHub]
    B --> C[Jenkins CI/CD]

    C --> D[Source Checkout]
    D --> E[Dependency Installation]
    E --> F[Application Build]

    F --> G[Security Validation]
    G --> H[Docker Image Build]

    H --> I[Container Registry]
    I --> J[Kubernetes Deployment]

    K[Terraform] -.-> J
    L[ArgoCD] -.-> J

    J --> M[Application]
    M --> N[Monitoring]

    N --> O[Prometheus]
    O --> P[Grafana]


Architecture explanation:

Component	Responsibility
Git and GitHub	Source code management and version control
Jenkins	Intended CI/CD orchestration
Node.js and Vite	Application dependency installation and build
Security Tools	Intended code, dependency, and image security validation
Docker	Application containerization
Container Registry	Storage and distribution of container images
Kubernetes	Container orchestration
Terraform	Infrastructure provisioning
ArgoCD	GitOps-based deployment management
Prometheus	Metrics collection
Grafana	Monitoring and visualization

Note: The diagram represents the target workflow. Dashed connections indicate infrastructure and deployment integrations that require separate configuration and validation.

🔄 DevSecOps Pipeline

The repository is organized around the following stages of a DevSecOps workflow.

1. Source Code Management
Maintain application source code in Git.
Host the repository on GitHub.
Track changes through meaningful commits.
Maintain a structured repository layout.
2. Continuous Integration

Jenkins is included as the intended CI/CD orchestration platform.

The planned CI process includes:

Source code checkout.
Dependency installation.
Application build.
Build validation.
Pipeline execution.
3. Security Integration

Security validation can be incorporated into the pipeline through:

Static Application Security Testing (SAST).
Software Composition Analysis (SCA).
Dependency vulnerability scanning.
Container image vulnerability scanning.
Infrastructure configuration scanning.
Secret detection.
4. Containerization

Docker is used to package the frontend application.

The Dockerfile follows a multi-stage build approach:

Build stage: Node.js Alpine environment.
Production stage: Unprivileged Nginx Alpine environment.
Artifact transfer: Copies the generated production assets into the Nginx image.
5. Container Orchestration

Kubernetes manifests are maintained in the Kubernetes/ directory.

They provide a starting point for configuring application deployments and services.

6. GitOps

ArgoCD resources are organized in the argocd/ directory for exploring GitOps-based deployment management.

7. Monitoring

The monitoring/ directory provides a foundation for monitoring-related configurations using Prometheus and Grafana.

🛠️ Technology Stack

The project uses or is organized around the following technologies.

Category	Technologies
Frontend	React, TypeScript
Build Tool	Vite
UI Framework	Material UI
State Management	Redux Toolkit
API Integration	TMDB API
Package Management	npm
Version Control	Git, GitHub
Containerization	Docker
Web Server	Nginx
CI/CD	Jenkins
Container Orchestration	Kubernetes
Infrastructure as Code	Terraform
GitOps	ArgoCD
Monitoring	Prometheus, Grafana
Security	DevSecOps security tooling
Operating Environment	Windows, Linux
📁 Repository Structure

The repository is organized to separate application code, deployment resources, infrastructure configuration, documentation, and security-related resources.

Netflix-DevSecOps-CICD/
│
├── argocd/
│   └── GitOps configuration
│
├── docs/
│   └── Project documentation
│
├── Jenkins/
│   └── CI/CD pipeline resources
│
├── Kubernetes/
│   ├── deployment.yml
│   ├── service.yml
│   └── node-service.yaml
│
├── monitoring/
│   └── Monitoring configurations
│
├── security/
│   └── Security-related resources
│
├── terraform/
│   └── Infrastructure as Code
│
├── public/
│   ├── assets/
│   │   ├── DevSecOps.png
│   │   ├── detail-modal.png
│   │   ├── grid-genre.png
│   │   ├── home-page.png
│   │   ├── mini-portal.png
│   │   ├── netflix-logo.png
│   │   └── watch.png
│   │
│   └── Application public assets
│
├── src/
│   ├── components/
│   ├── hooks/
│   ├── layouts/
│   ├── pages/
│   ├── providers/
│   ├── routes/
│   ├── store/
│   ├── theme/
│   ├── types/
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
├── tsconfig.node.json
└── vite.config.ts

⚙️ Prerequisites

Install the following tools before setting up the application locally.

Tool	Purpose
Git	Clone and manage the repository
Node.js 22	JavaScript runtime
npm	Package management
Docker Desktop	Build and run containers
TMDB Account	Obtain API credentials

You can verify your installations using:

bash
git --version
node --version
npm --version
docker --version

💻 Local Installation

Follow these steps to run the application on your local machine.

Step 1: Clone the Repository
bash
git clone https://github.com/Vishnuka14434/Netflix-DevSecOps-CICD.git


Navigate into the project directory:

bash
cd Netflix-DevSecOps-CICD

Step 2: Install Dependencies

Install the dependencies specified in package-lock.json:

bash
npm ci

Step 3: Configure Environment Variables

Create a local environment file using the provided example.

Windows PowerShell:

powershell
Copy-Item .env.example .env


Open .env and configure the required TMDB settings:

env
VITE_APP_TMDB_V3_API_KEY=your_tmdb_api_key
VITE_APP_API_ENDPOINT_URL=https://api.themoviedb.org/3


Replace the placeholder with your TMDB API key.

You can obtain API credentials through:

The Movie Database (TMDB)

Step 4: Start the Development Server
bash
npm run dev


Open the local development URL displayed in your terminal.

Step 5: Build the Application

To generate a production build:

bash
npm run build


The generated production files will be available inside:

text
dist/

🐳 Docker Setup

The application is packaged using a multi-stage Docker build.

The production image uses an unprivileged Nginx container to serve the generated frontend assets.

Step 1: Build the Docker Image

From the repository root, execute:

powershell
docker build --no-cache --build-arg VITE_APP_TMDB_V3_API_KEY=your_tmdb_api_key -t netflix-clone:local .


Replace the placeholder with your TMDB API key.

Step 2: Run the Container
powershell
docker run -d --name netflix-test -p 8080:8080 netflix-clone:local

Step 3: Verify the Running Container
powershell
docker ps


Expected container configuration:

text
NAME          IMAGE                 PORTS
netflix-test  netflix-clone:local   8080:8080

Step 4: View Container Logs
powershell
docker logs netflix-test

Step 5: Stop and Remove the Container
powershell
docker stop netflix-test
docker rm netflix-test

✅ Application Verification

The Dockerized application has been tested locally.

Application URL

Open the following URL in your browser:

http://localhost:8080/

Health Check

The Nginx configuration provides a health-check endpoint at /healthz.

Execute:

powershell
Invoke-WebRequest http://localhost:8080/healthz -UseBasicParsing


Expected response:

text
StatusCode        : 200
StatusDescription : OK
Content           : healthy

HTTP Security Headers

The application also returns the following HTTP security headers:

Header	Purpose
X-Content-Type-Options	Helps prevent MIME-type sniffing
X-Frame-Options	Restricts framing to the same origin
Referrer-Policy	Controls referrer information
Server Tokens	Disabled to reduce Nginx version disclosure

The application has successfully returned HTTP 200 responses for both the root endpoint and the health-check endpoint during local Docker testing.

🔐 Security Considerations

Security is an important part of the DevSecOps approach.

The repository includes several foundational security practices.

1. Environment Variable Protection
Keep local .env files out of Git.
Maintain .env.example for configuration documentation.
Never commit passwords, private credentials, or cloud access keys.
Use appropriate secret-management systems for deployment credentials.
2. Docker Security
Use a multi-stage Docker build.
Separate build dependencies from the production runtime.
Use an unprivileged Nginx image.
Avoid embedding unnecessary tools in production images.
Scan container images for known vulnerabilities before deployment.
3. Application Security
Review third-party dependencies regularly.
Use dependency vulnerability scanning.
Perform static code analysis.
Validate application configuration.
Apply appropriate HTTP security headers.
4. Kubernetes Security

Before deploying to a Kubernetes environment:

Configure appropriate container security contexts.
Apply least-privilege permissions.
Avoid running containers as root.
Use Kubernetes Secrets or an external secret-management solution.
Define resource requests and limits.
Review network and service exposure.
5. Important TMDB API Key Consideration

This application uses Vite environment variables prefixed with VITE_.

These variables are included in the client-side application bundle during the build process.

Therefore:

The TMDB API key must not be treated as a private server-side secret.

Do not store passwords, cloud credentials, privileged tokens, or other confidential information in Vite frontend environment variables.

For sensitive operations, use a secure backend service.

📊 Project Status

The current repository provides the following foundation:

Component	Status
React frontend application	Available
Repository restructuring	Completed
README and documentation	Prepared
Docker multi-stage build	Tested successfully
Nginx production configuration	Tested locally
Container health endpoint	Tested successfully
HTTP security headers	Configured
Jenkins resources	Present; integration requires validation
Kubernetes manifests	Present; deployment requires validation
Terraform resources	Present; provisioning requires validation
ArgoCD resources	Present; synchronization requires validation
Monitoring resources	Present; integration requires validation
Automated security pipeline	Requires implementation and validation

Current milestone: Repository organization, application containerization, and local Docker verification have been completed.

The project is being prepared as a structured DevSecOps portfolio repository. Full cloud deployment and automated pipeline execution are outside the scope of the current milestone.

🚀 Future Enhancements

Potential improvements for subsequent development phases include:

Implement a complete Jenkins CI/CD pipeline.
Integrate SonarQube for static code analysis.
Add Trivy for container and filesystem vulnerability scanning.
Introduce dependency security scanning.
Configure a container registry.
Automate Kubernetes deployments.
Integrate ArgoCD for GitOps synchronization.
Configure Prometheus and Grafana dashboards.
Introduce centralized secret management.
Implement automated security and deployment validation.
📚 References

Official documentation and learning resources:

Technology	Documentation
React	React Documentation
TypeScript	TypeScript Documentation
Vite	Vite Documentation
Docker	Docker Documentation
Nginx	Nginx Documentation
Jenkins	Jenkins Documentation
Kubernetes	Kubernetes Documentation
Terraform	Terraform Documentation
ArgoCD	ArgoCD Documentation
Prometheus	Prometheus Documentation
Grafana	Grafana Documentation
Trivy	Trivy Documentation
SonarQube	SonarQube Documentation
🙏 Acknowledgements
The original Netflix-inspired frontend application and its open-source learning resources.
The Movie Database (TMDB) for movie information and API access.
The open-source communities behind React, Docker, Kubernetes, Jenkins, Terraform, and other technologies used in this project.

Disclaimer: Netflix is a registered trademark of Netflix, Inc. This project is an independent educational and portfolio project. It is not affiliated with, endorsed by, or officially associated with Netflix, Inc.

<div align="center">

⭐ Thank You for Visiting!

Netflix DevSecOps CI/CD Project

Built for learning, practicing, and exploring modern DevSecOps engineering.

![GitHub](https://img.shields.io/badge/View%20Repository-GitHub-181717?style=for-the-badge&logo=github)

</div>
